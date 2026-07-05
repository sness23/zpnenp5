// Lean compiler output
// Module: PTime.List
// Imports: public import Init public import PTime.Encode public import PTime.Fix
#include <lean/lean.h>
#if defined(__clang__)
#pragma clang diagnostic ignored "-Wunused-parameter"
#pragma clang diagnostic ignored "-Wunused-label"
#elif defined(__GNUC__) && !defined(__CLANG__)
#pragma GCC diagnostic ignored "-Wunused-parameter"
#pragma GCC diagnostic ignored "-Wunused-label"
#pragma GCC diagnostic ignored "-Wunused-but-set-variable"
#endif
#ifdef __cplusplus
extern "C" {
#endif
LEAN_EXPORT lean_object* lp_SubsetSum___private_PTime_List_0__PTime_revAppendT_match__1_splitter(lean_object*, lean_object*, lean_object*, lean_object*, lean_object*);
static lean_object* lp_SubsetSum_PTime_revAppendStep___closed__0;
uint8_t lp_mathlib_instDecidableEqTree_decEq___redArg(lean_object*, lean_object*, lean_object*);
LEAN_EXPORT lean_object* lp_SubsetSum_PTime_revAppendT(lean_object*);
LEAN_EXPORT lean_object* lp_SubsetSum___private_PTime_List_0__PTime_revAppendT_match__1_splitter___redArg(lean_object*, lean_object*, lean_object*, lean_object*);
lean_object* l_instDecidableEqPUnit___boxed(lean_object*, lean_object*);
LEAN_EXPORT lean_object* lp_SubsetSum_PTime_revAppendStep(lean_object*);
LEAN_EXPORT lean_object* lp_SubsetSum_PTime_revAppendT(lean_object* x_1) {
_start:
{
if (lean_obj_tag(x_1) == 0)
{
return x_1;
}
else
{
lean_object* x_2; 
x_2 = lean_ctor_get(x_1, 1);
lean_inc(x_2);
if (lean_obj_tag(x_2) == 0)
{
lean_object* x_3; 
x_3 = lean_ctor_get(x_1, 2);
lean_inc(x_3);
lean_dec_ref(x_1);
return x_3;
}
else
{
uint8_t x_4; 
x_4 = !lean_is_exclusive(x_1);
if (x_4 == 0)
{
lean_object* x_5; lean_object* x_6; lean_object* x_7; uint8_t x_8; 
x_5 = lean_ctor_get(x_1, 2);
x_6 = lean_ctor_get(x_1, 1);
lean_dec(x_6);
x_7 = lean_ctor_get(x_1, 0);
lean_dec(x_7);
x_8 = !lean_is_exclusive(x_2);
if (x_8 == 0)
{
lean_object* x_9; lean_object* x_10; lean_object* x_11; 
x_9 = lean_ctor_get(x_2, 2);
x_10 = lean_ctor_get(x_2, 0);
lean_dec(x_10);
x_11 = lean_box(0);
lean_ctor_set(x_2, 2, x_5);
lean_ctor_set(x_2, 0, x_11);
lean_ctor_set(x_1, 2, x_2);
lean_ctor_set(x_1, 1, x_9);
lean_ctor_set(x_1, 0, x_11);
goto _start;
}
else
{
lean_object* x_13; lean_object* x_14; lean_object* x_15; lean_object* x_16; 
x_13 = lean_ctor_get(x_2, 1);
x_14 = lean_ctor_get(x_2, 2);
lean_inc(x_14);
lean_inc(x_13);
lean_dec(x_2);
x_15 = lean_box(0);
x_16 = lean_alloc_ctor(1, 3, 0);
lean_ctor_set(x_16, 0, x_15);
lean_ctor_set(x_16, 1, x_13);
lean_ctor_set(x_16, 2, x_5);
lean_ctor_set(x_1, 2, x_16);
lean_ctor_set(x_1, 1, x_14);
lean_ctor_set(x_1, 0, x_15);
goto _start;
}
}
else
{
lean_object* x_18; lean_object* x_19; lean_object* x_20; lean_object* x_21; lean_object* x_22; lean_object* x_23; lean_object* x_24; 
x_18 = lean_ctor_get(x_1, 2);
lean_inc(x_18);
lean_dec(x_1);
x_19 = lean_ctor_get(x_2, 1);
lean_inc(x_19);
x_20 = lean_ctor_get(x_2, 2);
lean_inc(x_20);
if (lean_is_exclusive(x_2)) {
 lean_ctor_release(x_2, 0);
 lean_ctor_release(x_2, 1);
 lean_ctor_release(x_2, 2);
 x_21 = x_2;
} else {
 lean_dec_ref(x_2);
 x_21 = lean_box(0);
}
x_22 = lean_box(0);
if (lean_is_scalar(x_21)) {
 x_23 = lean_alloc_ctor(1, 3, 0);
} else {
 x_23 = x_21;
}
lean_ctor_set(x_23, 0, x_22);
lean_ctor_set(x_23, 1, x_19);
lean_ctor_set(x_23, 2, x_18);
x_24 = lean_alloc_ctor(1, 3, 0);
lean_ctor_set(x_24, 0, x_22);
lean_ctor_set(x_24, 1, x_20);
lean_ctor_set(x_24, 2, x_23);
x_1 = x_24;
goto _start;
}
}
}
}
}
LEAN_EXPORT lean_object* lp_SubsetSum___private_PTime_List_0__PTime_revAppendT_match__1_splitter___redArg(lean_object* x_1, lean_object* x_2, lean_object* x_3, lean_object* x_4) {
_start:
{
if (lean_obj_tag(x_1) == 0)
{
lean_object* x_5; lean_object* x_6; 
lean_dec(x_4);
lean_dec(x_3);
x_5 = lean_box(0);
x_6 = lean_apply_1(x_2, x_5);
return x_6;
}
else
{
lean_object* x_7; 
lean_dec(x_2);
x_7 = lean_ctor_get(x_1, 1);
if (lean_obj_tag(x_7) == 0)
{
lean_object* x_8; lean_object* x_9; lean_object* x_10; 
lean_dec(x_4);
x_8 = lean_ctor_get(x_1, 0);
lean_inc(x_8);
x_9 = lean_ctor_get(x_1, 2);
lean_inc(x_9);
lean_dec_ref(x_1);
x_10 = lean_apply_2(x_3, x_8, x_9);
return x_10;
}
else
{
lean_object* x_11; lean_object* x_12; lean_object* x_13; lean_object* x_14; lean_object* x_15; lean_object* x_16; 
lean_inc_ref(x_7);
lean_dec(x_3);
x_11 = lean_ctor_get(x_1, 0);
lean_inc(x_11);
x_12 = lean_ctor_get(x_1, 2);
lean_inc(x_12);
lean_dec_ref(x_1);
x_13 = lean_ctor_get(x_7, 0);
lean_inc(x_13);
x_14 = lean_ctor_get(x_7, 1);
lean_inc(x_14);
x_15 = lean_ctor_get(x_7, 2);
lean_inc(x_15);
lean_dec_ref(x_7);
x_16 = lean_apply_5(x_4, x_11, x_13, x_14, x_15, x_12);
return x_16;
}
}
}
}
LEAN_EXPORT lean_object* lp_SubsetSum___private_PTime_List_0__PTime_revAppendT_match__1_splitter(lean_object* x_1, lean_object* x_2, lean_object* x_3, lean_object* x_4, lean_object* x_5) {
_start:
{
lean_object* x_6; 
x_6 = lp_SubsetSum___private_PTime_List_0__PTime_revAppendT_match__1_splitter___redArg(x_2, x_3, x_4, x_5);
return x_6;
}
}
static lean_object* _init_lp_SubsetSum_PTime_revAppendStep___closed__0() {
_start:
{
lean_object* x_1; lean_object* x_2; lean_object* x_3; 
x_1 = lean_box(0);
x_2 = lean_box(0);
x_3 = lean_alloc_ctor(1, 3, 0);
lean_ctor_set(x_3, 0, x_2);
lean_ctor_set(x_3, 1, x_1);
lean_ctor_set(x_3, 2, x_1);
return x_3;
}
}
LEAN_EXPORT lean_object* lp_SubsetSum_PTime_revAppendStep(lean_object* x_1) {
_start:
{
lean_object* x_2; lean_object* x_3; lean_object* x_4; lean_object* x_5; lean_object* x_6; lean_object* x_11; lean_object* x_12; lean_object* x_13; lean_object* x_14; lean_object* x_17; lean_object* x_18; 
x_17 = lean_alloc_closure((void*)(l_instDecidableEqPUnit___boxed), 2, 0);
if (lean_obj_tag(x_1) == 0)
{
x_18 = x_1;
goto block_32;
}
else
{
lean_object* x_33; 
x_33 = lean_ctor_get(x_1, 1);
lean_inc(x_33);
x_18 = x_33;
goto block_32;
}
block_10:
{
lean_object* x_7; lean_object* x_8; lean_object* x_9; 
x_7 = lean_alloc_ctor(1, 3, 0);
lean_ctor_set(x_7, 0, x_4);
lean_ctor_set(x_7, 1, x_5);
lean_ctor_set(x_7, 2, x_6);
x_8 = lean_alloc_ctor(1, 3, 0);
lean_ctor_set(x_8, 0, x_4);
lean_ctor_set(x_8, 1, x_3);
lean_ctor_set(x_8, 2, x_7);
x_9 = lean_alloc_ctor(1, 3, 0);
lean_ctor_set(x_9, 0, x_4);
lean_ctor_set(x_9, 1, x_2);
lean_ctor_set(x_9, 2, x_8);
return x_9;
}
block_16:
{
if (lean_obj_tag(x_1) == 0)
{
x_2 = x_11;
x_3 = x_13;
x_4 = x_12;
x_5 = x_14;
x_6 = x_1;
goto block_10;
}
else
{
lean_object* x_15; 
x_15 = lean_ctor_get(x_1, 2);
lean_inc(x_15);
lean_dec_ref(x_1);
x_2 = x_11;
x_3 = x_13;
x_4 = x_12;
x_5 = x_14;
x_6 = x_15;
goto block_10;
}
}
block_32:
{
lean_object* x_19; uint8_t x_20; 
x_19 = lean_box(0);
lean_inc(x_18);
x_20 = lp_mathlib_instDecidableEqTree_decEq___redArg(x_17, x_18, x_19);
if (x_20 == 0)
{
lean_object* x_21; lean_object* x_22; 
x_21 = lean_box(0);
x_22 = lp_SubsetSum_PTime_revAppendStep___closed__0;
if (lean_obj_tag(x_18) == 0)
{
x_11 = x_22;
x_12 = x_21;
x_13 = x_18;
x_14 = x_18;
goto block_16;
}
else
{
lean_object* x_23; lean_object* x_24; 
x_23 = lean_ctor_get(x_18, 1);
lean_inc(x_23);
x_24 = lean_ctor_get(x_18, 2);
lean_inc(x_24);
lean_dec_ref(x_18);
x_11 = x_22;
x_12 = x_21;
x_13 = x_24;
x_14 = x_23;
goto block_16;
}
}
else
{
lean_object* x_25; 
lean_dec(x_18);
x_25 = lean_box(0);
if (lean_obj_tag(x_1) == 0)
{
lean_object* x_26; 
x_26 = lean_alloc_ctor(1, 3, 0);
lean_ctor_set(x_26, 0, x_25);
lean_ctor_set(x_26, 1, x_19);
lean_ctor_set(x_26, 2, x_1);
return x_26;
}
else
{
uint8_t x_27; 
x_27 = !lean_is_exclusive(x_1);
if (x_27 == 0)
{
lean_object* x_28; lean_object* x_29; 
x_28 = lean_ctor_get(x_1, 1);
lean_dec(x_28);
x_29 = lean_ctor_get(x_1, 0);
lean_dec(x_29);
lean_ctor_set(x_1, 1, x_19);
lean_ctor_set(x_1, 0, x_25);
return x_1;
}
else
{
lean_object* x_30; lean_object* x_31; 
x_30 = lean_ctor_get(x_1, 2);
lean_inc(x_30);
lean_dec(x_1);
x_31 = lean_alloc_ctor(1, 3, 0);
lean_ctor_set(x_31, 0, x_25);
lean_ctor_set(x_31, 1, x_19);
lean_ctor_set(x_31, 2, x_30);
return x_31;
}
}
}
}
}
}
lean_object* initialize_Init(uint8_t builtin);
lean_object* initialize_SubsetSum_PTime_Encode(uint8_t builtin);
lean_object* initialize_SubsetSum_PTime_Fix(uint8_t builtin);
static bool _G_initialized = false;
LEAN_EXPORT lean_object* initialize_SubsetSum_PTime_List(uint8_t builtin) {
lean_object * res;
if (_G_initialized) return lean_io_result_mk_ok(lean_box(0));
_G_initialized = true;
res = initialize_Init(builtin);
if (lean_io_result_is_error(res)) return res;
lean_dec_ref(res);
res = initialize_SubsetSum_PTime_Encode(builtin);
if (lean_io_result_is_error(res)) return res;
lean_dec_ref(res);
res = initialize_SubsetSum_PTime_Fix(builtin);
if (lean_io_result_is_error(res)) return res;
lean_dec_ref(res);
lp_SubsetSum_PTime_revAppendStep___closed__0 = _init_lp_SubsetSum_PTime_revAppendStep___closed__0();
lean_mark_persistent(lp_SubsetSum_PTime_revAppendStep___closed__0);
return lean_io_result_mk_ok(lean_box(0));
}
#ifdef __cplusplus
}
#endif
