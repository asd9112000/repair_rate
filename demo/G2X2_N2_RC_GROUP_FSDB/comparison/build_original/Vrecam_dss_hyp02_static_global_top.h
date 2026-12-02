// Verilated -*- C++ -*-
// DESCRIPTION: Verilator output: Primary design header
//
// This header should be included by all source files instantiating the design.
// The class here is then constructed to instantiate the design.
// See the Verilator manual for examples.

#ifndef _VRECAM_DSS_HYP02_STATIC_GLOBAL_TOP_H_
#define _VRECAM_DSS_HYP02_STATIC_GLOBAL_TOP_H_  // guard

#include "verilated.h"

//==========

class Vrecam_dss_hyp02_static_global_top__Syms;

//----------

VL_MODULE(Vrecam_dss_hyp02_static_global_top) {
  public:
    
    // PORTS
    // The application code writes and reads these signals to
    // propagate new values into/out from the Verilated model.
    VL_IN8(clk_i,0,0);
    VL_IN8(rst_ni,0,0);
    VL_IN8(start_i,0,0);
    VL_IN8(pivot_valid_i,4,0);
    VL_IN8(row_gt1_i,4,0);
    VL_IN8(row_gt2_i,4,0);
    VL_IN8(row_gt3_i,4,0);
    VL_IN8(col_gt1_i,4,0);
    VL_IN8(col_gt2_i,4,0);
    VL_IN8(col_gt3_i,4,0);
    VL_IN8(hybrid_valid_i,6,0);
    VL_IN8(hybrid_descriptor_i,6,0);
    VL_IN8(conventional_overflow_i,0,0);
    VL_OUT8(busy_o,0,0);
    VL_OUT8(done_o,0,0);
    VL_OUT8(group_repairable_o,0,0);
    VL_OUT8(sa_commit_valid_o,3,0);
    VL_OUT8(selected_donor_flat_o,7,0);
    VL_OUT8(borrow_flat_o,3,0);
    VL_OUT8(release_flat_o,3,0);
    VL_OUT8(failure_position_o,1,0);
    VL_OUT16(ledger_released_borrower_o,11,0);
    VL_OUT16(selected_config_flat_o,11,0);
    VL_OUT16(selected_pattern_flat_o,15,0);
    VL_INW(pivot_cols_flat_i,64,0,3);
    VL_IN(hybrid_pointer_flat_i,20,0);
    VL_INW(hybrid_differing_flat_i,90,0,3);
    VL_OUTW(final_repair_address_flat_o,259,0,9);
    VL_OUT(final_repair_is_row_flat_o,19,0);
    VL_OUT(final_repair_line_valid_flat_o,19,0);
    VL_IN64(pivot_rows_flat_i,44,0);
    
    // LOCAL SIGNALS
    // Internals; generally not touched by application code
    CData/*2:0*/ recam_dss_hyp02_static_global_top__DOT__current_config;
    CData/*3:0*/ recam_dss_hyp02_static_global_top__DOT__pattern_id;
    CData/*0:0*/ recam_dss_hyp02_static_global_top__DOT__solution_valid;
    CData/*0:0*/ recam_dss_hyp02_static_global_top__DOT__repairable;
    CData/*1:0*/ recam_dss_hyp02_static_global_top__DOT__core__DOT__state_q;
    CData/*1:0*/ recam_dss_hyp02_static_global_top__DOT__core__DOT__collect_sa_q;
    CData/*1:0*/ recam_dss_hyp02_static_global_top__DOT__core__DOT__collect_slot_q;
    CData/*0:0*/ recam_dss_hyp02_static_global_top__DOT__core__DOT__selector_valid;
    CData/*1:0*/ recam_dss_hyp02_static_global_top__DOT__core__DOT__selected_a_slot;
    CData/*1:0*/ recam_dss_hyp02_static_global_top__DOT__core__DOT__selected_b_slot;
    CData/*1:0*/ recam_dss_hyp02_static_global_top__DOT__core__DOT__selected_c_slot;
    CData/*1:0*/ recam_dss_hyp02_static_global_top__DOT__core__DOT__selected_d_slot;
    CData/*2:0*/ recam_dss_hyp02_static_global_top__DOT__core__DOT__selected_a_config;
    CData/*2:0*/ recam_dss_hyp02_static_global_top__DOT__core__DOT__selected_b_config;
    CData/*2:0*/ recam_dss_hyp02_static_global_top__DOT__core__DOT__selected_c_config;
    CData/*2:0*/ recam_dss_hyp02_static_global_top__DOT__core__DOT__selected_d_config;
    CData/*3:0*/ recam_dss_hyp02_static_global_top__DOT__core__DOT__selected_release_comb;
    CData/*5:0*/ recam_dss_hyp02_static_global_top__DOT__core__DOT__unused_collect_config_descriptor;
    CData/*6:0*/ recam_dss_hyp02_static_global_top__DOT__core__DOT__candidate_store__DOT__write_offset;
    CData/*3:0*/ recam_dss_hyp02_static_global_top__DOT__core__DOT__static_selector__DOT__a_valid;
    CData/*3:0*/ recam_dss_hyp02_static_global_top__DOT__core__DOT__static_selector__DOT__b_valid;
    CData/*3:0*/ recam_dss_hyp02_static_global_top__DOT__core__DOT__static_selector__DOT__c_valid;
    CData/*3:0*/ recam_dss_hyp02_static_global_top__DOT__core__DOT__static_selector__DOT__d_valid;
    CData/*0:0*/ recam_dss_hyp02_static_global_top__DOT__analyzer__DOT__dictionary_overflow_o;
    CData/*2:0*/ recam_dss_hyp02_static_global_top__DOT__analyzer__DOT__canonical_rows;
    CData/*2:0*/ recam_dss_hyp02_static_global_top__DOT__analyzer__DOT__canonical_cols;
    CData/*2:0*/ recam_dss_hyp02_static_global_top__DOT__analyzer__DOT__matrix_size;
    CData/*2:0*/ recam_dss_hyp02_static_global_top__DOT__analyzer__DOT__pivot_count;
    CData/*2:0*/ recam_dss_hyp02_static_global_top__DOT__analyzer__DOT__row_count;
    CData/*2:0*/ recam_dss_hyp02_static_global_top__DOT__analyzer__DOT__col_count;
    CData/*2:0*/ recam_dss_hyp02_static_global_top__DOT__analyzer__DOT__pointer;
    CData/*2:0*/ recam_dss_hyp02_static_global_top__DOT__analyzer__DOT__differing_index;
    CData/*0:0*/ recam_dss_hyp02_static_global_top__DOT__analyzer__DOT__transpose;
    CData/*0:0*/ recam_dss_hyp02_static_global_top__DOT__analyzer__DOT__config_valid;
    CData/*0:0*/ recam_dss_hyp02_static_global_top__DOT__analyzer__DOT__differing_match;
    CData/*0:0*/ recam_dss_hyp02_static_global_top__DOT__analyzer__DOT__differing_is_row;
    CData/*0:0*/ recam_dss_hyp02_static_global_top__DOT__analyzer__DOT__candidate_is_valid;
    CData/*4:0*/ recam_dss_hyp02_static_global_top__DOT__analyzer__DOT__pattern;
    CData/*2:0*/ recam_dss_hyp02_static_global_top__DOT__pivot_address_regs__DOT__selected_config;
    CData/*3:0*/ recam_dss_hyp02_static_global_top__DOT__pivot_address_regs__DOT__selected_pattern_id;
    CData/*4:0*/ recam_dss_hyp02_static_global_top__DOT__pivot_address_regs__DOT__selected_mask;
    CData/*0:0*/ recam_dss_hyp02_static_global_top__DOT__pivot_address_regs__DOT__selected_row;
    CData/*2:0*/ recam_dss_hyp02_static_global_top__DOT__pivot_address_regs__DOT__active_slots;
    SData/*11:0*/ recam_dss_hyp02_static_global_top__DOT__core__DOT__legacy_ledger_comb;
    SData/*9:0*/ recam_dss_hyp02_static_global_top__DOT__analyzer__DOT__candidate_valid_o;
    SData/*12:0*/ recam_dss_hyp02_static_global_top__DOT__analyzer__DOT__differing_address;
    WData/*79:0*/ recam_dss_hyp02_static_global_top__DOT__core__DOT__candidate_store__DOT__store_q[3];
    WData/*80:0*/ recam_dss_hyp02_static_global_top__DOT__core__DOT__static_selector__DOT__path_valid[3];
    CData/*3:0*/ recam_dss_hyp02_static_global_top__DOT__core__DOT__static_selector__DOT__a_pattern[4];
    CData/*3:0*/ recam_dss_hyp02_static_global_top__DOT__core__DOT__static_selector__DOT__b_pattern[4];
    CData/*3:0*/ recam_dss_hyp02_static_global_top__DOT__core__DOT__static_selector__DOT__c_pattern[4];
    CData/*3:0*/ recam_dss_hyp02_static_global_top__DOT__core__DOT__static_selector__DOT__d_pattern[4];
    CData/*0:0*/ recam_dss_hyp02_static_global_top__DOT__analyzer__DOT__matrix[5][5];
    SData/*12:0*/ recam_dss_hyp02_static_global_top__DOT__analyzer__DOT__row_dictionary[5];
    SData/*12:0*/ recam_dss_hyp02_static_global_top__DOT__analyzer__DOT__col_dictionary[5];
    SData/*8:0*/ recam_dss_hyp02_static_global_top__DOT__pivot_address_regs__DOT__pivot_row_q[4][5];
    SData/*12:0*/ recam_dss_hyp02_static_global_top__DOT__pivot_address_regs__DOT__pivot_col_q[4][5];
    
    // LOCAL VARIABLES
    // Internals; generally not touched by application code
    CData/*0:0*/ recam_dss_hyp02_static_global_top__DOT____Vcellinp__pivot_address_regs__capture_enable_i;
    CData/*4:0*/ recam_dss_hyp02_static_global_top__DOT__core__DOT__candidate_store__DOT____Vlvbound1;
    CData/*0:0*/ recam_dss_hyp02_static_global_top__DOT__analyzer__DOT____Vlvbound8;
    CData/*0:0*/ recam_dss_hyp02_static_global_top__DOT__analyzer__DOT____Vlvbound10;
    CData/*0:0*/ recam_dss_hyp02_static_global_top__DOT__analyzer__DOT____Vlvbound11;
    CData/*0:0*/ recam_dss_hyp02_static_global_top__DOT__analyzer__DOT____Vlvbound13;
    CData/*0:0*/ recam_dss_hyp02_static_global_top__DOT__analyzer__DOT____Vlvbound14;
    CData/*0:0*/ recam_dss_hyp02_static_global_top__DOT__analyzer__DOT____Vlvbound15;
    CData/*0:0*/ recam_dss_hyp02_static_global_top__DOT__pivot_address_regs__DOT____Vlvbound11;
    CData/*6:0*/ __Vfunc_recam_dss_hyp02_static_global_top__DOT__core__DOT__candidate_store__DOT__candidate_offset__0__Vfuncout;
    CData/*1:0*/ __Vfunc_recam_dss_hyp02_static_global_top__DOT__core__DOT__candidate_store__DOT__candidate_offset__0__sa;
    CData/*1:0*/ __Vfunc_recam_dss_hyp02_static_global_top__DOT__core__DOT__candidate_store__DOT__candidate_offset__0__slot;
    CData/*6:0*/ __Vfunc_recam_dss_hyp02_static_global_top__DOT__core__DOT__candidate_store__DOT__candidate_offset__0__sa_extended;
    CData/*6:0*/ __Vfunc_recam_dss_hyp02_static_global_top__DOT__core__DOT__candidate_store__DOT__candidate_offset__0__slot_extended;
    CData/*4:0*/ __Vfunc_recam_dss_hyp02_static_global_top__DOT__analyzer__DOT__candidate_pattern__2__Vfuncout;
    CData/*2:0*/ __Vfunc_recam_dss_hyp02_static_global_top__DOT__analyzer__DOT__candidate_pattern__2__rows;
    CData/*2:0*/ __Vfunc_recam_dss_hyp02_static_global_top__DOT__analyzer__DOT__candidate_pattern__2__cols;
    CData/*2:0*/ __Vfunc_recam_dss_hyp02_static_global_top__DOT__analyzer__DOT__candidate_count__3__rows;
    CData/*2:0*/ __Vfunc_recam_dss_hyp02_static_global_top__DOT__analyzer__DOT__candidate_count__3__cols;
    CData/*4:0*/ __Vfunc_recam_dss_hyp02_static_global_top__DOT__pivot_address_regs__DOT__candidate_mask__4__Vfuncout;
    CData/*2:0*/ __Vfunc_recam_dss_hyp02_static_global_top__DOT__pivot_address_regs__DOT__candidate_mask__4__config_id;
    CData/*3:0*/ __Vfunc_recam_dss_hyp02_static_global_top__DOT__pivot_address_regs__DOT__candidate_mask__4__pattern_id;
    CData/*2:0*/ __Vfunc_recam_dss_hyp02_static_global_top__DOT__pivot_address_regs__DOT__config_slots__5__Vfuncout;
    CData/*2:0*/ __Vfunc_recam_dss_hyp02_static_global_top__DOT__pivot_address_regs__DOT__config_slots__5__config_id;
    CData/*7:0*/ __Vtableidx1;
    CData/*0:0*/ __Vclklast__TOP__clk_i;
    SData/*12:0*/ recam_dss_hyp02_static_global_top__DOT__analyzer__DOT____Vlvbound3;
    SData/*12:0*/ recam_dss_hyp02_static_global_top__DOT__analyzer__DOT____Vlvbound4;
    SData/*12:0*/ recam_dss_hyp02_static_global_top__DOT__analyzer__DOT____Vlvbound5;
    SData/*12:0*/ recam_dss_hyp02_static_global_top__DOT__analyzer__DOT____Vlvbound6;
    SData/*12:0*/ recam_dss_hyp02_static_global_top__DOT__analyzer__DOT____Vlvbound9;
    SData/*12:0*/ recam_dss_hyp02_static_global_top__DOT__analyzer__DOT____Vlvbound12;
    SData/*8:0*/ recam_dss_hyp02_static_global_top__DOT__pivot_address_regs__DOT____Vlvbound1;
    SData/*12:0*/ recam_dss_hyp02_static_global_top__DOT__pivot_address_regs__DOT____Vlvbound2;
    SData/*8:0*/ recam_dss_hyp02_static_global_top__DOT__pivot_address_regs__DOT____Vlvbound3;
    SData/*12:0*/ recam_dss_hyp02_static_global_top__DOT__pivot_address_regs__DOT____Vlvbound4;
    SData/*8:0*/ recam_dss_hyp02_static_global_top__DOT__pivot_address_regs__DOT____Vlvbound5;
    SData/*12:0*/ recam_dss_hyp02_static_global_top__DOT__pivot_address_regs__DOT____Vlvbound6;
    SData/*8:0*/ recam_dss_hyp02_static_global_top__DOT__pivot_address_regs__DOT____Vlvbound7;
    SData/*12:0*/ recam_dss_hyp02_static_global_top__DOT__pivot_address_regs__DOT____Vlvbound8;
    SData/*12:0*/ recam_dss_hyp02_static_global_top__DOT__pivot_address_regs__DOT____Vlvbound13;
    IData/*31:0*/ __Vfunc_recam_dss_hyp02_static_global_top__DOT__analyzer__DOT__candidate_count__3__Vfuncout;
    static CData/*2:0*/ __Vtable1_recam_dss_hyp02_static_global_top__DOT__core__DOT__selected_a_config[256];
    static CData/*2:0*/ __Vtable1_recam_dss_hyp02_static_global_top__DOT__core__DOT__selected_b_config[256];
    static CData/*2:0*/ __Vtable1_recam_dss_hyp02_static_global_top__DOT__core__DOT__selected_c_config[256];
    static CData/*2:0*/ __Vtable1_recam_dss_hyp02_static_global_top__DOT__core__DOT__selected_d_config[256];
    
    // INTERNAL VARIABLES
    // Internals; generally not touched by application code
    Vrecam_dss_hyp02_static_global_top__Syms* __VlSymsp;  // Symbol table
    
    // CONSTRUCTORS
  private:
    VL_UNCOPYABLE(Vrecam_dss_hyp02_static_global_top);  ///< Copying not allowed
  public:
    /// Construct the model; called by application code
    /// The special name  may be used to make a wrapper with a
    /// single model invisible with respect to DPI scope names.
    Vrecam_dss_hyp02_static_global_top(const char* name = "TOP");
    /// Destroy the model; called (often implicitly) by application code
    ~Vrecam_dss_hyp02_static_global_top();
    
    // API METHODS
    /// Evaluate the model.  Application must call when inputs change.
    void eval();
    /// Simulation complete, run final blocks.  Application must call on completion.
    void final();
    
    // INTERNAL METHODS
  private:
    static void _eval_initial_loop(Vrecam_dss_hyp02_static_global_top__Syms* __restrict vlSymsp);
  public:
    void __Vconfigure(Vrecam_dss_hyp02_static_global_top__Syms* symsp, bool first);
  private:
    static QData _change_request(Vrecam_dss_hyp02_static_global_top__Syms* __restrict vlSymsp);
  public:
    static void _combo__TOP__3(Vrecam_dss_hyp02_static_global_top__Syms* __restrict vlSymsp);
  private:
    void _ctor_var_reset() VL_ATTR_COLD;
  public:
    static void _eval(Vrecam_dss_hyp02_static_global_top__Syms* __restrict vlSymsp);
  private:
#ifdef VL_DEBUG
    void _eval_debug_assertions();
#endif  // VL_DEBUG
  public:
    static void _eval_initial(Vrecam_dss_hyp02_static_global_top__Syms* __restrict vlSymsp) VL_ATTR_COLD;
    static void _eval_settle(Vrecam_dss_hyp02_static_global_top__Syms* __restrict vlSymsp) VL_ATTR_COLD;
    static void _sequent__TOP__1(Vrecam_dss_hyp02_static_global_top__Syms* __restrict vlSymsp);
    static void _settle__TOP__2(Vrecam_dss_hyp02_static_global_top__Syms* __restrict vlSymsp) VL_ATTR_COLD;
} VL_ATTR_ALIGNED(VL_CACHE_LINE_BYTES);

//----------


#endif  // guard
