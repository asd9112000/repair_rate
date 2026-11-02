`default_nettype none

// Four-boundary pipeline for the fixed-mask analyzer.  The original combinational
// analyzer remains the Layer-A reference; this module partitions its P0 logic as
// base relation formation, a sequentially equivalent Hybrid prefix/suffix fold,
// and candidate selection.
module recam_n3_rc_fixed_mask_analyzer_pipeline (
    input logic clk_i, rst_ni, flush_i, launch_valid_i,
    input logic [1:0] launch_sa_i, launch_slot_i,
    input logic [2:0] row_count_i, col_count_i,
    input logic transpose_i,
    input logic [6:0] pivot_valid_i,
    input logic [62:0] pivot_rows_flat_i,
    input logic [90:0] pivot_cols_flat_i,
    input logic [6:0] row_gt1_i, row_gt2_i, row_gt3_i, row_gt4_i,
    input logic [6:0] col_gt1_i, col_gt2_i, col_gt3_i, col_gt4_i,
    input logic [16:0] hybrid_valid_i,
    input logic [50:0] hybrid_pointer_flat_i,
    input logic [16:0] hybrid_descriptor_i,
    input logic [220:0] hybrid_differing_flat_i,
    input logic conventional_overflow_i,
    output logic result_valid_o,
    output logic [1:0] result_sa_o, result_slot_o,
    output logic result_repairable_o,
    output logic [5:0] result_pattern_id_o
);
    logic [48:0] base_matrix_d, stage_a_matrix_q;
    logic [90:0] base_row_dict_d, base_col_dict_d;
    logic [90:0] stage_a_row_dict_q, stage_a_col_dict_q;
    logic [2:0] base_rows_d, base_cols_d, base_pivots_d;
    logic [2:0] stage_a_rows_q, stage_a_cols_q, stage_a_pivots_q;
    logic base_transpose_d, stage_a_transpose_q;
    logic stage_a_conventional_overflow_q;
    logic [16:0] stage_a_hybrid_valid_q, stage_a_hybrid_descriptor_q;
    logic [50:0] stage_a_hybrid_pointer_q;
    logic [220:0] stage_a_hybrid_differing_q;
    logic stage_a_valid_q;
    logic [1:0] stage_a_sa_q, stage_a_slot_q;

    logic [48:0] prefix_matrix_d, stage_h_matrix_q;
    logic [90:0] prefix_row_dict_d, prefix_col_dict_d;
    logic [90:0] stage_h_row_dict_q, stage_h_col_dict_q;
    logic [2:0] prefix_row_count_d, prefix_col_count_d;
    logic [2:0] stage_h_row_count_q, stage_h_col_count_q;
    logic prefix_dictionary_overflow_d, stage_h_dictionary_overflow_q;
    logic [2:0] stage_h_rows_q, stage_h_cols_q, stage_h_pivots_q;
    logic stage_h_transpose_q, stage_h_conventional_overflow_q;
    logic [7:0] stage_h_hybrid_valid_q, stage_h_hybrid_descriptor_q;
    logic [23:0] stage_h_hybrid_pointer_q;
    logic [103:0] stage_h_hybrid_differing_q;
    logic stage_h_valid_q;
    logic [1:0] stage_h_sa_q, stage_h_slot_q;

    logic [48:0] final_matrix_d, stage_b_matrix_q;
    logic [2:0] final_rows_d, final_cols_d;
    logic final_dictionary_overflow_d;
    logic stage_b_conventional_overflow_q, stage_b_dictionary_overflow_q;
    logic [2:0] stage_b_rows_q, stage_b_cols_q;
    logic stage_b_valid_q;
    logic [1:0] stage_b_sa_q, stage_b_slot_q;
    logic stage2_repairable;
    logic [5:0] stage2_pattern_id;
    logic stage_c_valid_q;
    logic [1:0] stage_c_sa_q, stage_c_slot_q;
    logic stage_c_repairable_q;
    logic [5:0] stage_c_pattern_id_q;

    assign final_rows_d = stage_h_rows_q;
    assign final_cols_d = stage_h_cols_q;

    n3_rc_pipeline_base_stage base_stage (
        .row_count_i(row_count_i), .col_count_i(col_count_i), .transpose_i(transpose_i),
        .pivot_valid_i(pivot_valid_i), .pivot_rows_flat_i(pivot_rows_flat_i),
        .pivot_cols_flat_i(pivot_cols_flat_i), .row_gt1_i(row_gt1_i),
        .row_gt2_i(row_gt2_i), .row_gt3_i(row_gt3_i), .row_gt4_i(row_gt4_i),
        .col_gt1_i(col_gt1_i), .col_gt2_i(col_gt2_i), .col_gt3_i(col_gt3_i),
        .col_gt4_i(col_gt4_i), .matrix_o(base_matrix_d), .row_dict_o(base_row_dict_d),
        .col_dict_o(base_col_dict_d), .rows_o(base_rows_d), .cols_o(base_cols_d),
        .pivots_o(base_pivots_d)
    );

    n3_rc_pipeline_hybrid_fold #(.HYBRID_COUNT(9)) hybrid_prefix (
        .matrix_i(stage_a_matrix_q), .row_dict_i(stage_a_row_dict_q),
        .col_dict_i(stage_a_col_dict_q), .rows_i(stage_a_rows_q),
        .cols_i(stage_a_cols_q), .pivots_i(stage_a_pivots_q),
        .row_count_i(stage_a_pivots_q), .col_count_i(stage_a_pivots_q),
        .transpose_i(stage_a_transpose_q),
        .hybrid_valid_i(stage_a_hybrid_valid_q[8:0]),
        .hybrid_pointer_flat_i(stage_a_hybrid_pointer_q[26:0]),
        .hybrid_descriptor_i(stage_a_hybrid_descriptor_q[8:0]),
        .hybrid_differing_flat_i(stage_a_hybrid_differing_q[116:0]),
        .dictionary_overflow_i(1'b0), .matrix_o(prefix_matrix_d),
        .row_dict_o(prefix_row_dict_d), .col_dict_o(prefix_col_dict_d),
        .row_count_o(prefix_row_count_d), .col_count_o(prefix_col_count_d),
        .dictionary_overflow_o(prefix_dictionary_overflow_d)
    );

    n3_rc_pipeline_hybrid_fold #(.HYBRID_COUNT(8)) hybrid_suffix (
        .matrix_i(stage_h_matrix_q), .row_dict_i(stage_h_row_dict_q),
        .col_dict_i(stage_h_col_dict_q), .rows_i(stage_h_rows_q),
        .cols_i(stage_h_cols_q), .pivots_i(stage_h_pivots_q),
        .row_count_i(stage_h_row_count_q), .col_count_i(stage_h_col_count_q),
        .transpose_i(stage_h_transpose_q),
        .hybrid_valid_i(stage_h_hybrid_valid_q),
        .hybrid_pointer_flat_i(stage_h_hybrid_pointer_q),
        .hybrid_descriptor_i(stage_h_hybrid_descriptor_q),
        .hybrid_differing_flat_i(stage_h_hybrid_differing_q),
        .dictionary_overflow_i(stage_h_dictionary_overflow_q),
        .matrix_o(final_matrix_d), .row_dict_o(), .col_dict_o(),
        .row_count_o(), .col_count_o(),
        .dictionary_overflow_o(final_dictionary_overflow_d)
    );

    n3_rc_pipeline_candidate_stage candidate_stage (
        .matrix_i(stage_b_matrix_q), .rows_i(stage_b_rows_q), .cols_i(stage_b_cols_q),
        .conventional_overflow_i(stage_b_conventional_overflow_q),
        .dictionary_overflow_i(stage_b_dictionary_overflow_q),
        .repairable_o(stage2_repairable), .pattern_id_o(stage2_pattern_id)
    );

    always_ff @(posedge clk_i) begin
        if (!rst_ni || flush_i) begin
            stage_a_valid_q <= 1'b0;
            stage_h_valid_q <= 1'b0;
            stage_b_valid_q <= 1'b0;
            stage_c_valid_q <= 1'b0;
        end else begin
            stage_a_valid_q <= launch_valid_i;
            stage_h_valid_q <= stage_a_valid_q;
            stage_b_valid_q <= stage_h_valid_q;
            stage_c_valid_q <= stage_b_valid_q;
            if (launch_valid_i) begin
                stage_a_sa_q <= launch_sa_i;
                stage_a_slot_q <= launch_slot_i;
                stage_a_matrix_q <= base_matrix_d;
                stage_a_row_dict_q <= base_row_dict_d;
                stage_a_col_dict_q <= base_col_dict_d;
                stage_a_rows_q <= base_rows_d;
                stage_a_cols_q <= base_cols_d;
                stage_a_pivots_q <= base_pivots_d;
                stage_a_transpose_q <= transpose_i;
                stage_a_conventional_overflow_q <= conventional_overflow_i;
                stage_a_hybrid_valid_q <= hybrid_valid_i;
                stage_a_hybrid_pointer_q <= hybrid_pointer_flat_i;
                stage_a_hybrid_descriptor_q <= hybrid_descriptor_i;
                stage_a_hybrid_differing_q <= hybrid_differing_flat_i;
            end
            if (stage_a_valid_q) begin
                stage_h_sa_q <= stage_a_sa_q;
                stage_h_slot_q <= stage_a_slot_q;
                stage_h_matrix_q <= prefix_matrix_d;
                stage_h_row_dict_q <= prefix_row_dict_d;
                stage_h_col_dict_q <= prefix_col_dict_d;
                stage_h_row_count_q <= prefix_row_count_d;
                stage_h_col_count_q <= prefix_col_count_d;
                stage_h_rows_q <= stage_a_rows_q;
                stage_h_cols_q <= stage_a_cols_q;
                stage_h_pivots_q <= stage_a_pivots_q;
                stage_h_transpose_q <= stage_a_transpose_q;
                stage_h_conventional_overflow_q <= stage_a_conventional_overflow_q;
                stage_h_dictionary_overflow_q <= prefix_dictionary_overflow_d;
                stage_h_hybrid_valid_q <= stage_a_hybrid_valid_q[16:9];
                stage_h_hybrid_pointer_q <= stage_a_hybrid_pointer_q[50:27];
                stage_h_hybrid_descriptor_q <= stage_a_hybrid_descriptor_q[16:9];
                stage_h_hybrid_differing_q <= stage_a_hybrid_differing_q[220:117];
            end
            if (stage_h_valid_q) begin
                stage_b_sa_q <= stage_h_sa_q;
                stage_b_slot_q <= stage_h_slot_q;
                stage_b_matrix_q <= final_matrix_d;
                stage_b_rows_q <= final_rows_d;
                stage_b_cols_q <= final_cols_d;
                stage_b_conventional_overflow_q <= stage_h_conventional_overflow_q;
                stage_b_dictionary_overflow_q <= final_dictionary_overflow_d;
            end
            if (stage_b_valid_q) begin
                stage_c_sa_q <= stage_b_sa_q;
                stage_c_slot_q <= stage_b_slot_q;
                stage_c_repairable_q <= stage2_repairable;
                stage_c_pattern_id_q <= stage2_pattern_id;
            end
        end
    end

    always_comb begin
        result_valid_o = stage_c_valid_q;
        result_sa_o = stage_c_sa_q;
        result_slot_o = stage_c_slot_q;
        result_repairable_o = stage_c_repairable_q;
        result_pattern_id_o = stage_c_pattern_id_q;
    end
endmodule

module n3_rc_pipeline_base_stage (
    input logic [2:0] row_count_i, col_count_i, input logic transpose_i,
    input logic [6:0] pivot_valid_i, input logic [62:0] pivot_rows_flat_i,
    input logic [90:0] pivot_cols_flat_i,
    input logic [6:0] row_gt1_i, row_gt2_i, row_gt3_i, row_gt4_i,
    input logic [6:0] col_gt1_i, col_gt2_i, col_gt3_i, col_gt4_i,
    output logic [48:0] matrix_o, output logic [90:0] row_dict_o, col_dict_o,
    output logic [2:0] rows_o, cols_o, pivots_o
);
    logic [2:0] rows, cols, k, pivots;
    logic matrix [0:6][0:6];
    logic [12:0] row_dict [0:6];
    logic [12:0] col_dict [0:6];
    integer pivot, row, col;

    function automatic logic threshold_bit(
        input logic [6:0] gt1, gt2, gt3, gt4, input logic [2:0] which, input integer at
    );
        begin
            case (which)
                3'd1: threshold_bit = gt1[at]; 3'd2: threshold_bit = gt2[at];
                3'd3: threshold_bit = gt3[at]; 3'd4: threshold_bit = gt4[at];
                default: threshold_bit = 1'b0;
            endcase
        end
    endfunction

    always_comb begin
        rows = transpose_i ? col_count_i : row_count_i;
        cols = transpose_i ? row_count_i : col_count_i;
        k = rows + cols;
        pivots = '0;
        matrix_o = '0; row_dict_o = '0; col_dict_o = '0;
        for (pivot = 0; pivot < 7; pivot = pivot + 1) begin
            row_dict[pivot] = '0; col_dict[pivot] = '0;
            if ((pivot < k) && pivot_valid_i[pivot]) begin
                if (transpose_i) begin
                    row_dict[pivot] = pivot_cols_flat_i[pivot*13 +: 13];
                    col_dict[pivot] = {{4{1'b0}}, pivot_rows_flat_i[pivot*9 +: 9]};
                end else begin
                    row_dict[pivot] = {{4{1'b0}}, pivot_rows_flat_i[pivot*9 +: 9]};
                    col_dict[pivot] = pivot_cols_flat_i[pivot*13 +: 13];
                end
                pivots = pivots + 1'b1;
            end
            for (col = 0; col < 7; col = col + 1) matrix[pivot][col] = 1'b0;
        end
        for (row = 0; row < 7; row = row + 1)
            for (col = 0; col < 7; col = col + 1)
                if ((row < k) && (col < k))
                    matrix[row][col] = ((row == col) && (row < pivots)) ||
                        ((row < pivots) && (transpose_i ?
                         threshold_bit(col_gt1_i,col_gt2_i,col_gt3_i,col_gt4_i,cols,row) :
                         threshold_bit(row_gt1_i,row_gt2_i,row_gt3_i,row_gt4_i,cols,row))) ||
                        ((col < pivots) && (transpose_i ?
                         threshold_bit(row_gt1_i,row_gt2_i,row_gt3_i,row_gt4_i,rows,col) :
                         threshold_bit(col_gt1_i,col_gt2_i,col_gt3_i,col_gt4_i,rows,col)));
        for (row = 0; row < 7; row = row + 1) begin
            row_dict_o[row*13 +: 13] = row_dict[row];
            col_dict_o[row*13 +: 13] = col_dict[row];
            for (col = 0; col < 7; col = col + 1) matrix_o[row*7 + col] = matrix[row][col];
        end
        rows_o = rows; cols_o = cols; pivots_o = pivots;
    end
endmodule

module n3_rc_pipeline_hybrid_fold #(
    parameter integer HYBRID_COUNT = 1
) (
    input logic [48:0] matrix_i, input logic [90:0] row_dict_i, col_dict_i,
    input logic [2:0] rows_i, cols_i, pivots_i, row_count_i, col_count_i,
    input logic transpose_i,
    input logic [HYBRID_COUNT-1:0] hybrid_valid_i,
    input logic [HYBRID_COUNT*3-1:0] hybrid_pointer_flat_i,
    input logic [HYBRID_COUNT-1:0] hybrid_descriptor_i,
    input logic [HYBRID_COUNT*13-1:0] hybrid_differing_flat_i,
    input logic dictionary_overflow_i,
    output logic [48:0] matrix_o, output logic [90:0] row_dict_o, col_dict_o,
    output logic [2:0] row_count_o, col_count_o,
    output logic dictionary_overflow_o
);
    logic [2:0] k, row_count, col_count, pointer, differing_index;
    logic [12:0] row_dict [0:6]; logic [12:0] col_dict [0:6];
    logic matrix [0:6][0:6];
    logic [12:0] differing_address;
    logic differing_is_row, differing_match;
    integer row, col, hybrid, index;

    always_comb begin
        k = rows_i + cols_i; row_count = row_count_i; col_count = col_count_i;
        dictionary_overflow_o = dictionary_overflow_i;
        matrix_o = '0; row_dict_o = '0; col_dict_o = '0;
        for (row = 0; row < 7; row = row + 1) begin
            row_dict[row] = row_dict_i[row*13 +: 13];
            col_dict[row] = col_dict_i[row*13 +: 13];
            for (col = 0; col < 7; col = col + 1) matrix[row][col] = matrix_i[row*7 + col];
        end
        for (hybrid = 0; hybrid < HYBRID_COUNT; hybrid = hybrid + 1) if (hybrid_valid_i[hybrid]) begin
            pointer = hybrid_pointer_flat_i[hybrid*3 +: 3];
            differing_is_row = hybrid_descriptor_i[hybrid] ^ transpose_i;
            differing_address = hybrid_differing_flat_i[hybrid*13 +: 13];
            differing_match = 1'b0; differing_index = '0;
            if (pointer < pivots_i) begin
                if (differing_is_row) begin
                    for (index = 0; index < 7; index = index + 1)
                        if (!differing_match && index < row_count && differing_address == row_dict[index]) begin
                            differing_match = 1'b1; differing_index = index[2:0];
                        end
                    if (!differing_match && row_count < k) begin
                        differing_index = row_count; row_dict[row_count] = differing_address;
                        row_count = row_count + 1'b1; differing_match = 1'b1;
                    end
                    if (differing_match) matrix[differing_index][pointer] = 1'b1;
                    else for (index = 0; index < 7; index = index + 1)
                        if (index < row_count) matrix[index][pointer] = 1'b1;
                end else begin
                    for (index = 0; index < 7; index = index + 1)
                        if (!differing_match && index < col_count && differing_address == col_dict[index]) begin
                            differing_match = 1'b1; differing_index = index[2:0];
                        end
                    if (!differing_match && col_count < k) begin
                        differing_index = col_count; col_dict[col_count] = differing_address;
                        col_count = col_count + 1'b1; differing_match = 1'b1;
                    end
                    if (differing_match) matrix[pointer][differing_index] = 1'b1;
                    else for (index = 0; index < 7; index = index + 1)
                        if (index < col_count) matrix[pointer][index] = 1'b1;
                end
            end else dictionary_overflow_o = 1'b1;
        end
        for (row = 0; row < 7; row = row + 1) begin
            row_dict_o[row*13 +: 13] = row_dict[row];
            col_dict_o[row*13 +: 13] = col_dict[row];
            for (col = 0; col < 7; col = col + 1)
                matrix_o[row*7 + col] = matrix[row][col];
        end
        row_count_o = row_count;
        col_count_o = col_count;
    end
endmodule

module n3_rc_pipeline_candidate_stage (
    input logic [48:0] matrix_i, input logic [2:0] rows_i, cols_i,
    input logic conventional_overflow_i, dictionary_overflow_i,
    output logic repairable_o, output logic [5:0] pattern_id_o
);
    logic [2:0] k; logic [6:0] pattern; logic candidate_is_valid;
    integer candidate, row, col;
    function automatic integer candidate_count(input logic [2:0] r, input logic [2:0] c);
        begin case ({r,c})
            {3'd3,3'd3}: candidate_count = 20; {3'd3,3'd2}: candidate_count = 10;
            {3'd4,3'd3}: candidate_count = 35; {3'd4,3'd2}: candidate_count = 15;
            default: candidate_count = 0;
        endcase end
    endfunction
    function automatic logic [6:0] fixed_mask(input logic [2:0] r, input logic [2:0] c, input logic [5:0] id);
        begin
            fixed_mask = 7'b0;
            case ({r,c,id})
                {3'd3,3'd3,6'd1}:fixed_mask=7'b0111000; {3'd3,3'd3,6'd2}:fixed_mask=7'b0110100; {3'd3,3'd3,6'd3}:fixed_mask=7'b0110010; {3'd3,3'd3,6'd4}:fixed_mask=7'b0110001; {3'd3,3'd3,6'd5}:fixed_mask=7'b0101100; {3'd3,3'd3,6'd6}:fixed_mask=7'b0101010; {3'd3,3'd3,6'd7}:fixed_mask=7'b0101001; {3'd3,3'd3,6'd8}:fixed_mask=7'b0100110; {3'd3,3'd3,6'd9}:fixed_mask=7'b0100101; {3'd3,3'd3,6'd10}:fixed_mask=7'b0100011; {3'd3,3'd3,6'd11}:fixed_mask=7'b0011100; {3'd3,3'd3,6'd12}:fixed_mask=7'b0011010; {3'd3,3'd3,6'd13}:fixed_mask=7'b0011001; {3'd3,3'd3,6'd14}:fixed_mask=7'b0010110; {3'd3,3'd3,6'd15}:fixed_mask=7'b0010101; {3'd3,3'd3,6'd16}:fixed_mask=7'b0010011; {3'd3,3'd3,6'd17}:fixed_mask=7'b0001110; {3'd3,3'd3,6'd18}:fixed_mask=7'b0001101; {3'd3,3'd3,6'd19}:fixed_mask=7'b0001011; {3'd3,3'd3,6'd20}:fixed_mask=7'b0000111;
                {3'd3,3'd2,6'd1}:fixed_mask=7'b0011100; {3'd3,3'd2,6'd2}:fixed_mask=7'b0011010; {3'd3,3'd2,6'd3}:fixed_mask=7'b0011001; {3'd3,3'd2,6'd4}:fixed_mask=7'b0010110; {3'd3,3'd2,6'd5}:fixed_mask=7'b0010101; {3'd3,3'd2,6'd6}:fixed_mask=7'b0010011; {3'd3,3'd2,6'd7}:fixed_mask=7'b0001110; {3'd3,3'd2,6'd8}:fixed_mask=7'b0001101; {3'd3,3'd2,6'd9}:fixed_mask=7'b0001011; {3'd3,3'd2,6'd10}:fixed_mask=7'b0000111;
                {3'd4,3'd3,6'd1}:fixed_mask=7'b1111000; {3'd4,3'd3,6'd2}:fixed_mask=7'b1110100; {3'd4,3'd3,6'd3}:fixed_mask=7'b1110010; {3'd4,3'd3,6'd4}:fixed_mask=7'b1110001; {3'd4,3'd3,6'd5}:fixed_mask=7'b1101100; {3'd4,3'd3,6'd6}:fixed_mask=7'b1101010; {3'd4,3'd3,6'd7}:fixed_mask=7'b1101001; {3'd4,3'd3,6'd8}:fixed_mask=7'b1100110; {3'd4,3'd3,6'd9}:fixed_mask=7'b1100101; {3'd4,3'd3,6'd10}:fixed_mask=7'b1100011; {3'd4,3'd3,6'd11}:fixed_mask=7'b1011100; {3'd4,3'd3,6'd12}:fixed_mask=7'b1011010; {3'd4,3'd3,6'd13}:fixed_mask=7'b1011001; {3'd4,3'd3,6'd14}:fixed_mask=7'b1010110; {3'd4,3'd3,6'd15}:fixed_mask=7'b1010101; {3'd4,3'd3,6'd16}:fixed_mask=7'b1010011; {3'd4,3'd3,6'd17}:fixed_mask=7'b1001110; {3'd4,3'd3,6'd18}:fixed_mask=7'b1001101; {3'd4,3'd3,6'd19}:fixed_mask=7'b1001011; {3'd4,3'd3,6'd20}:fixed_mask=7'b1000111; {3'd4,3'd3,6'd21}:fixed_mask=7'b0111100; {3'd4,3'd3,6'd22}:fixed_mask=7'b0111010; {3'd4,3'd3,6'd23}:fixed_mask=7'b0111001; {3'd4,3'd3,6'd24}:fixed_mask=7'b0110110; {3'd4,3'd3,6'd25}:fixed_mask=7'b0110101; {3'd4,3'd3,6'd26}:fixed_mask=7'b0110011; {3'd4,3'd3,6'd27}:fixed_mask=7'b0101110; {3'd4,3'd3,6'd28}:fixed_mask=7'b0101101; {3'd4,3'd3,6'd29}:fixed_mask=7'b0101011; {3'd4,3'd3,6'd30}:fixed_mask=7'b0100111; {3'd4,3'd3,6'd31}:fixed_mask=7'b0011110; {3'd4,3'd3,6'd32}:fixed_mask=7'b0011101; {3'd4,3'd3,6'd33}:fixed_mask=7'b0011011; {3'd4,3'd3,6'd34}:fixed_mask=7'b0010111; {3'd4,3'd3,6'd35}:fixed_mask=7'b0001111;
                {3'd4,3'd2,6'd1}:fixed_mask=7'b0111100; {3'd4,3'd2,6'd2}:fixed_mask=7'b0111010; {3'd4,3'd2,6'd3}:fixed_mask=7'b0111001; {3'd4,3'd2,6'd4}:fixed_mask=7'b0110110; {3'd4,3'd2,6'd5}:fixed_mask=7'b0110101; {3'd4,3'd2,6'd6}:fixed_mask=7'b0110011; {3'd4,3'd2,6'd7}:fixed_mask=7'b0101110; {3'd4,3'd2,6'd8}:fixed_mask=7'b0101101; {3'd4,3'd2,6'd9}:fixed_mask=7'b0101011; {3'd4,3'd2,6'd10}:fixed_mask=7'b0100111; {3'd4,3'd2,6'd11}:fixed_mask=7'b0011110; {3'd4,3'd2,6'd12}:fixed_mask=7'b0011101; {3'd4,3'd2,6'd13}:fixed_mask=7'b0011011; {3'd4,3'd2,6'd14}:fixed_mask=7'b0010111; {3'd4,3'd2,6'd15}:fixed_mask=7'b0001111;
                default: fixed_mask=7'b0;
            endcase
        end
    endfunction
    always_comb begin
        k = rows_i + cols_i; repairable_o = 1'b0; pattern_id_o = '0;
        for (candidate = 0; candidate < 35; candidate = candidate + 1) begin
            pattern = fixed_mask(rows_i, cols_i, candidate[5:0] + 6'd1);
            candidate_is_valid = (candidate < candidate_count(rows_i, cols_i)) && !conventional_overflow_i && !dictionary_overflow_i;
            for (row = 0; row < 7; row = row + 1)
                for (col = 0; col < 7; col = col + 1)
                    if ((row < k) && (col < k) && matrix_i[row*7+col] && pattern[row] && !pattern[col]) candidate_is_valid = 1'b0;
            if (candidate_is_valid && !repairable_o) begin repairable_o = 1'b1; pattern_id_o = candidate[5:0] + 1'b1; end
        end
    end
endmodule
`default_nettype wire
