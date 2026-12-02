// Verilated -*- C++ -*-
// DESCRIPTION: Verilator output: Symbol table implementation internals

#include "Vrecam_dss_hyp02_static_global_top__Syms.h"
#include "Vrecam_dss_hyp02_static_global_top.h"



// FUNCTIONS
Vrecam_dss_hyp02_static_global_top__Syms::Vrecam_dss_hyp02_static_global_top__Syms(Vrecam_dss_hyp02_static_global_top* topp, const char* namep)
    // Setup locals
    : __Vm_namep(namep)
    , __Vm_didInit(false)
    // Setup submodule names
{
    // Pointer to top level
    TOPp = topp;
    // Setup each module's pointers to their submodules
    // Setup each module's pointer back to symbol table (for public functions)
    TOPp->__Vconfigure(this, true);
}
