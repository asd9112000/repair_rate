.DEFAULT_GOAL := all


.PHONY:  00_thesis
.PHONY:  all simulators tools clean
.PHONY:  gen_fault fault_generator_b fault_generator_rand_b
.PHONY:  organize_fault organize_fault_b
.PHONY:  basic_pe_b basic_pe_r bist_overlap_timing_b t1_date_latency_experiment_b bist_schedule_lpost_sensitivity_b
.PHONY:  rdr_b rdr_r
.PHONY:  sl_r sl_b
.PHONY:  sl_sram_r sl_sram_b
.PHONY:  dynamic_sharing_b dynamic_sharing_r dynamic_sram_recam_b dynamic_sram_recam_r hierarchical_recam_b hierarchical_recam_r
.PHONY:  test test_recam_overflow test_recam_paper_faithful test_remap_validator test_dynamic_spare_sharing_foundation test_dynamic_spare_sharing_policy test_solution_take_policy test_dynamic_spare_sharing_layout test_layout_2x2_regression test_directional_multi_config_analyzer test_directional_v2_group_global test_final_early_b2_priority_ab test_final_early_c1_priority_context_and_sa_order_study test_recam_dss_grid2x2_directional_rs2_cs2_m1_early_noscratch_rtl test_recam_dss_grid2x2_directional_rs2_cs2_m1_early_noscratch_c3 test_group_model_b2_compat_audit test_directional_v2_global_known_witness test_directional_v2_global_contains_greedy test_directional_v2_global_vs_bruteforce test_canonical_global_corpus_audit test_canonical_directional_early test_canonical_global_noscratch test_p2dom_grid2x2_directional_rs2_cs2_m1_normalized_group_global_noscratch_dfs_audit test_p3_synb_hyp02_phase4f_slot_static_oracle test_p3_synb_hyp02_exact_81path_proof test_p3_synb_hyp02_c_static_global test_dynamic_repair_rate_sweep test_dynamic_remap_output test_r3_group_plotting test_bira_latency test_dss_post_bist_latency test_dss_post_bist_latency_sweep test_phase4j_policy_tradeoff test_phase4k_group_dominance_analysis test_fault_address_bist test_bist_overlap_timing_model test_dss_timeline_correlation test_dss_formal_latency_preflight e0l_generate_candidate_corpus test_recam_common_models test_sram_recam_model test_sram_fault_collection_fifo test_sram_recam_dynamic_equivalence test_hierarchical_recam test_hierarchical_fault_models test_canonical_experiment test_canonical_sweep
.PHONY:  validate_remap_b validate_remap
.PHONY:  analyze_redundantrate analyze_spareline analyze_spareline_sram sim_DynamicSpareSharing
.PHONY:  test_grid2x2_directional_rs2_cs2_m1_normalized_group_global_noscratch_opt1_classcollapsed test_grid2x2_directional_rs2_cs2_m1_normalized_group_global_noscratch_integrated test_grid2x2_directional_rs2_cs2_m1_normalized_group_global_noscratch_atomic_commit test_grid2x2_directional_rs2_cs2_m1_normalized_group_global_noscratch_candidate_map_producer test_line1x4_single_hop_rs2_cs2_m1_normalized_streaming_early test_line1x4_single_hop_rs2_cs2_m1_normalized_global test_line1x4_single_hop_rs2_cs2_m1_normalized_global_opt1_classcollapsed test_n2_policy_decision_latency test_ca_live_state_relative recompute_ca_live_state_relative



# compiler settings
CXX = g++
CXXFLAGS = -I ./inc -std=c++17 -DPRINTTIME=true -DNDEBUG
OPTFLAGS = -flto -funroll-loops -finline-functions -O3 -ffast-math -march=native
WARNINGS = -g -Wall -Wextra
DEPFLAGS = -MMD -MP

# Build/output directories
BUILD_DIR = build
OBJDIR = $(BUILD_DIR)/obj
APP_OBJDIR = $(OBJDIR)/apps
TEST_OBJDIR = $(OBJDIR)/tests
BINDIR = $(BUILD_DIR)/bin
TESTDIR = $(BUILD_DIR)/tests
REPORTDIR = reports
SRCDIR = src
INCDIR = inc

