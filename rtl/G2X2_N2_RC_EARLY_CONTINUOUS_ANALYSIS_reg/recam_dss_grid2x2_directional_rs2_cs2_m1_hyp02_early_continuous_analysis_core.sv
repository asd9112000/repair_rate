`default_nettype none

// Continuous-analysis EARLY control.  Each state-generation update invalidates
// only that SA's retained result and restarts its frozen four-config priority.
module recam_dss_grid2x2_directional_rs2_cs2_m1_hyp02_early_continuous_analysis_core (
    input  logic clk_i,
    input  logic rst_ni,
    input  logic state_update_i,
    input  logic [1:0] state_sa_i,
    input  logic [3:0] sa_bist_done_i,
    input  logic candidate_valid_i,
    input  logic [3:0] candidate_pattern_id_i,
    output logic scan_active_o,
    output logic [1:0] scan_sa_o,
    output logic [1:0] scan_slot_o,
    output logic [2:0] scan_config_id_o,
    output logic [3:0] solution_ready_o,
    output logic [3:0] solution_failed_o,
    output logic solution_commit_o,
    output logic [1:0] solution_sa_o,
    output logic [2:0] solution_config_o,
    output logic [3:0] solution_pattern_o,
    output logic solution_ready_pulse_o,
    output logic done_o,
    output logic group_repairable_o,
    output logic [1:0] failure_position_o
);
    typedef enum logic [0:0] {IDLE, SCAN} scan_state_t;

    scan_state_t scan_state_q;
    logic [1:0] scan_sa_q;
    logic [1:0] scan_rank_q;
    logic [3:0] pending_q;
    logic [3:0] solution_ready_q;
    logic [3:0] solution_failed_q;
    logic [1:0] selected_slot_q [0:3];
    logic [2:0] selected_config_q [0:3];
    logic [3:0] selected_pattern_q [0:3];
    logic [1:0] commit_sa_q;
    logic completed_q;
    logic a_released_q;
    logic a_borrows_q;
    logic b_borrows_q;
    logic c_released_q;
    logic [1:0] scan_slot;
    logic scan_slot_releases;
    logic scan_slot_borrows;
    logic commit_prefix_compatible;
    logic scan_prefix_compatible;
    logic commit_now;
    logic pending_any;
    logic [1:0] next_pending_sa;

    always_comb begin
        case (scan_rank_q)
            2'd0: scan_slot = 2'd1;
            2'd1: scan_slot = 2'd0;
            2'd2: scan_slot = 2'd3;
            default: scan_slot = 2'd2;
        endcase
        scan_config_id_o = 3'd0;
        case (scan_sa_q)
            2'd1, 2'd2: begin
                case (scan_slot)
                    2'd0: scan_config_id_o = 3'd0;
                    2'd1: scan_config_id_o = 3'd1;
                    2'd2: scan_config_id_o = 3'd2;
                    default: scan_config_id_o = 3'd3;
                endcase
            end
            default: begin
                case (scan_slot)
                    2'd0: scan_config_id_o = 3'd0;
                    2'd1: scan_config_id_o = 3'd4;
                    2'd2: scan_config_id_o = 3'd5;
                    default: scan_config_id_o = 3'd6;
                endcase
            end
        endcase
    end

    assign scan_slot_releases = (scan_slot == 2'd1) || (scan_slot == 2'd3);
    assign scan_slot_borrows = (scan_slot == 2'd2) || (scan_slot == 2'd3);
    assign scan_active_o = (scan_state_q == SCAN);
    assign scan_sa_o = scan_sa_q;
    assign scan_slot_o = scan_slot;
    assign solution_ready_o = solution_ready_q;
    assign solution_failed_o = solution_failed_q;

    always_comb begin
        pending_any = |pending_q;
        next_pending_sa = 2'd0;
        priority case (1'b1)
            pending_q[0]: next_pending_sa = 2'd0;
            pending_q[1]: next_pending_sa = 2'd1;
            pending_q[2]: next_pending_sa = 2'd2;
            default: next_pending_sa = 2'd3;
        endcase
    end

    always_comb begin
        commit_prefix_compatible = 1'b0;
        case (commit_sa_q)
            2'd0: commit_prefix_compatible = 1'b1;
            2'd1: commit_prefix_compatible = !a_borrows_q || selected_slot_q[1][0];
            2'd2: commit_prefix_compatible = !selected_slot_q[2][1] || a_released_q;
            default: commit_prefix_compatible =
                (!selected_slot_q[3][1] || c_released_q) &&
                (!b_borrows_q || selected_slot_q[3][0]);
        endcase
    end

    always_comb begin
        scan_prefix_compatible = 1'b0;
        case (scan_sa_q)
            2'd0: scan_prefix_compatible = 1'b1;
            2'd1: scan_prefix_compatible = !a_borrows_q || scan_slot_releases;
            2'd2: scan_prefix_compatible = !scan_slot_borrows || a_released_q;
            default: scan_prefix_compatible = (!scan_slot_borrows || c_released_q) && (!b_borrows_q || scan_slot_releases);
        endcase
    end

    assign commit_now = solution_ready_q[commit_sa_q] &&
                        sa_bist_done_i[commit_sa_q] &&
                        commit_prefix_compatible && !done_o && !completed_q;
    assign solution_commit_o = commit_now;
    assign solution_sa_o = commit_sa_q;
    assign solution_config_o = selected_config_q[commit_sa_q];
    assign solution_pattern_o = selected_pattern_q[commit_sa_q];

    always_ff @(posedge clk_i) begin
        done_o <= 1'b0;
        solution_ready_pulse_o <= 1'b0;
        if (!rst_ni) begin
            scan_state_q <= IDLE;
            scan_sa_q <= 2'd0;
            scan_rank_q <= 2'd0;
            pending_q <= 4'd0;
            solution_ready_q <= 4'd0;
            solution_failed_q <= 4'd0;
            commit_sa_q <= 2'd0;
            completed_q <= 1'b0;
            a_released_q <= 1'b0;
            a_borrows_q <= 1'b0;
            b_borrows_q <= 1'b0;
            c_released_q <= 1'b0;
            group_repairable_o <= 1'b0;
            failure_position_o <= 2'd0;
            selected_slot_q[0] <= 2'd0;
            selected_slot_q[1] <= 2'd0;
            selected_slot_q[2] <= 2'd0;
            selected_slot_q[3] <= 2'd0;
            selected_config_q[0] <= 3'd0;
            selected_config_q[1] <= 3'd0;
            selected_config_q[2] <= 3'd0;
            selected_config_q[3] <= 3'd0;
            selected_pattern_q[0] <= 4'd0;
            selected_pattern_q[1] <= 4'd0;
            selected_pattern_q[2] <= 4'd0;
            selected_pattern_q[3] <= 4'd0;
        end else begin
            if (state_update_i) begin
                completed_q <= 1'b0;
                solution_ready_q[state_sa_i] <= 1'b0;
                solution_failed_q[state_sa_i] <= 1'b0;
                if ((scan_state_q == SCAN) && (scan_sa_q == state_sa_i)) begin
                    scan_rank_q <= 2'd0;
                end else if (scan_state_q == IDLE) begin
                    scan_state_q <= SCAN;
                    scan_sa_q <= state_sa_i;
                    scan_rank_q <= 2'd0;
                end else begin
                    pending_q[state_sa_i] <= 1'b1;
                end
            end

            if (scan_state_q == SCAN &&
                !(state_update_i && scan_sa_q == state_sa_i)) begin
                if (candidate_valid_i && scan_prefix_compatible) begin
                    solution_ready_q[scan_sa_q] <= 1'b1;
                    selected_slot_q[scan_sa_q] <= scan_slot;
                    selected_config_q[scan_sa_q] <= scan_config_id_o;
                    selected_pattern_q[scan_sa_q] <= candidate_pattern_id_i;
                    solution_ready_pulse_o <= 1'b1;
                    if (pending_any) begin
                        scan_sa_q <= next_pending_sa;
                        scan_rank_q <= 2'd0;
                        pending_q[next_pending_sa] <= 1'b0;
                    end else begin
                        scan_state_q <= IDLE;
                    end
                end else if (scan_rank_q == 2'd3) begin
                    solution_failed_q[scan_sa_q] <= 1'b1;
                    if (pending_any) begin
                        scan_sa_q <= next_pending_sa;
                        scan_rank_q <= 2'd0;
                        pending_q[next_pending_sa] <= 1'b0;
                    end else begin
                        scan_state_q <= IDLE;
                    end
                end else begin
                    scan_rank_q <= scan_rank_q + 2'd1;
                end
            end else if ((scan_state_q == IDLE) && !state_update_i && pending_any) begin
                scan_state_q <= SCAN;
                scan_sa_q <= next_pending_sa;
                scan_rank_q <= 2'd0;
                pending_q[next_pending_sa] <= 1'b0;
            end

            if (solution_failed_q[commit_sa_q] && !completed_q) begin
                done_o <= 1'b1;
                completed_q <= 1'b1;
                group_repairable_o <= 1'b0;
                failure_position_o <= commit_sa_q;
            end else if (commit_now) begin
                case (commit_sa_q)
                    2'd0: begin
                        a_released_q <= selected_slot_q[0][0];
                        a_borrows_q <= selected_slot_q[0][1];
                    end
                    2'd1: b_borrows_q <= selected_slot_q[1][1];
                    2'd2: c_released_q <= selected_slot_q[2][0];
                    default: begin end
                endcase
                if (commit_sa_q == 2'd3) begin
                    done_o <= 1'b1;
                    completed_q <= 1'b1;
                    group_repairable_o <= 1'b1;
                end else begin
                    commit_sa_q <= commit_sa_q + 2'd1;
                end
            end
        end
    end
endmodule

`default_nettype wire
