// Verilated -*- C++ -*-
// DESCRIPTION: Verilator output: Symbol table internal header
//
// Internal details; most calling programs do not need this header,
// unless using verilator public meta comments.

#ifndef _VRECAM_DSS_HYP02_STATIC_GLOBAL_TOP__SYMS_H_
#define _VRECAM_DSS_HYP02_STATIC_GLOBAL_TOP__SYMS_H_  // guard

#include "verilated.h"

// INCLUDE MODULE CLASSES
#include "Vrecam_dss_hyp02_static_global_top.h"

// SYMS CLASS
class Vrecam_dss_hyp02_static_global_top__Syms : public VerilatedSyms {
  public:
    
    // LOCAL STATE
    const char* __Vm_namep;
    bool __Vm_didInit;
    
    // SUBCELL STATE
    Vrecam_dss_hyp02_static_global_top* TOPp;
    
    // CREATORS
    Vrecam_dss_hyp02_static_global_top__Syms(Vrecam_dss_hyp02_static_global_top* topp, const char* namep);
    ~Vrecam_dss_hyp02_static_global_top__Syms() {}
    
    // METHODS
    inline const char* name() { return __Vm_namep; }
    
} VL_ATTR_ALIGNED(VL_CACHE_LINE_BYTES);

#endif  // guard