# Source and object files
SRCS = $(wildcard $(SRCDIR)/*.cpp)
OBJS = $(patsubst $(SRCDIR)/%.cpp,$(OBJDIR)/%.o,$(SRCS))
APP_SRCS = basicPEarray.cpp RedundantRate.cpp SharedLine.cpp SharedLine_3way.cpp \
	SharedLine_SRAM.cpp DynamicSpareSharing.cpp \
	DynamicSpareSharing_SRAM_RECAM.cpp HierarchicalRECAM.cpp ValidateRemap.cpp \
	BistOverlapTiming.cpp T1DateLatencyExperiment.cpp BistScheduleLpostSensitivity.cpp
APP_OBJS = $(patsubst %.cpp,$(APP_OBJDIR)/%.o,$(APP_SRCS))
TEST_SRCS = tests/recam_cam_overflow_test.cpp \
	tests/recam_paper_faithful_test.cpp tests/remap_validator_test.cpp \
	tests/dynamic_spare_sharing_foundation_test.cpp \
	tests/dynamic_spare_sharing_policy_test.cpp \
	tests/solution_take_policy_test.cpp \
	tests/directional_v2_group_global_test.cpp \
	tests/final_early_c1_priority_context_and_sa_order_study.cpp \
	tests/final_early_c1r3_shared_collector_test.cpp \
	tests/final_early_c1r4_static_action_test.cpp \
	tests/final_early_c3_generate_lockstep.cpp \
	tests/group_model_b2_compat_audit.cpp \
	tests/canonical_global_corpus_audit.cpp \
	tests/directional_multi_config_analyzer_test.cpp \
	tests/p3_synb_hyp02_phase4f_slot_static_oracle_test.cpp \
	tests/p3_synb_hyp02_exact_81path_proof_test.cpp \
	tests/dynamic_spare_sharing_layout_test.cpp \
	tests/bira_latency_test.cpp \
	tests/dss_post_bist_latency_test.cpp \
	tests/dss_post_bist_latency_sweep_test.cpp \
	tests/phase4j_policy_tradeoff_test.cpp \
	tests/phase4k_group_dominance_analysis_test.cpp \
	tests/fault_address_bist_test.cpp \
	tests/bist_overlap_timing_model_test.cpp \
	tests/dss_timeline_correlation_test.cpp \
	tests/dss_formal_latency_preflight_test.cpp \
	tests/e0l_generate_candidate_corpus.cpp \
	tests/recam_common_models_test.cpp \
	tests/sram_recam_model_test.cpp \
	tests/sram_fault_collection_fifo_test.cpp \
	tests/sram_recam_dynamic_equivalence_test.cpp \
	tests/hierarchical_recam_simulator_test.cpp \
	tests/canonical_experiment_test.cpp
TEST_OBJS = $(patsubst tests/%.cpp,$(TEST_OBJDIR)/%.o,$(TEST_SRCS))
DEPS = $(OBJS:.o=.d) $(APP_OBJS:.o=.d) $(TEST_OBJS:.o=.d)

# Executables use no .o suffix. Object files are confined to build/obj.
BASIC_PE_TARGET = $(BINDIR)/basicPEarray
RDR_TARGET = $(BINDIR)/RedundantRate
SL_TARGET = $(BINDIR)/SharedLine
SL_SRAM_TARGET = $(BINDIR)/SharedLine_SRAM
SL_3WAY_TARGET = $(BINDIR)/SharedLine_3way
DYNAMIC_SHARING_TARGET = $(BINDIR)/DynamicSpareSharing
DYNAMIC_SRAM_RECAM_TARGET = $(BINDIR)/DynamicSpareSharing_SRAM_RECAM
HIERARCHICAL_RECAM_TARGET = $(BINDIR)/HierarchicalRECAM
REMAP_VALIDATOR_TARGET = $(BINDIR)/validate_remap
BIST_OVERLAP_TIMING_TARGET = $(BINDIR)/BistOverlapTiming
T1_DATE_LATENCY_EXPERIMENT_TARGET = $(BINDIR)/T1DateLatencyExperiment
BIST_SCHEDULE_LPOST_SENSITIVITY_TARGET = $(BINDIR)/BistScheduleLpostSensitivity
FAULT_GENERATOR_TARGET = $(BINDIR)/fault_generator
FAULT_GENERATOR_RAND_TARGET = $(BINDIR)/fault_generator_rand_amount
FAULT_ORGANIZER_TARGET = $(BINDIR)/fault_organizer

RECAM_OVERFLOW_TEST_TARGET = $(TESTDIR)/recam_cam_overflow_test
RECAM_PAPER_TEST_TARGET = $(TESTDIR)/recam_paper_faithful_test
REMAP_VALIDATOR_TEST_TARGET = $(TESTDIR)/remap_validator_test
DYNAMIC_FOUNDATION_TEST_TARGET = $(TESTDIR)/dynamic_spare_sharing_foundation_test
DYNAMIC_POLICY_TEST_TARGET = $(TESTDIR)/dynamic_spare_sharing_policy_test
SOLUTION_TAKE_TEST_TARGET = $(TESTDIR)/solution_take_policy_test
DIRECTIONAL_V2_GROUP_GLOBAL_TEST_TARGET = $(TESTDIR)/directional_v2_group_global_test
FINAL_EARLY_B2_PRIORITY_AB_TEST_TARGET = $(TESTDIR)/final_early_b2_priority_ab_test
FINAL_EARLY_C1_STUDY_TEST_TARGET = $(TESTDIR)/final_early_c1_priority_context_and_sa_order_study
FINAL_EARLY_C1R3_SHARED_COLLECTOR_TEST_TARGET = $(TESTDIR)/final_early_c1r3_shared_collector_test
FINAL_EARLY_C1R4_STATIC_ACTION_TEST_TARGET = $(TESTDIR)/final_early_c1r4_static_action_test
FINAL_EARLY_C3_GENERATE_LOCKSTEP_TEST_TARGET = $(TESTDIR)/final_early_c3_generate_lockstep_test
GROUP_MODEL_B2_COMPAT_AUDIT_TEST_TARGET = $(TESTDIR)/group_model_b2_compat_audit
DIRECTIONAL_MULTI_CONFIG_TEST_TARGET = $(TESTDIR)/directional_multi_config_analyzer_test
P3_SYNB_HYP02_PHASE4F_SLOT_STATIC_ORACLE_TEST_TARGET = $(TESTDIR)/p3_synb_hyp02_phase4f_slot_static_oracle_test
P3_SYNB_HYP02_EXACT_81PATH_PROOF_TEST_TARGET = $(TESTDIR)/p3_synb_hyp02_exact_81path_proof_test
DYNAMIC_LAYOUT_TEST_TARGET = $(TESTDIR)/dynamic_spare_sharing_layout_test
BIRA_LATENCY_TEST_TARGET = $(TESTDIR)/bira_latency_test
DSS_POST_BIST_LATENCY_TEST_TARGET = $(TESTDIR)/dss_post_bist_latency_test
DSS_POST_BIST_LATENCY_SWEEP_TEST_TARGET = $(TESTDIR)/dss_post_bist_latency_sweep_test
PHASE4J_POLICY_TRADEOFF_TEST_TARGET = $(TESTDIR)/phase4j_policy_tradeoff_test
PHASE4K_GROUP_DOMINANCE_ANALYSIS_TEST_TARGET = $(TESTDIR)/phase4k_group_dominance_analysis_test
FAULT_ADDRESS_BIST_TEST_TARGET = $(TESTDIR)/fault_address_bist_test
BIST_OVERLAP_TIMING_MODEL_TEST_TARGET = $(TESTDIR)/bist_overlap_timing_model_test
DSS_TIMELINE_CORRELATION_TEST_TARGET = $(TESTDIR)/dss_timeline_correlation_test
DSS_FORMAL_LATENCY_PREFLIGHT_TEST_TARGET = $(TESTDIR)/dss_formal_latency_preflight_test
E0L_CANDIDATE_CORPUS_TARGET = $(TESTDIR)/e0l_generate_candidate_corpus
RECAM_COMMON_MODELS_TEST_TARGET = $(TESTDIR)/recam_common_models_test
SRAM_RECAM_MODEL_TEST_TARGET = $(TESTDIR)/sram_recam_model_test
SRAM_FAULT_FIFO_TEST_TARGET = $(TESTDIR)/sram_fault_collection_fifo_test
SRAM_RECAM_DYNAMIC_TEST_TARGET = $(TESTDIR)/sram_recam_dynamic_equivalence_test
HIERARCHICAL_RECAM_TEST_TARGET = $(TESTDIR)/hierarchical_recam_simulator_test
CANONICAL_EXPERIMENT_TEST_TARGET = $(TESTDIR)/canonical_experiment_test
P2DOM_GLOBAL_DFS_AUDIT_TEST_TARGET = $(TESTDIR)/p2dom_grid2x2_directional_rs2_cs2_m1_normalized_global_noscratch_dfs_audit_test
P3BLRTLB_CPP_ORACLE_CORPUS_TARGET = $(TESTDIR)/p3blrtlb_cpp_oracle_corpus
P3BLRTLC_CPP_ORACLE_CORPUS_TARGET = $(TESTDIR)/p3blrtlc_cpp_oracle_corpus

clean:
	rm -rf $(BUILD_DIR)

all: simulators tools

simulators: basic_pe_b rdr_b sl_b sl_sram_b dynamic_sharing_b dynamic_sram_recam_b hierarchical_recam_b

tools: validate_remap_b fault_generator_b fault_generator_rand_b organize_fault_b

$(BIST_OVERLAP_TIMING_TARGET): $(APP_OBJDIR)/BistOverlapTiming.o $(OBJS) | $(BINDIR)
	$(CXX) $(WARNINGS) $(CXXFLAGS) $(OPTFLAGS) $^ -o $@

$(T1_DATE_LATENCY_EXPERIMENT_TARGET): $(APP_OBJDIR)/T1DateLatencyExperiment.o $(OBJS) | $(BINDIR)
	$(CXX) $(WARNINGS) $(CXXFLAGS) $(OPTFLAGS) $^ -o $@

$(BIST_SCHEDULE_LPOST_SENSITIVITY_TARGET): $(APP_OBJDIR)/BistScheduleLpostSensitivity.o $(OBJS) | $(BINDIR)
	$(CXX) $(WARNINGS) $(CXXFLAGS) $(OPTFLAGS) $^ -o $@

$(OBJDIR) $(APP_OBJDIR) $(TEST_OBJDIR) $(BINDIR) $(TESTDIR):
	@mkdir -p $@

$(OBJDIR)/%.o: $(SRCDIR)/%.cpp | $(OBJDIR)
	$(CXX) $(WARNINGS) $(CXXFLAGS) $(OPTFLAGS) $(DEPFLAGS) -c $< -o $@

$(APP_OBJDIR)/%.o: %.cpp | $(APP_OBJDIR)
	$(CXX) $(WARNINGS) $(CXXFLAGS) $(OPTFLAGS) $(DEPFLAGS) -c $< -o $@

$(TEST_OBJDIR)/%.o: tests/%.cpp | $(TEST_OBJDIR)
	$(CXX) $(WARNINGS) $(CXXFLAGS) $(DEPFLAGS) -c $< -o $@

-include $(DEPS)

$(BASIC_PE_TARGET): $(APP_OBJDIR)/basicPEarray.o $(OBJS) | $(BINDIR)
	$(CXX) $(WARNINGS) $(CXXFLAGS) $(OPTFLAGS) $^ -o $@

$(RDR_TARGET): $(APP_OBJDIR)/RedundantRate.o $(OBJS) | $(BINDIR)
	$(CXX) $(WARNINGS) $(CXXFLAGS) $(OPTFLAGS) $^ -o $@

$(SL_TARGET): $(APP_OBJDIR)/SharedLine.o $(OBJS) | $(BINDIR)
	$(CXX) $(WARNINGS) $(CXXFLAGS) $(OPTFLAGS) $^ -o $@

$(SL_3WAY_TARGET): $(APP_OBJDIR)/SharedLine_3way.o $(OBJS) | $(BINDIR)
	$(CXX) $(WARNINGS) $(CXXFLAGS) $(OPTFLAGS) $^ -o $@

$(SL_SRAM_TARGET): $(APP_OBJDIR)/SharedLine_SRAM.o $(OBJS) | $(BINDIR)
	$(CXX) $(WARNINGS) $(CXXFLAGS) $(OPTFLAGS) $^ -o $@

$(DYNAMIC_SHARING_TARGET): $(APP_OBJDIR)/DynamicSpareSharing.o $(OBJS) | $(BINDIR)
	$(CXX) $(WARNINGS) $(CXXFLAGS) $(OPTFLAGS) $^ -o $@

$(DYNAMIC_SRAM_RECAM_TARGET): $(APP_OBJDIR)/DynamicSpareSharing_SRAM_RECAM.o $(OBJS) | $(BINDIR)
	$(CXX) $(WARNINGS) $(CXXFLAGS) $(OPTFLAGS) $^ -o $@

$(HIERARCHICAL_RECAM_TARGET): $(APP_OBJDIR)/HierarchicalRECAM.o $(OBJS) | $(BINDIR)
	$(CXX) $(WARNINGS) $(CXXFLAGS) $(OPTFLAGS) $^ -o $@

$(REMAP_VALIDATOR_TARGET): $(APP_OBJDIR)/ValidateRemap.o $(OBJS) | $(BINDIR)
	$(CXX) $(WARNINGS) $(CXXFLAGS) $(OPTFLAGS) $^ -o $@

$(FAULT_GENERATOR_TARGET): fault_generator/fault_generator.cpp | $(BINDIR)
	$(CXX) $(WARNINGS) $(CXXFLAGS) $(OPTFLAGS) $< -o $@

$(FAULT_GENERATOR_RAND_TARGET): fault_generator/fault_generator_rand_amount.cpp | $(BINDIR)
	$(CXX) $(WARNINGS) $(CXXFLAGS) $(OPTFLAGS) $< -o $@

$(FAULT_ORGANIZER_TARGET): fault_generator/fault_organizer.cpp \
	src/FaultOrganizer.cpp inc/FaultOrganizer.hpp inc/Fault.hpp | $(BINDIR)
	$(CXX) $(WARNINGS) $(CXXFLAGS) $(OPTFLAGS) \
		fault_generator/fault_organizer.cpp src/FaultOrganizer.cpp -o $@

#===============================================
#
# 					Compile
#
#===============================================

basic_pe_b: $(BASIC_PE_TARGET)

rdr_b: $(RDR_TARGET)

sl_b: $(SL_TARGET)

sl_sram_b: $(SL_SRAM_TARGET)

dynamic_sharing_b: $(DYNAMIC_SHARING_TARGET)

dynamic_sram_recam_b: $(DYNAMIC_SRAM_RECAM_TARGET)

hierarchical_recam_b: $(HIERARCHICAL_RECAM_TARGET)

validate_remap_b: $(REMAP_VALIDATOR_TARGET)

bist_overlap_timing_b: $(BIST_OVERLAP_TIMING_TARGET)

t1_date_latency_experiment_b: $(T1_DATE_LATENCY_EXPERIMENT_TARGET)

bist_schedule_lpost_sensitivity_b: $(BIST_SCHEDULE_LPOST_SENSITIVITY_TARGET)

fault_generator_b: $(FAULT_GENERATOR_TARGET)

fault_generator_rand_b: $(FAULT_GENERATOR_RAND_TARGET)

organize_fault_b: $(FAULT_ORGANIZER_TARGET)

$(RECAM_OVERFLOW_TEST_TARGET): $(TEST_OBJDIR)/recam_cam_overflow_test.o $(OBJS) | $(TESTDIR)
	$(CXX) $(WARNINGS) $(CXXFLAGS) $^ -o $@

test_recam_overflow: $(RECAM_OVERFLOW_TEST_TARGET)
	./$(RECAM_OVERFLOW_TEST_TARGET)

$(RECAM_PAPER_TEST_TARGET): $(TEST_OBJDIR)/recam_paper_faithful_test.o $(OBJS) | $(TESTDIR)
	$(CXX) $(WARNINGS) $(CXXFLAGS) $^ -o $@

test_recam_paper_faithful: $(RECAM_PAPER_TEST_TARGET)
	./$(RECAM_PAPER_TEST_TARGET)

$(REMAP_VALIDATOR_TEST_TARGET): $(TEST_OBJDIR)/remap_validator_test.o $(OBJS) | $(TESTDIR)
	$(CXX) $(WARNINGS) $(CXXFLAGS) $^ -o $@

test_remap_validator: $(REMAP_VALIDATOR_TEST_TARGET)
	./$(REMAP_VALIDATOR_TEST_TARGET)

$(DYNAMIC_FOUNDATION_TEST_TARGET): $(TEST_OBJDIR)/dynamic_spare_sharing_foundation_test.o $(OBJS) | $(TESTDIR)
	$(CXX) $(WARNINGS) $(CXXFLAGS) $^ -o $@

test_dynamic_spare_sharing_foundation: $(DYNAMIC_FOUNDATION_TEST_TARGET)
	./$(DYNAMIC_FOUNDATION_TEST_TARGET)

$(DYNAMIC_POLICY_TEST_TARGET): $(TEST_OBJDIR)/dynamic_spare_sharing_policy_test.o $(OBJS) | $(TESTDIR)
	$(CXX) $(WARNINGS) $(CXXFLAGS) $^ -o $@

test_dynamic_spare_sharing_policy: $(DYNAMIC_POLICY_TEST_TARGET)
	./$(DYNAMIC_POLICY_TEST_TARGET)

$(SOLUTION_TAKE_TEST_TARGET): $(TEST_OBJDIR)/solution_take_policy_test.o $(OBJS) | $(TESTDIR)
	$(CXX) $(WARNINGS) $(CXXFLAGS) $^ -o $@

test_solution_take_policy: $(SOLUTION_TAKE_TEST_TARGET)
	./$(SOLUTION_TAKE_TEST_TARGET)

$(DIRECTIONAL_V2_GROUP_GLOBAL_TEST_TARGET): $(TEST_OBJDIR)/directional_v2_group_global_test.o $(OBJS) | $(TESTDIR)
	$(CXX) $(WARNINGS) $(CXXFLAGS) $^ -o $@

test_directional_v2_group_global: $(DIRECTIONAL_V2_GROUP_GLOBAL_TEST_TARGET)
	./$(DIRECTIONAL_V2_GROUP_GLOBAL_TEST_TARGET)

$(FINAL_EARLY_B2_PRIORITY_AB_TEST_TARGET): $(TEST_OBJDIR)/final_early_b2_priority_ab_test.o $(OBJS) | $(TESTDIR)
	$(CXX) $(WARNINGS) $(CXXFLAGS) $^ -o $@

test_final_early_b2_priority_ab: $(FINAL_EARLY_B2_PRIORITY_AB_TEST_TARGET)
	./$(FINAL_EARLY_B2_PRIORITY_AB_TEST_TARGET)

$(FINAL_EARLY_C1_STUDY_TEST_TARGET): $(TEST_OBJDIR)/final_early_c1_priority_context_and_sa_order_study.o $(OBJS) | $(TESTDIR)
	$(CXX) $(WARNINGS) $(CXXFLAGS) $^ -o $@

test_final_early_c1_priority_context_and_sa_order_study: $(FINAL_EARLY_C1_STUDY_TEST_TARGET)
	./$(FINAL_EARLY_C1_STUDY_TEST_TARGET)

$(FINAL_EARLY_C1R3_SHARED_COLLECTOR_TEST_TARGET): $(TEST_OBJDIR)/final_early_c1r3_shared_collector_test.o $(OBJS) | $(TESTDIR)
	$(CXX) $(WARNINGS) $(CXXFLAGS) $^ -o $@

test_final_early_c1r3_shared_collector: $(FINAL_EARLY_C1R3_SHARED_COLLECTOR_TEST_TARGET)
	./$(FINAL_EARLY_C1R3_SHARED_COLLECTOR_TEST_TARGET)

$(FINAL_EARLY_C1R4_STATIC_ACTION_TEST_TARGET): $(TEST_OBJDIR)/final_early_c1r4_static_action_test.o $(OBJS) | $(TESTDIR)
	$(CXX) $(WARNINGS) $(CXXFLAGS) $^ -o $@

test_final_early_c1r4_static_action: $(FINAL_EARLY_C1R4_STATIC_ACTION_TEST_TARGET)
	./$(FINAL_EARLY_C1R4_STATIC_ACTION_TEST_TARGET)

test_g2x2_r_static_global_lockstep: $(OBJS)
	verilator -Wall -Wno-fatal --cc --exe --top-module recam_dss_g2x2_r_static_global_core --Mdir build/rtl/verilator/recam_dss_g2x2_r_static_global_lockstep -CFLAGS "-std=c++17 -I$(abspath inc)" rtl/g2x2_r_group/dss_v2_params_pkg.sv rtl/g2x2_r_group/dss_v2_types_pkg.sv rtl/g2x2_r_group/dss_v2_group_candidate_store.sv rtl/g2x2_r_group/dss_v2_group_slot_decode.sv rtl/g2x2_r_group/recam_dss_g2x2_r_static_selector.sv rtl/g2x2_r_group/recam_dss_g2x2_r_static_global_core.sv $(abspath tb/dss_g2x2_r/recam_dss_g2x2_r_static_global_lockstep_test.cpp) $(abspath $(OBJS))
	$(MAKE) -s -C build/rtl/verilator/recam_dss_g2x2_r_static_global_lockstep -f Vrecam_dss_g2x2_r_static_global_core.mk
	build/rtl/verilator/recam_dss_g2x2_r_static_global_lockstep/Vrecam_dss_g2x2_r_static_global_core $(LOCKSTEP_VECTORS)

.PHONY: test_l1x4_r_group_v1_functional test_l1x4_r_group_v1_selector test_l1x4_r_group_v1_core test_l1x4_r_group_v1_lockstep

test_l1x4_r_group_v1_selector:
	scripts/simulation/run_verilator_test.sh recam_dss_l1x4_r_static_selector \
		rtl/L1X4_R_GROUP_V1/recam_dss_l1x4_r_static_selector.sv \
		tb/L1X4_R_GROUP_V1/recam_dss_l1x4_r_static_selector_test.cpp

test_l1x4_r_group_v1_core:
	scripts/simulation/run_verilator_test.sh recam_dss_l1x4_r_static_global_core \
		rtl/L1X4_R_GROUP_V1/recam_dss_l1x4_r_static_global_core.sv \
		tb/L1X4_R_GROUP_V1/recam_dss_l1x4_r_static_global_core_test.cpp \
		rtl/L1X4_R_GROUP_V1/dss_v2_params_pkg.sv \
		rtl/L1X4_R_GROUP_V1/dss_v2_types_pkg.sv \
		rtl/L1X4_R_GROUP_V1/dss_v2_group_candidate_store.sv \
		rtl/L1X4_R_GROUP_V1/dss_v2_group_slot_decode.sv \
		rtl/L1X4_R_GROUP_V1/recam_dss_l1x4_r_static_selector.sv

test_l1x4_r_group_v1_lockstep: $(OBJS)
	verilator -Wall -Wno-fatal --cc --exe --top-module recam_dss_l1x4_r_static_global_core --Mdir build/rtl/verilator/l1x4_r_group_v1_lockstep -CFLAGS "-std=c++17 -I$(abspath inc)" rtl/L1X4_R_GROUP_V1/dss_v2_params_pkg.sv rtl/L1X4_R_GROUP_V1/dss_v2_types_pkg.sv rtl/L1X4_R_GROUP_V1/dss_v2_group_candidate_store.sv rtl/L1X4_R_GROUP_V1/dss_v2_group_slot_decode.sv rtl/L1X4_R_GROUP_V1/recam_dss_l1x4_r_static_selector.sv rtl/L1X4_R_GROUP_V1/recam_dss_l1x4_r_static_global_core.sv $(abspath tb/L1X4_R_GROUP_V1/recam_dss_l1x4_r_static_global_lockstep_test.cpp) $(abspath $(OBJS))
	$(MAKE) -s -C build/rtl/verilator/l1x4_r_group_v1_lockstep -f Vrecam_dss_l1x4_r_static_global_core.mk
	build/rtl/verilator/l1x4_r_group_v1_lockstep/Vrecam_dss_l1x4_r_static_global_core $(LOCKSTEP_VECTORS)

test_l1x4_r_group_v1_functional: test_l1x4_r_group_v1_selector test_l1x4_r_group_v1_core test_p3_synb_hyp02_exact_81path_proof
	$(MAKE) test_l1x4_r_group_v1_lockstep LOCKSTEP_VECTORS=10
	$(MAKE) test_l1x4_r_group_v1_lockstep LOCKSTEP_VECTORS=1000

test_recam_dss_grid2x2_directional_rs2_cs2_m1_early_noscratch_rtl:
	scripts/simulation/run_verilator_test.sh recam_dss_grid2x2_directional_rs2_cs2_m1_early_noscratch_core \
		rtl/recam_dss_grid2x2_directional_rs2_cs2_m1_early_noscratch/recam_dss_grid2x2_directional_rs2_cs2_m1_early_noscratch_core.sv \
		tb/recam_dss_grid2x2_directional_rs2_cs2_m1_early_noscratch/recam_dss_grid2x2_directional_rs2_cs2_m1_early_noscratch_core_test.cpp

$(FINAL_EARLY_C3_GENERATE_LOCKSTEP_TEST_TARGET): $(TEST_OBJDIR)/final_early_c3_generate_lockstep.o $(OBJS) | $(TESTDIR)
	$(CXX) $(WARNINGS) $(CXXFLAGS) $^ -o $@

test_recam_dss_grid2x2_directional_rs2_cs2_m1_early_noscratch_c3: $(FINAL_EARLY_C3_GENERATE_LOCKSTEP_TEST_TARGET)
	./$(FINAL_EARLY_C3_GENERATE_LOCKSTEP_TEST_TARGET)
	scripts/simulation/run_verilator_test.sh recam_dss_grid2x2_directional_rs2_cs2_m1_early_noscratch_core \
		rtl/recam_dss_grid2x2_directional_rs2_cs2_m1_early_noscratch/recam_dss_grid2x2_directional_rs2_cs2_m1_early_noscratch_core.sv \
		tb/recam_dss_grid2x2_directional_rs2_cs2_m1_early_noscratch/recam_dss_grid2x2_directional_rs2_cs2_m1_early_noscratch_lockstep_test.cpp

$(GROUP_MODEL_B2_COMPAT_AUDIT_TEST_TARGET): $(TEST_OBJDIR)/group_model_b2_compat_audit.o $(OBJS) | $(TESTDIR)
	$(CXX) $(WARNINGS) $(CXXFLAGS) $^ -o $@

test_group_model_b2_compat_audit: $(GROUP_MODEL_B2_COMPAT_AUDIT_TEST_TARGET)
	./$(GROUP_MODEL_B2_COMPAT_AUDIT_TEST_TARGET)

test_directional_v2_global_known_witness: test_directional_v2_group_global

test_directional_v2_global_contains_greedy: test_directional_v2_group_global

test_directional_v2_global_vs_bruteforce: test_directional_v2_group_global

$(TESTDIR)/canonical_global_corpus_audit: $(TEST_OBJDIR)/canonical_global_corpus_audit.o $(OBJS) | $(TESTDIR)
	$(CXX) $(WARNINGS) $(CXXFLAGS) $^ -o $@

test_canonical_global_corpus_audit: $(TESTDIR)/canonical_global_corpus_audit
	./$(TESTDIR)/canonical_global_corpus_audit \
		tmp/repair_rate_matrix_v2_normalized_1k \
		tmp/canonical_global_closure

test_canonical_directional_early:
	scripts/simulation/run_verilator_test.sh recam_dss_canonical_streaming_early_core \
		rtl/dss_canonical/policy/early/recam_dss_canonical_streaming_early_core.v \
		tb/dss_canonical/recam_dss_canonical_streaming_early_core_test.cpp \
		rtl/dss_v2/common/dss_v2_params_pkg.sv \
		rtl/dss_v2/common/dss_v2_types_pkg.sv \
		rtl/dss_v2/group/dss_v2_group_slot_decode.sv \
		rtl/dss_v2/topology/dss_topology_2x2_directional.sv \
		rtl/dss_v2/resource/dss_v2_resource_feasibility.sv \
		rtl/dss_v2/rs3cs3m1/dss_v2_rs3cs3m1_config_table.sv \
		rtl/dss_v2/rs3cs3m1/dss_v2_rs3cs3m1_topology.sv \
		rtl/dss_v2/resource/dss_v2_resource_ledger.sv \
		rtl/dss_v2/adapter/dss_v2_legacy_ledger_diagnostic_adapter.sv \
		-- 2 1000
	scripts/simulation/run_verilator_test.sh recam_dss_canonical_streaming_early_core \
		rtl/dss_canonical/policy/early/recam_dss_canonical_streaming_early_core.v \
		tb/dss_canonical/recam_dss_canonical_streaming_early_core_test.cpp \
		rtl/dss_v2/common/dss_v2_params_pkg.sv \
		rtl/dss_v2/common/dss_v2_types_pkg.sv \
		rtl/dss_v2/group/dss_v2_group_slot_decode.sv \
		rtl/dss_v2/topology/dss_topology_2x2_directional.sv \
		rtl/dss_v2/resource/dss_v2_resource_feasibility.sv \
		rtl/dss_v2/rs3cs3m1/dss_v2_rs3cs3m1_config_table.sv \
		rtl/dss_v2/rs3cs3m1/dss_v2_rs3cs3m1_topology.sv \
		rtl/dss_v2/resource/dss_v2_resource_ledger.sv \
		rtl/dss_v2/adapter/dss_v2_legacy_ledger_diagnostic_adapter.sv \
		-GRESOURCE_POINT=3 -- 3 1000

test_canonical_global_noscratch:
	scripts/simulation/run_verilator_test.sh recam_dss_canonical_global_noscratch_core \
		rtl/dss_canonical/policy/global/recam_dss_canonical_global_noscratch_core.v \
		tb/dss_canonical/recam_dss_canonical_global_noscratch_core_test.cpp

test_grid2x2_directional_rs2_cs2_m1_normalized_group_global_noscratch_opt1_classcollapsed:
	scripts/simulation/run_verilator_test.sh tb_grid2x2_directional_rs2_cs2_m1_normalized_group_global_noscratch_opt1_classcollapsed_equivalence \
		tb/dss_canonical/tb_grid2x2_directional_rs2_cs2_m1_normalized_group_global_noscratch_opt1_classcollapsed_equivalence.v \
		tb/dss_canonical/tb_grid2x2_directional_rs2_cs2_m1_normalized_group_global_noscratch_opt1_classcollapsed_equivalence.cpp \
		rtl/dss_canonical/policy/global/recam_dss_canonical_global_noscratch_core.v \
		rtl/dss_canonical/policy/global/recam_dss_grid2x2_directional_rs2_cs2_m1_normalized_group_global_noscratch_opt1_classcollapsed_core.v

test_grid2x2_directional_rs2_cs2_m1_normalized_group_global_noscratch_atomic_commit:
	scripts/simulation/run_verilator_test.sh recam_dss_grid2x2_directional_rs2_cs2_m1_normalized_group_global_noscratch_atomic_group_commit \
		rtl/dss_canonical/policy/global/recam_dss_grid2x2_directional_rs2_cs2_m1_normalized_group_global_noscratch_atomic_group_commit.v \
		tb/dss_canonical/tb_grid2x2_directional_rs2_cs2_m1_normalized_group_global_noscratch_atomic_commit.cpp

test_grid2x2_directional_rs2_cs2_m1_normalized_group_global_noscratch_candidate_map_producer:
	scripts/simulation/run_verilator_test.sh recam_dss_grid2x2_directional_rs2_cs2_m1_normalized_group_global_noscratch_candidate_map_producer \
		rtl/dss_canonical/policy/global/recam_dss_grid2x2_directional_rs2_cs2_m1_normalized_group_global_noscratch_candidate_map_producer.v \
		tb/dss_canonical/tb_grid2x2_directional_rs2_cs2_m1_normalized_group_global_noscratch_candidate_map_producer.cpp \
		rtl/dss_v2/common/dss_v2_params_pkg.sv \
		rtl/dss_v2/common/dss_v2_types_pkg.sv \
		rtl/dss_v2/group/dss_v2_group_slot_decode.sv \
		rtl/recam/recam_shared_config_analyzer.sv \
		rtl/dss_canonical/policy/global/recam_dss_grid2x2_directional_rs2_cs2_m1_normalized_group_global_noscratch_candidate_transition_adapter.v

test_grid2x2_directional_rs2_cs2_m1_normalized_group_global_noscratch_integrated:
	scripts/simulation/run_verilator_test.sh tb_grid2x2_directional_rs2_cs2_m1_normalized_group_global_noscratch_integrated_equivalence \
		tb/dss_canonical/tb_grid2x2_directional_rs2_cs2_m1_normalized_group_global_noscratch_integrated_equivalence.v \
		tb/dss_canonical/tb_grid2x2_directional_rs2_cs2_m1_normalized_group_global_noscratch_integrated_equivalence.cpp \
		rtl/dss_v2/common/dss_v2_params_pkg.sv \
		rtl/dss_v2/common/dss_v2_types_pkg.sv \
		rtl/dss_v2/group/dss_v2_group_slot_decode.sv \
		rtl/recam/recam_shared_config_analyzer.sv \
		rtl/dss_canonical/policy/global/recam_dss_grid2x2_directional_rs2_cs2_m1_normalized_group_global_noscratch_candidate_transition_adapter.v \
		rtl/dss_canonical/policy/global/recam_dss_grid2x2_directional_rs2_cs2_m1_normalized_group_global_noscratch_candidate_map_producer.v \
		rtl/dss_canonical/policy/global/recam_dss_canonical_global_noscratch_core.v \
		rtl/dss_canonical/policy/global/recam_dss_grid2x2_directional_rs2_cs2_m1_normalized_group_global_noscratch_opt1_classcollapsed_core.v \
		rtl/dss_canonical/policy/global/recam_dss_grid2x2_directional_rs2_cs2_m1_normalized_group_global_noscratch_atomic_group_commit.v \
		rtl/dss_canonical/top/recam_dss_grid2x2_directional_rs2_cs2_m1_normalized_group_global_noscratch_integrated_shell.v \
		rtl/dss_canonical/top/recam_dss_grid2x2_directional_rs2_cs2_m1_normalized_group_global_noscratch_integrated_top.v \
		rtl/dss_canonical/top/recam_dss_grid2x2_directional_rs2_cs2_m1_normalized_group_global_noscratch_opt1_classcollapsed_integrated_top.v

test_line1x4_single_hop_rs2_cs2_m1_normalized_streaming_early: $(P3BLRTLB_CPP_ORACLE_CORPUS_TARGET)
	mkdir -p tmp
	./$(P3BLRTLB_CPP_ORACLE_CORPUS_TARGET)
	scripts/simulation/run_verilator_test.sh recam_dss_line1x4_rs2_cs2_m1_normalized_streaming_early_core \
		rtl/dss_1x4/policy/recam_dss_line1x4_rs2_cs2_m1_normalized_streaming_early_core.v \
		tb/dss_1x4/recam_dss_line1x4_rs2_cs2_m1_normalized_streaming_early_core_test.cpp \
		-- tmp/p3blrtlb_cpp_rtl_oracle.txt
	scripts/simulation/run_verilator_test.sh recam_dss_line1x4_rs2_cs2_m1_normalized_streaming_early_top \
		rtl/dss_1x4/top/recam_dss_line1x4_rs2_cs2_m1_normalized_streaming_early_top.v \
		tb/dss_1x4/recam_dss_line1x4_rs2_cs2_m1_normalized_streaming_early_top_test.cpp \
		rtl/dss_1x4/producer/recam_dss_line1x4_rs2_cs2_m1_normalized_shared_analyzer.v \
		rtl/dss_1x4/producer/recam_dss_line1x4_rs2_cs2_m1_normalized_candidate_producer.v \
		rtl/dss_1x4/policy/recam_dss_line1x4_rs2_cs2_m1_normalized_streaming_early_core.v

$(P3BLRTLB_CPP_ORACLE_CORPUS_TARGET): $(TEST_OBJDIR)/p3blrtlb_cpp_oracle_corpus.o $(OBJS) | $(TESTDIR)
	$(CXX) $(WARNINGS) $(CXXFLAGS) $^ -o $@

test_line1x4_single_hop_rs2_cs2_m1_normalized_global: $(P3BLRTLC_CPP_ORACLE_CORPUS_TARGET)
	mkdir -p tmp
	./$(P3BLRTLC_CPP_ORACLE_CORPUS_TARGET)
	scripts/simulation/run_verilator_test.sh recam_dss_line1x4_rs2_cs2_m1_normalized_global_core \
		rtl/dss_1x4/policy/recam_dss_line1x4_rs2_cs2_m1_normalized_global_core.v \
		tb/dss_1x4/recam_dss_line1x4_rs2_cs2_m1_normalized_global_core_test.cpp \
		-- tmp/p3blrtlc_cpp_rtl_oracle.txt
	scripts/simulation/run_verilator_test.sh recam_dss_line1x4_rs2_cs2_m1_normalized_global_atomic_group_commit \
		rtl/dss_1x4/policy/recam_dss_line1x4_rs2_cs2_m1_normalized_global_atomic_group_commit.v \
		tb/dss_1x4/recam_dss_line1x4_rs2_cs2_m1_normalized_global_atomic_group_commit_test.cpp
	scripts/simulation/run_verilator_test.sh recam_dss_line1x4_rs2_cs2_m1_normalized_global_top \
		rtl/dss_1x4/top/recam_dss_line1x4_rs2_cs2_m1_normalized_global_top.v \
		tb/dss_1x4/recam_dss_line1x4_rs2_cs2_m1_normalized_global_top_test.cpp \
		rtl/dss_1x4/producer/recam_dss_line1x4_rs2_cs2_m1_normalized_shared_analyzer.v \
		rtl/dss_1x4/producer/recam_dss_line1x4_rs2_cs2_m1_normalized_candidate_producer.v \
		rtl/dss_1x4/policy/recam_dss_line1x4_rs2_cs2_m1_normalized_global_core.v \
		rtl/dss_1x4/policy/recam_dss_line1x4_rs2_cs2_m1_normalized_global_atomic_group_commit.v
test_line1x4_single_hop_rs2_cs2_m1_normalized_global_opt1_classcollapsed: $(P3BLRTLC_CPP_ORACLE_CORPUS_TARGET)
	mkdir -p tmp
	./$(P3BLRTLC_CPP_ORACLE_CORPUS_TARGET)
	scripts/simulation/run_verilator_test.sh recam_dss_line1x4_rs2_cs2_m1_normalized_global_opt1_classcollapsed_core \
		rtl/dss_1x4/policy/recam_dss_line1x4_rs2_cs2_m1_normalized_global_opt1_classcollapsed_core.v \
		tb/dss_1x4/recam_dss_line1x4_rs2_cs2_m1_normalized_global_opt1_classcollapsed_core_test.cpp \
		rtl/dss_1x4/policy/recam_dss_line1x4_rs2_cs2_m1_normalized_global_core.v \
		-- tmp/p3blrtlc_cpp_rtl_oracle.txt
	scripts/simulation/run_verilator_test.sh recam_dss_line1x4_rs2_cs2_m1_normalized_global_opt1_classcollapsed_top \
		rtl/dss_1x4/top/recam_dss_line1x4_rs2_cs2_m1_normalized_global_opt1_classcollapsed_top.v \
		tb/dss_1x4/recam_dss_line1x4_rs2_cs2_m1_normalized_global_opt1_classcollapsed_top_test.cpp \
		rtl/dss_1x4/top/recam_dss_line1x4_rs2_cs2_m1_normalized_global_top.v \
		rtl/dss_1x4/producer/recam_dss_line1x4_rs2_cs2_m1_normalized_shared_analyzer.v \
		rtl/dss_1x4/producer/recam_dss_line1x4_rs2_cs2_m1_normalized_candidate_producer.v \
		rtl/dss_1x4/policy/recam_dss_line1x4_rs2_cs2_m1_normalized_global_core.v \
		rtl/dss_1x4/policy/recam_dss_line1x4_rs2_cs2_m1_normalized_global_atomic_group_commit.v
	scripts/simulation/run_verilator_test.sh tb_recam_dss_line1x4_rs2_cs2_m1_normalized_global_opt1_classcollapsed_equivalence \
		tb/dss_1x4/tb_recam_dss_line1x4_rs2_cs2_m1_normalized_global_opt1_classcollapsed_equivalence.v \
		tb/dss_1x4/tb_recam_dss_line1x4_rs2_cs2_m1_normalized_global_opt1_classcollapsed_equivalence.cpp \
		rtl/dss_1x4/policy/recam_dss_line1x4_rs2_cs2_m1_normalized_global_core.v \
		rtl/dss_1x4/policy/recam_dss_line1x4_rs2_cs2_m1_normalized_global_opt1_classcollapsed_core.v \
		-- tmp/p3blrtlc_cpp_rtl_oracle.txt

$(P3BLRTLC_CPP_ORACLE_CORPUS_TARGET): $(TEST_OBJDIR)/p3blrtlc_cpp_oracle_corpus.o $(OBJS) | $(TESTDIR)
	$(CXX) $(WARNINGS) $(CXXFLAGS) $^ -o $@

$(P2DOM_GLOBAL_DFS_AUDIT_TEST_TARGET): tests/p2dom_grid2x2_directional_rs2_cs2_m1_normalized_global_noscratch_dfs_audit_test.cpp | $(TESTDIR)
	$(CXX) $(WARNINGS) $(CXXFLAGS) $(OPTFLAGS) $< -o $@

test_p2dom_grid2x2_directional_rs2_cs2_m1_normalized_global_noscratch_dfs_audit: $(P2DOM_GLOBAL_DFS_AUDIT_TEST_TARGET)
	./$(P2DOM_GLOBAL_DFS_AUDIT_TEST_TARGET)

$(DIRECTIONAL_MULTI_CONFIG_TEST_TARGET): $(TEST_OBJDIR)/directional_multi_config_analyzer_test.o $(OBJS) | $(TESTDIR)
	$(CXX) $(WARNINGS) $(CXXFLAGS) $^ -o $@

test_directional_multi_config_analyzer: $(DIRECTIONAL_MULTI_CONFIG_TEST_TARGET)
	./$(DIRECTIONAL_MULTI_CONFIG_TEST_TARGET)

$(P3_SYNB_HYP02_PHASE4F_SLOT_STATIC_ORACLE_TEST_TARGET): $(TEST_OBJDIR)/p3_synb_hyp02_phase4f_slot_static_oracle_test.o $(OBJS) | $(TESTDIR)
	$(CXX) $(WARNINGS) $(CXXFLAGS) $^ -o $@

test_p3_synb_hyp02_phase4f_slot_static_oracle: $(P3_SYNB_HYP02_PHASE4F_SLOT_STATIC_ORACLE_TEST_TARGET)
	./$(P3_SYNB_HYP02_PHASE4F_SLOT_STATIC_ORACLE_TEST_TARGET)

$(P3_SYNB_HYP02_EXACT_81PATH_PROOF_TEST_TARGET): $(TEST_OBJDIR)/p3_synb_hyp02_exact_81path_proof_test.o $(OBJS) | $(TESTDIR)
	$(CXX) $(WARNINGS) $(CXXFLAGS) $^ -o $@

test_p3_synb_hyp02_exact_81path_proof: $(P3_SYNB_HYP02_EXACT_81PATH_PROOF_TEST_TARGET)
	./$(P3_SYNB_HYP02_EXACT_81PATH_PROOF_TEST_TARGET)

test_p3_synb_hyp02_c_static_global:
	scripts/simulation/run_verilator_test.sh recam_dss_hyp02_static_selector \
		rtl/dss_hyp02/recam_dss_hyp02_static_selector.sv \
		tb/dss_hyp02/recam_dss_hyp02_static_selector_test.cpp
	scripts/simulation/run_verilator_test.sh recam_dss_hyp02_static_global_core \
		rtl/dss_hyp02/recam_dss_hyp02_static_global_core.sv \
		tb/dss_hyp02/recam_dss_hyp02_static_global_core_test.cpp \
		rtl/dss_hyp02/recam_dss_hyp02_static_selector.sv \
		rtl/dss_v2/common/dss_v2_params_pkg.sv \
		rtl/dss_v2/common/dss_v2_types_pkg.sv \
		rtl/dss_v2/group/dss_v2_group_candidate_store.sv \
		rtl/dss_v2/group/dss_v2_group_slot_decode.sv
	scripts/simulation/run_verilator_test.sh recam_dss_hyp02_static_global_top \
		rtl/dss_hyp02/recam_dss_hyp02_static_global_top.sv \
		tb/dss_hyp02/recam_dss_hyp02_static_global_top_test.cpp \
		rtl/dss_hyp02/recam_dss_hyp02_static_global_core.sv \
		rtl/dss_hyp02/recam_dss_hyp02_static_selector.sv \
		rtl/dss_v2/common/dss_v2_params_pkg.sv \
		rtl/dss_v2/common/dss_v2_types_pkg.sv \
		rtl/dss_v2/group/dss_v2_group_candidate_store.sv \
		rtl/dss_v2/group/dss_v2_group_slot_decode.sv \
		rtl/recam/recam_shared_config_analyzer.sv

test_n2_policy_decision_latency:
	scripts/simulation/run_verilator_test.sh tb_n2_policy_decision_latency_top \
		tb/n2_policy_decision_latency/tb_n2_policy_decision_latency_top.sv \
		tb/n2_policy_decision_latency/tb_n2_policy_decision_latency.cpp \
		-CFLAGS "-std=c++17" \
		rtl/G2X2_N2_RC_GROUP_reg/dss_v2_params_pkg.sv \
		rtl/G2X2_N2_RC_GROUP_reg/dss_v2_types_pkg.sv \
		rtl/G2X2_N2_RC_EARLY/recam_dss_grid2x2_directional_rs2_cs2_m1_hyp02_early_noscratch_top.sv \
		rtl/G2X2_N2_RC_EARLY/recam_dss_grid2x2_directional_rs2_cs2_m1_hyp02_early_noscratch_core.sv \
		rtl/G2X2_N2_RC_EARLY/dss_early_selected_address_mux.sv \
		rtl/G2X2_N2_RC_EARLY/recam_shared_config_analyzer.sv \
		rtl/G2X2_N2_RC_GROUP_reg/recam_dss_hyp02_static_global_top.sv \
		rtl/G2X2_N2_RC_GROUP_reg/recam_dss_hyp02_static_global_core.sv \
		rtl/G2X2_N2_RC_GROUP_reg/recam_dss_hyp02_static_selector.sv \
		rtl/G2X2_N2_RC_GROUP_reg/dss_group_pivot_address_regs.sv \
		rtl/G2X2_N2_RC_GROUP_reg/dss_v2_group_candidate_store.sv \
		rtl/G2X2_N2_RC_GROUP_reg/dss_v2_group_slot_decode.sv

CA_STATE_RELATIVE_CASES ?= 100
CA_STATE_RELATIVE_SEED ?= 20260910
CA_STATE_RELATIVE_ROOT ?= results/date2026/ca_live_state_relative_post_bist_latency
CA_STATE_RELATIVE_RAW ?= $(CA_STATE_RELATIVE_ROOT)/raw/CA_LIVE_STATE_RELATIVE_BASE.csv
CA_STATE_RELATIVE_SUMMARY ?= $(CA_STATE_RELATIVE_ROOT)/summary
CA_STATE_RELATIVE_RECOMPUTE_TARGET = $(BINDIR)/ca_live_state_relative_recompute

test_ca_live_state_relative:
	scripts/simulation/run_verilator_test.sh tb_n2_ca_live_state_relative_top \
		tb/n2_continuous_analysis/tb_n2_ca_live_state_relative_top.sv \
		tb/n2_continuous_analysis/tb_n2_ca_live_state_relative.cpp \
		-CFLAGS "-std=c++17" \
		rtl/G2X2_N2_RC_GROUP_reg/dss_v2_params_pkg.sv \
		rtl/G2X2_N2_RC_GROUP_reg/dss_v2_types_pkg.sv \
		rtl/G2X2_N2_RC_EARLY/recam_dss_grid2x2_directional_rs2_cs2_m1_hyp02_early_noscratch_core.sv \
		rtl/G2X2_N2_RC_EARLY_CONTINUOUS_ANALYSIS_LIVE_STATE_reg/recam_dss_grid2x2_directional_rs2_cs2_m1_hyp02_early_live_state_core.sv \
		rtl/G2X2_N2_RC_GROUP_reg/dss_v2_group_candidate_store.sv \
		rtl/G2X2_N2_RC_GROUP_reg/dss_v2_group_slot_decode.sv \
		rtl/G2X2_N2_RC_GROUP_reg/recam_dss_hyp02_static_selector.sv \
		rtl/G2X2_N2_RC_GROUP_reg/recam_dss_hyp02_static_global_core.sv \
		rtl/G2X2_N2_RC_GROUP_CONTINUOUS_ANALYSIS_LIVE_STATE_reg/recam_dss_hyp02_static_global_live_state_core.sv \
		tb/n2_continuous_analysis/tb_n2_ca_live_early_lockstep_top.sv \
		tb/n2_continuous_analysis/tb_n2_ca_live_group_lockstep_top.sv \
		-- --cases $(CA_STATE_RELATIVE_CASES) --seed $(CA_STATE_RELATIVE_SEED) --raw $(CA_STATE_RELATIVE_RAW)

$(CA_STATE_RELATIVE_RECOMPUTE_TARGET): tb/n2_continuous_analysis/ca_live_state_relative_recompute.cpp | $(BINDIR)
	$(CXX) $(WARNINGS) $(CXXFLAGS) $< -o $@

recompute_ca_live_state_relative: $(CA_STATE_RELATIVE_RECOMPUTE_TARGET)
	$(CA_STATE_RELATIVE_RECOMPUTE_TARGET) $(CA_STATE_RELATIVE_RAW) $(CA_STATE_RELATIVE_SUMMARY)

$(DYNAMIC_LAYOUT_TEST_TARGET): $(TEST_OBJDIR)/dynamic_spare_sharing_layout_test.o $(OBJS) | $(TESTDIR)
	$(CXX) $(WARNINGS) $(CXXFLAGS) $^ -o $@

test_dynamic_spare_sharing_layout: $(DYNAMIC_LAYOUT_TEST_TARGET)
	./$(DYNAMIC_LAYOUT_TEST_TARGET)

test_layout_2x2_regression: test_dynamic_spare_sharing_policy

$(BIRA_LATENCY_TEST_TARGET): $(TEST_OBJDIR)/bira_latency_test.o $(OBJS) | $(TESTDIR)
	$(CXX) $(WARNINGS) $(CXXFLAGS) $^ -o $@

test_bira_latency: $(BIRA_LATENCY_TEST_TARGET)
	./$(BIRA_LATENCY_TEST_TARGET)

$(DSS_POST_BIST_LATENCY_TEST_TARGET): $(TEST_OBJDIR)/dss_post_bist_latency_test.o $(OBJS) | $(TESTDIR)
	$(CXX) $(WARNINGS) $(CXXFLAGS) $^ -o $@

test_dss_post_bist_latency: $(DSS_POST_BIST_LATENCY_TEST_TARGET)
	./$(DSS_POST_BIST_LATENCY_TEST_TARGET)

$(DSS_POST_BIST_LATENCY_SWEEP_TEST_TARGET): $(TEST_OBJDIR)/dss_post_bist_latency_sweep_test.o $(OBJS) | $(TESTDIR)
	$(CXX) $(WARNINGS) $(CXXFLAGS) $^ -o $@

test_dss_post_bist_latency_sweep: $(DSS_POST_BIST_LATENCY_SWEEP_TEST_TARGET)
	./$(DSS_POST_BIST_LATENCY_SWEEP_TEST_TARGET)

$(PHASE4J_POLICY_TRADEOFF_TEST_TARGET): $(TEST_OBJDIR)/phase4j_policy_tradeoff_test.o $(OBJS) | $(TESTDIR)
	$(CXX) $(WARNINGS) $(CXXFLAGS) $^ -o $@

test_phase4j_policy_tradeoff: $(PHASE4J_POLICY_TRADEOFF_TEST_TARGET)
	./$(PHASE4J_POLICY_TRADEOFF_TEST_TARGET)

$(PHASE4K_GROUP_DOMINANCE_ANALYSIS_TEST_TARGET): $(TEST_OBJDIR)/phase4k_group_dominance_analysis_test.o | $(TESTDIR)
	$(CXX) $(WARNINGS) $(CXXFLAGS) $< -o $@

test_phase4k_group_dominance_analysis: $(PHASE4K_GROUP_DOMINANCE_ANALYSIS_TEST_TARGET)
	./$(PHASE4K_GROUP_DOMINANCE_ANALYSIS_TEST_TARGET)

$(FAULT_ADDRESS_BIST_TEST_TARGET): $(TEST_OBJDIR)/fault_address_bist_test.o $(OBJS) | $(TESTDIR)
	$(CXX) $(WARNINGS) $(CXXFLAGS) $^ -o $@

test_fault_address_bist: $(FAULT_ADDRESS_BIST_TEST_TARGET)
	./$(FAULT_ADDRESS_BIST_TEST_TARGET)

$(BIST_OVERLAP_TIMING_MODEL_TEST_TARGET): $(TEST_OBJDIR)/bist_overlap_timing_model_test.o $(OBJS) | $(TESTDIR)
	$(CXX) $(WARNINGS) $(CXXFLAGS) $^ -o $@

test_bist_overlap_timing_model: $(BIST_OVERLAP_TIMING_MODEL_TEST_TARGET)
	./$(BIST_OVERLAP_TIMING_MODEL_TEST_TARGET)

$(DSS_TIMELINE_CORRELATION_TEST_TARGET): $(TEST_OBJDIR)/dss_timeline_correlation_test.o $(OBJS) | $(TESTDIR)
	$(CXX) $(WARNINGS) $(CXXFLAGS) $^ -o $@

test_dss_timeline_correlation: $(DSS_TIMELINE_CORRELATION_TEST_TARGET)
	./$(DSS_TIMELINE_CORRELATION_TEST_TARGET)

$(DSS_FORMAL_LATENCY_PREFLIGHT_TEST_TARGET): $(TEST_OBJDIR)/dss_formal_latency_preflight_test.o $(OBJS) | $(TESTDIR)
	$(CXX) $(WARNINGS) $(CXXFLAGS) $^ -o $@

test_dss_formal_latency_preflight: $(DSS_FORMAL_LATENCY_PREFLIGHT_TEST_TARGET)
	./$(DSS_FORMAL_LATENCY_PREFLIGHT_TEST_TARGET) \
		$(TESTDIR)/s1d_date_2x2_preflight_only.csv

$(E0L_CANDIDATE_CORPUS_TARGET): $(TEST_OBJDIR)/e0l_generate_candidate_corpus.o $(OBJS) | $(TESTDIR)
	$(CXX) $(WARNINGS) $(CXXFLAGS) $^ -o $@

e0l_generate_candidate_corpus: $(E0L_CANDIDATE_CORPUS_TARGET)
	./$(E0L_CANDIDATE_CORPUS_TARGET) results/date_2x2_latency/E0L_DATE_2X2_LATENCY_V1/candidate_corpus.csv

$(RECAM_COMMON_MODELS_TEST_TARGET): $(TEST_OBJDIR)/recam_common_models_test.o $(OBJS) | $(TESTDIR)
	$(CXX) $(WARNINGS) $(CXXFLAGS) $^ -o $@

test_recam_common_models: $(RECAM_COMMON_MODELS_TEST_TARGET)
	./$(RECAM_COMMON_MODELS_TEST_TARGET)

$(SRAM_RECAM_MODEL_TEST_TARGET): $(TEST_OBJDIR)/sram_recam_model_test.o $(OBJS) | $(TESTDIR)
	$(CXX) $(WARNINGS) $(CXXFLAGS) $^ -o $@

test_sram_recam_model: $(SRAM_RECAM_MODEL_TEST_TARGET)
	./$(SRAM_RECAM_MODEL_TEST_TARGET)

$(SRAM_FAULT_FIFO_TEST_TARGET): $(TEST_OBJDIR)/sram_fault_collection_fifo_test.o $(OBJS) | $(TESTDIR)
	$(CXX) $(WARNINGS) $(CXXFLAGS) $^ -o $@

test_sram_fault_collection_fifo: $(SRAM_FAULT_FIFO_TEST_TARGET)
	./$(SRAM_FAULT_FIFO_TEST_TARGET) \
		tests/golden/sram_fault_collection_fifo_expected.csv \
		$(TESTDIR)/sram_fault_collection_fifo_actual.csv

$(SRAM_RECAM_DYNAMIC_TEST_TARGET): $(TEST_OBJDIR)/sram_recam_dynamic_equivalence_test.o $(OBJS) | $(TESTDIR)
	$(CXX) $(WARNINGS) $(CXXFLAGS) $^ -o $@

test_sram_recam_dynamic_equivalence: $(SRAM_RECAM_DYNAMIC_TEST_TARGET)
	./$(SRAM_RECAM_DYNAMIC_TEST_TARGET)

$(HIERARCHICAL_RECAM_TEST_TARGET): $(TEST_OBJDIR)/hierarchical_recam_simulator_test.o $(OBJS) | $(TESTDIR)
	$(CXX) $(WARNINGS) $(CXXFLAGS) $^ -o $@

test_hierarchical_recam: $(HIERARCHICAL_RECAM_TEST_TARGET)
	./$(HIERARCHICAL_RECAM_TEST_TARGET)

$(CANONICAL_EXPERIMENT_TEST_TARGET): $(TEST_OBJDIR)/canonical_experiment_test.o $(OBJS) | $(TESTDIR)
	$(CXX) $(WARNINGS) $(CXXFLAGS) $^ -o $@

test_canonical_experiment: $(CANONICAL_EXPERIMENT_TEST_TARGET)
	./$(CANONICAL_EXPERIMENT_TEST_TARGET) \
		tests/golden/canonical_b0_expected.csv \
		$(TESTDIR)/canonical_b0_actual.csv \
		$(TESTDIR)/canonical_four_actual

test_canonical_sweep: $(HIERARCHICAL_RECAM_TARGET)
	python3 tests/canonical_sweep_test.py \
		./$(HIERARCHICAL_RECAM_TARGET) \
		./scripts/device/canonical_four/sweep.py

test_hierarchical_fault_models: $(HIERARCHICAL_RECAM_TARGET)
	python3 tests/hierarchical_fault_model_test.py \
		./$(HIERARCHICAL_RECAM_TARGET)

test_dynamic_repair_rate_sweep: $(DYNAMIC_SHARING_TARGET)
	python3 tests/dynamic_repair_rate_sweep_test.py ./$(DYNAMIC_SHARING_TARGET)

test_r3_group_plotting:
	python3 tests/r3_group_plotting_test.py

test_dynamic_remap_output: $(DYNAMIC_SHARING_TARGET) $(REMAP_VALIDATOR_TARGET)
	python3 tests/dynamic_remap_output_test.py \
		./$(DYNAMIC_SHARING_TARGET) ./$(REMAP_VALIDATOR_TARGET)

test: test_recam_overflow test_recam_paper_faithful test_remap_validator test_dynamic_spare_sharing_foundation test_dynamic_spare_sharing_policy test_solution_take_policy test_dynamic_spare_sharing_layout test_directional_multi_config_analyzer test_bira_latency test_dss_post_bist_latency test_dss_post_bist_latency_sweep test_fault_address_bist test_recam_common_models test_sram_recam_model test_sram_fault_collection_fifo test_sram_recam_dynamic_equivalence test_hierarchical_recam test_hierarchical_fault_models test_canonical_experiment test_canonical_sweep test_dynamic_repair_rate_sweep test_dynamic_remap_output

validate_remap: $(REMAP_VALIDATOR_TARGET)
	./$(REMAP_VALIDATOR_TARGET) \
		$(if $(faults),$(faults),./fault_generator/faults.faults) \
		$(if $(remap),$(remap),./reports/legacy/sharedline_sram/RemapTable.txt) \
		$(if $(pattern),$(pattern),)

#===============================================
#
# 					Execute
#
#===============================================

gen_fault: $(FAULT_GENERATOR_TARGET)
	./$(FAULT_GENERATOR_TARGET) \
		--fixed_faults $(f) --stack_height $(s) --fault_mode normal \
		--output fault_generator/faults.faults

organize_fault: $(FAULT_ORGANIZER_TARGET)
	./$(FAULT_ORGANIZER_TARGET) \
		fault_generator/faults_simplified.faults \
		fault_generator/faults_organized.faults $(if $(g),$(g),)

basic_pe_r: $(BASIC_PE_TARGET)
	@mkdir -p $(REPORTDIR)/basicPEarray
	./$(BASIC_PE_TARGET) $(s) $(s) > $(REPORTDIR)/basicPEarray/basicPEarray.log

rdr_r: $(RDR_TARGET)
	@mkdir -p $(REPORTDIR)/RedundantRate
	./$(RDR_TARGET) $(s) $(s) $(if $(rptName),--rptName $(rptName)) \
		> $(REPORTDIR)/RedundantRate/RedundantRate.log

sl_r: $(SL_TARGET)
	@mkdir -p $(REPORTDIR)/legacy/sharedline
	./$(SL_TARGET) $(s) $(s) > $(REPORTDIR)/legacy/sharedline/SharedLine.log

sl_sram_r: $(SL_SRAM_TARGET)
	@mkdir -p $(REPORTDIR)/legacy/sharedline_sram
	./$(SL_SRAM_TARGET) $(s) $(s) \
		$(if $(paperCamReuse),--paper-cam-reuse,$(if $(buffer),--buffer $(buffer),)) \
		> $(REPORTDIR)/legacy/sharedline_sram/SharedLine_SRAM.log

dynamic_sharing_r: $(DYNAMIC_SHARING_TARGET)
	./$(DYNAMIC_SHARING_TARGET) 2 2 \
		--topology directional --shared-lines 1 --local-first \
		--fault-count 20 --runs 10000 --seed 20260820 \
		--hybrid-cam-entry-width-bits 64 \
		--output-dir reports/group/dynamic_spare_sharing

dynamic_sram_recam_r: $(DYNAMIC_SRAM_RECAM_TARGET)
	./$(DYNAMIC_SRAM_RECAM_TARGET) 2 2 \
		--topology directional --shared-lines 1 --local-first \
		--fault-count 20 --runs 100 --seed 20260820 \
		--policies serial,chunk2,chunk4,wide \
		--output-dir reports/group/sram_recam

hierarchical_recam_r: $(HIERARCHICAL_RECAM_TARGET)
	./$(HIERARCHICAL_RECAM_TARGET) 2 2 \
		--groups 32 --fault-count 12 --topology edge \
		--shared-rows 1 --shared-columns 0 --local-first \
		--max-borrows 1 \
		--bira-engines 1 \
		--data-word-bits 16 \
		--cam-granularity word \
		--output-dir reports/device/hierarchical_recam


#================================================
# Script targets
# ===============================================
analyze_spareline: $(SL_TARGET) $(FAULT_GENERATOR_TARGET)
	@./scripts/legacy/sharedline/sweep.sh

analyze_spareline_sram:
	@./scripts/legacy/sharedline_sram/sweep.sh \
		$(if $(buffer),--buffer $(buffer),) \
		$(if $(paperCamReuse),--paper-cam-reuse,) \
		$(ARGS)

analyze_redundantrate: $(RDR_TARGET) $(FAULT_GENERATOR_TARGET)
	@./scripts/legacy/redundant_rate/sweep.sh


sim_DynamicSpareSharing: $(DYNAMIC_SHARING_TARGET)
	@./scripts/group/dynamic_spare_sharing/sweep.sh $(ARGS)

generate_DynamicSpareSharing_table_gallery:
	@./scripts/group/dynamic_spare_sharing/generate_table_gallery.sh

sim_DynamicSpareSharing_SRAM_RECAM: $(DYNAMIC_SRAM_RECAM_TARGET)
	@./scripts/group/sram_recam/sweep.sh $(ARGS)

00_thesis:
	@./00_thesis/00_my_thesis/build_thesis.sh

.PHONY: test_sixcase_rc_r_forensic_replay
SIXCASE_RC_R_FORENSIC_REPLAY_TARGET = $(TESTDIR)/sixcase_rc_r_forensic_replay

$(SIXCASE_RC_R_FORENSIC_REPLAY_TARGET): tests/sixcase_rc_r_forensic_replay.cpp $(OBJS) | $(TESTDIR)
	$(CXX) $(WARNINGS) $(CXXFLAGS) $(OPTFLAGS) $^ -o $@

test_sixcase_rc_r_forensic_replay: $(SIXCASE_RC_R_FORENSIC_REPLAY_TARGET)
	./$(SIXCASE_RC_R_FORENSIC_REPLAY_TARGET)
