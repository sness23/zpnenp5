// Lean compiler output
// Module: SubsetSum.RawAgree
// Imports: public import Init public import SubsetSum.Raw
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
lean_object* lean_mk_empty_array_with_capacity(lean_object*);
LEAN_EXPORT lean_object* lp_SubsetSum___private_Init_Data_List_Impl_0__List_flatMapTR_go___at___00idxList_spec__1(lean_object*, lean_object*);
LEAN_EXPORT lean_object* lp_SubsetSum___private_Init_Data_List_Impl_0__List_flatMapTR_go___at___00idxList_spec__0___boxed(lean_object*, lean_object*, lean_object*);
LEAN_EXPORT lean_object* lp_SubsetSum_Clause_toRaw___redArg(lean_object*);
LEAN_EXPORT lean_object* lp_SubsetSum_Lit_toRaw(lean_object*, lean_object*);
static lean_object* lp_SubsetSum_Clause_toRaw___redArg___closed__0;
LEAN_EXPORT lean_object* lp_SubsetSum_Lit_toRaw___redArg___boxed(lean_object*);
lean_object* l_List_foldl___at___00Array_appendList_spec__0___redArg(lean_object*, lean_object*);
LEAN_EXPORT lean_object* lp_SubsetSum_idxList(lean_object*, lean_object*);
LEAN_EXPORT lean_object* lp_SubsetSum_Lit_toRaw___boxed(lean_object*, lean_object*);
static lean_object* lp_SubsetSum_idxList___closed__0;
lean_object* lean_array_to_list(lean_object*);
LEAN_EXPORT lean_object* lp_SubsetSum_List_mapTR_loop___at___00Formula_toRaw_spec__0___boxed(lean_object*, lean_object*, lean_object*, lean_object*);
LEAN_EXPORT lean_object* lp_SubsetSum_List_mapTR_loop___at___00Formula_toRaw_spec__0(lean_object*, lean_object*, lean_object*, lean_object*);
lean_object* l_List_appendTR___redArg(lean_object*, lean_object*);
LEAN_EXPORT lean_object* lp_SubsetSum_Clause_toRaw(lean_object*, lean_object*);
LEAN_EXPORT lean_object* lp_SubsetSum_List_mapTR_loop___at___00Formula_toRaw_spec__0___redArg(lean_object*, lean_object*, lean_object*);
LEAN_EXPORT lean_object* lp_SubsetSum___private_Init_Data_List_Impl_0__List_flatMapTR_go___at___00idxList_spec__0(lean_object*, lean_object*, lean_object*);
lean_object* lean_nat_mod(lean_object*, lean_object*);
static lean_object* lp_SubsetSum_Clause_toRaw___redArg___closed__2;
lean_object* l_List_reverse___redArg(lean_object*);
LEAN_EXPORT lean_object* lp_SubsetSum___private_Init_Data_List_Impl_0__List_flatMapTR_go___at___00idxList_spec__0___redArg(lean_object*, lean_object*);
lean_object* l_List_finRange(lean_object*);
LEAN_EXPORT lean_object* lp_SubsetSum_Formula_toRaw(lean_object*, lean_object*, lean_object*);
LEAN_EXPORT lean_object* lp_SubsetSum_Clause_toRaw___boxed(lean_object*, lean_object*);
LEAN_EXPORT lean_object* lp_SubsetSum_Formula_toRaw___boxed(lean_object*, lean_object*, lean_object*);
static lean_object* lp_SubsetSum_Clause_toRaw___redArg___closed__1;
LEAN_EXPORT lean_object* lp_SubsetSum_Lit_toRaw___redArg(lean_object*);
LEAN_EXPORT lean_object* lp_SubsetSum_Lit_toRaw___redArg(lean_object* x_1) {
_start:
{
lean_object* x_2; uint8_t x_3; lean_object* x_4; lean_object* x_5; 
x_2 = lean_ctor_get(x_1, 0);
x_3 = lean_ctor_get_uint8(x_1, sizeof(void*)*1);
x_4 = lean_box(x_3);
lean_inc(x_2);
x_5 = lean_alloc_ctor(0, 2, 0);
lean_ctor_set(x_5, 0, x_2);
lean_ctor_set(x_5, 1, x_4);
return x_5;
}
}
LEAN_EXPORT lean_object* lp_SubsetSum_Lit_toRaw___redArg___boxed(lean_object* x_1) {
_start:
{
lean_object* x_2; 
x_2 = lp_SubsetSum_Lit_toRaw___redArg(x_1);
lean_dec_ref(x_1);
return x_2;
}
}
LEAN_EXPORT lean_object* lp_SubsetSum_Lit_toRaw(lean_object* x_1, lean_object* x_2) {
_start:
{
lean_object* x_3; 
x_3 = lp_SubsetSum_Lit_toRaw___redArg(x_2);
return x_3;
}
}
LEAN_EXPORT lean_object* lp_SubsetSum_Lit_toRaw___boxed(lean_object* x_1, lean_object* x_2) {
_start:
{
lean_object* x_3; 
x_3 = lp_SubsetSum_Lit_toRaw(x_1, x_2);
lean_dec_ref(x_2);
lean_dec(x_1);
return x_3;
}
}
static lean_object* _init_lp_SubsetSum_Clause_toRaw___redArg___closed__0() {
_start:
{
lean_object* x_1; lean_object* x_2; lean_object* x_3; 
x_1 = lean_unsigned_to_nat(3u);
x_2 = lean_unsigned_to_nat(0u);
x_3 = lean_nat_mod(x_2, x_1);
return x_3;
}
}
static lean_object* _init_lp_SubsetSum_Clause_toRaw___redArg___closed__1() {
_start:
{
lean_object* x_1; lean_object* x_2; lean_object* x_3; 
x_1 = lean_unsigned_to_nat(3u);
x_2 = lean_unsigned_to_nat(1u);
x_3 = lean_nat_mod(x_2, x_1);
return x_3;
}
}
static lean_object* _init_lp_SubsetSum_Clause_toRaw___redArg___closed__2() {
_start:
{
lean_object* x_1; lean_object* x_2; lean_object* x_3; 
x_1 = lean_unsigned_to_nat(3u);
x_2 = lean_unsigned_to_nat(2u);
x_3 = lean_nat_mod(x_2, x_1);
return x_3;
}
}
LEAN_EXPORT lean_object* lp_SubsetSum_Clause_toRaw___redArg(lean_object* x_1) {
_start:
{
lean_object* x_2; lean_object* x_3; lean_object* x_4; lean_object* x_5; lean_object* x_6; lean_object* x_7; lean_object* x_8; lean_object* x_9; lean_object* x_10; lean_object* x_11; lean_object* x_12; 
x_2 = lp_SubsetSum_Clause_toRaw___redArg___closed__0;
lean_inc_ref(x_1);
x_3 = lean_apply_1(x_1, x_2);
x_4 = lp_SubsetSum_Lit_toRaw___redArg(x_3);
lean_dec_ref(x_3);
x_5 = lp_SubsetSum_Clause_toRaw___redArg___closed__1;
lean_inc_ref(x_1);
x_6 = lean_apply_1(x_1, x_5);
x_7 = lp_SubsetSum_Lit_toRaw___redArg(x_6);
lean_dec_ref(x_6);
x_8 = lp_SubsetSum_Clause_toRaw___redArg___closed__2;
x_9 = lean_apply_1(x_1, x_8);
x_10 = lp_SubsetSum_Lit_toRaw___redArg(x_9);
lean_dec_ref(x_9);
x_11 = lean_alloc_ctor(0, 2, 0);
lean_ctor_set(x_11, 0, x_7);
lean_ctor_set(x_11, 1, x_10);
x_12 = lean_alloc_ctor(0, 2, 0);
lean_ctor_set(x_12, 0, x_4);
lean_ctor_set(x_12, 1, x_11);
return x_12;
}
}
LEAN_EXPORT lean_object* lp_SubsetSum_Clause_toRaw(lean_object* x_1, lean_object* x_2) {
_start:
{
lean_object* x_3; 
x_3 = lp_SubsetSum_Clause_toRaw___redArg(x_2);
return x_3;
}
}
LEAN_EXPORT lean_object* lp_SubsetSum_Clause_toRaw___boxed(lean_object* x_1, lean_object* x_2) {
_start:
{
lean_object* x_3; 
x_3 = lp_SubsetSum_Clause_toRaw(x_1, x_2);
lean_dec(x_1);
return x_3;
}
}
LEAN_EXPORT lean_object* lp_SubsetSum_List_mapTR_loop___at___00Formula_toRaw_spec__0___redArg(lean_object* x_1, lean_object* x_2, lean_object* x_3) {
_start:
{
if (lean_obj_tag(x_2) == 0)
{
lean_object* x_4; 
lean_dec_ref(x_1);
x_4 = l_List_reverse___redArg(x_3);
return x_4;
}
else
{
uint8_t x_5; 
x_5 = !lean_is_exclusive(x_2);
if (x_5 == 0)
{
lean_object* x_6; lean_object* x_7; lean_object* x_8; lean_object* x_9; 
x_6 = lean_ctor_get(x_2, 0);
x_7 = lean_ctor_get(x_2, 1);
lean_inc_ref(x_1);
x_8 = lean_apply_1(x_1, x_6);
x_9 = lp_SubsetSum_Clause_toRaw___redArg(x_8);
lean_ctor_set(x_2, 1, x_3);
lean_ctor_set(x_2, 0, x_9);
{
lean_object* _tmp_1 = x_7;
lean_object* _tmp_2 = x_2;
x_2 = _tmp_1;
x_3 = _tmp_2;
}
goto _start;
}
else
{
lean_object* x_11; lean_object* x_12; lean_object* x_13; lean_object* x_14; lean_object* x_15; 
x_11 = lean_ctor_get(x_2, 0);
x_12 = lean_ctor_get(x_2, 1);
lean_inc(x_12);
lean_inc(x_11);
lean_dec(x_2);
lean_inc_ref(x_1);
x_13 = lean_apply_1(x_1, x_11);
x_14 = lp_SubsetSum_Clause_toRaw___redArg(x_13);
x_15 = lean_alloc_ctor(1, 2, 0);
lean_ctor_set(x_15, 0, x_14);
lean_ctor_set(x_15, 1, x_3);
x_2 = x_12;
x_3 = x_15;
goto _start;
}
}
}
}
LEAN_EXPORT lean_object* lp_SubsetSum_Formula_toRaw(lean_object* x_1, lean_object* x_2, lean_object* x_3) {
_start:
{
lean_object* x_4; lean_object* x_5; lean_object* x_6; 
x_4 = l_List_finRange(x_2);
x_5 = lean_box(0);
x_6 = lp_SubsetSum_List_mapTR_loop___at___00Formula_toRaw_spec__0___redArg(x_3, x_4, x_5);
return x_6;
}
}
LEAN_EXPORT lean_object* lp_SubsetSum_Formula_toRaw___boxed(lean_object* x_1, lean_object* x_2, lean_object* x_3) {
_start:
{
lean_object* x_4; 
x_4 = lp_SubsetSum_Formula_toRaw(x_1, x_2, x_3);
lean_dec(x_1);
return x_4;
}
}
LEAN_EXPORT lean_object* lp_SubsetSum_List_mapTR_loop___at___00Formula_toRaw_spec__0(lean_object* x_1, lean_object* x_2, lean_object* x_3, lean_object* x_4) {
_start:
{
lean_object* x_5; 
x_5 = lp_SubsetSum_List_mapTR_loop___at___00Formula_toRaw_spec__0___redArg(x_1, x_3, x_4);
return x_5;
}
}
LEAN_EXPORT lean_object* lp_SubsetSum_List_mapTR_loop___at___00Formula_toRaw_spec__0___boxed(lean_object* x_1, lean_object* x_2, lean_object* x_3, lean_object* x_4) {
_start:
{
lean_object* x_5; 
x_5 = lp_SubsetSum_List_mapTR_loop___at___00Formula_toRaw_spec__0(x_1, x_2, x_3, x_4);
lean_dec(x_2);
return x_5;
}
}
LEAN_EXPORT lean_object* lp_SubsetSum___private_Init_Data_List_Impl_0__List_flatMapTR_go___at___00idxList_spec__1(lean_object* x_1, lean_object* x_2) {
_start:
{
if (lean_obj_tag(x_1) == 0)
{
lean_object* x_3; 
x_3 = lean_array_to_list(x_2);
return x_3;
}
else
{
uint8_t x_4; 
x_4 = !lean_is_exclusive(x_1);
if (x_4 == 0)
{
lean_object* x_5; lean_object* x_6; uint8_t x_7; lean_object* x_8; lean_object* x_9; lean_object* x_10; uint8_t x_11; lean_object* x_12; lean_object* x_13; lean_object* x_14; lean_object* x_15; lean_object* x_16; lean_object* x_17; 
x_5 = lean_ctor_get(x_1, 0);
x_6 = lean_ctor_get(x_1, 1);
x_7 = 1;
x_8 = lean_box(x_7);
lean_inc(x_5);
x_9 = lean_alloc_ctor(0, 2, 0);
lean_ctor_set(x_9, 0, x_5);
lean_ctor_set(x_9, 1, x_8);
x_10 = lean_alloc_ctor(1, 1, 0);
lean_ctor_set(x_10, 0, x_9);
x_11 = 0;
x_12 = lean_box(x_11);
x_13 = lean_alloc_ctor(0, 2, 0);
lean_ctor_set(x_13, 0, x_5);
lean_ctor_set(x_13, 1, x_12);
x_14 = lean_alloc_ctor(1, 1, 0);
lean_ctor_set(x_14, 0, x_13);
x_15 = lean_box(0);
lean_ctor_set(x_1, 1, x_15);
lean_ctor_set(x_1, 0, x_14);
x_16 = lean_alloc_ctor(1, 2, 0);
lean_ctor_set(x_16, 0, x_10);
lean_ctor_set(x_16, 1, x_1);
x_17 = l_List_foldl___at___00Array_appendList_spec__0___redArg(x_2, x_16);
x_1 = x_6;
x_2 = x_17;
goto _start;
}
else
{
lean_object* x_19; lean_object* x_20; uint8_t x_21; lean_object* x_22; lean_object* x_23; lean_object* x_24; uint8_t x_25; lean_object* x_26; lean_object* x_27; lean_object* x_28; lean_object* x_29; lean_object* x_30; lean_object* x_31; lean_object* x_32; 
x_19 = lean_ctor_get(x_1, 0);
x_20 = lean_ctor_get(x_1, 1);
lean_inc(x_20);
lean_inc(x_19);
lean_dec(x_1);
x_21 = 1;
x_22 = lean_box(x_21);
lean_inc(x_19);
x_23 = lean_alloc_ctor(0, 2, 0);
lean_ctor_set(x_23, 0, x_19);
lean_ctor_set(x_23, 1, x_22);
x_24 = lean_alloc_ctor(1, 1, 0);
lean_ctor_set(x_24, 0, x_23);
x_25 = 0;
x_26 = lean_box(x_25);
x_27 = lean_alloc_ctor(0, 2, 0);
lean_ctor_set(x_27, 0, x_19);
lean_ctor_set(x_27, 1, x_26);
x_28 = lean_alloc_ctor(1, 1, 0);
lean_ctor_set(x_28, 0, x_27);
x_29 = lean_box(0);
x_30 = lean_alloc_ctor(1, 2, 0);
lean_ctor_set(x_30, 0, x_28);
lean_ctor_set(x_30, 1, x_29);
x_31 = lean_alloc_ctor(1, 2, 0);
lean_ctor_set(x_31, 0, x_24);
lean_ctor_set(x_31, 1, x_30);
x_32 = l_List_foldl___at___00Array_appendList_spec__0___redArg(x_2, x_31);
x_1 = x_20;
x_2 = x_32;
goto _start;
}
}
}
}
LEAN_EXPORT lean_object* lp_SubsetSum___private_Init_Data_List_Impl_0__List_flatMapTR_go___at___00idxList_spec__0___redArg(lean_object* x_1, lean_object* x_2) {
_start:
{
if (lean_obj_tag(x_1) == 0)
{
lean_object* x_3; 
x_3 = lean_array_to_list(x_2);
return x_3;
}
else
{
uint8_t x_4; 
x_4 = !lean_is_exclusive(x_1);
if (x_4 == 0)
{
lean_object* x_5; lean_object* x_6; uint8_t x_7; lean_object* x_8; lean_object* x_9; uint8_t x_10; lean_object* x_11; lean_object* x_12; lean_object* x_13; lean_object* x_14; lean_object* x_15; 
x_5 = lean_ctor_get(x_1, 0);
x_6 = lean_ctor_get(x_1, 1);
x_7 = 1;
lean_inc(x_5);
x_8 = lean_alloc_ctor(0, 1, 1);
lean_ctor_set(x_8, 0, x_5);
lean_ctor_set_uint8(x_8, sizeof(void*)*1, x_7);
x_9 = lean_alloc_ctor(0, 1, 0);
lean_ctor_set(x_9, 0, x_8);
x_10 = 0;
x_11 = lean_alloc_ctor(0, 1, 1);
lean_ctor_set(x_11, 0, x_5);
lean_ctor_set_uint8(x_11, sizeof(void*)*1, x_10);
x_12 = lean_alloc_ctor(0, 1, 0);
lean_ctor_set(x_12, 0, x_11);
x_13 = lean_box(0);
lean_ctor_set(x_1, 1, x_13);
lean_ctor_set(x_1, 0, x_12);
x_14 = lean_alloc_ctor(1, 2, 0);
lean_ctor_set(x_14, 0, x_9);
lean_ctor_set(x_14, 1, x_1);
x_15 = l_List_foldl___at___00Array_appendList_spec__0___redArg(x_2, x_14);
x_1 = x_6;
x_2 = x_15;
goto _start;
}
else
{
lean_object* x_17; lean_object* x_18; uint8_t x_19; lean_object* x_20; lean_object* x_21; uint8_t x_22; lean_object* x_23; lean_object* x_24; lean_object* x_25; lean_object* x_26; lean_object* x_27; lean_object* x_28; 
x_17 = lean_ctor_get(x_1, 0);
x_18 = lean_ctor_get(x_1, 1);
lean_inc(x_18);
lean_inc(x_17);
lean_dec(x_1);
x_19 = 1;
lean_inc(x_17);
x_20 = lean_alloc_ctor(0, 1, 1);
lean_ctor_set(x_20, 0, x_17);
lean_ctor_set_uint8(x_20, sizeof(void*)*1, x_19);
x_21 = lean_alloc_ctor(0, 1, 0);
lean_ctor_set(x_21, 0, x_20);
x_22 = 0;
x_23 = lean_alloc_ctor(0, 1, 1);
lean_ctor_set(x_23, 0, x_17);
lean_ctor_set_uint8(x_23, sizeof(void*)*1, x_22);
x_24 = lean_alloc_ctor(0, 1, 0);
lean_ctor_set(x_24, 0, x_23);
x_25 = lean_box(0);
x_26 = lean_alloc_ctor(1, 2, 0);
lean_ctor_set(x_26, 0, x_24);
lean_ctor_set(x_26, 1, x_25);
x_27 = lean_alloc_ctor(1, 2, 0);
lean_ctor_set(x_27, 0, x_21);
lean_ctor_set(x_27, 1, x_26);
x_28 = l_List_foldl___at___00Array_appendList_spec__0___redArg(x_2, x_27);
x_1 = x_18;
x_2 = x_28;
goto _start;
}
}
}
}
static lean_object* _init_lp_SubsetSum_idxList___closed__0() {
_start:
{
lean_object* x_1; lean_object* x_2; 
x_1 = lean_unsigned_to_nat(0u);
x_2 = lean_mk_empty_array_with_capacity(x_1);
return x_2;
}
}
LEAN_EXPORT lean_object* lp_SubsetSum_idxList(lean_object* x_1, lean_object* x_2) {
_start:
{
lean_object* x_3; lean_object* x_4; lean_object* x_5; lean_object* x_6; lean_object* x_7; lean_object* x_8; 
x_3 = l_List_finRange(x_1);
x_4 = lp_SubsetSum_idxList___closed__0;
x_5 = lp_SubsetSum___private_Init_Data_List_Impl_0__List_flatMapTR_go___at___00idxList_spec__0___redArg(x_3, x_4);
x_6 = l_List_finRange(x_2);
x_7 = lp_SubsetSum___private_Init_Data_List_Impl_0__List_flatMapTR_go___at___00idxList_spec__1(x_6, x_4);
x_8 = l_List_appendTR___redArg(x_5, x_7);
return x_8;
}
}
LEAN_EXPORT lean_object* lp_SubsetSum___private_Init_Data_List_Impl_0__List_flatMapTR_go___at___00idxList_spec__0(lean_object* x_1, lean_object* x_2, lean_object* x_3) {
_start:
{
lean_object* x_4; 
x_4 = lp_SubsetSum___private_Init_Data_List_Impl_0__List_flatMapTR_go___at___00idxList_spec__0___redArg(x_2, x_3);
return x_4;
}
}
LEAN_EXPORT lean_object* lp_SubsetSum___private_Init_Data_List_Impl_0__List_flatMapTR_go___at___00idxList_spec__0___boxed(lean_object* x_1, lean_object* x_2, lean_object* x_3) {
_start:
{
lean_object* x_4; 
x_4 = lp_SubsetSum___private_Init_Data_List_Impl_0__List_flatMapTR_go___at___00idxList_spec__0(x_1, x_2, x_3);
lean_dec(x_1);
return x_4;
}
}
lean_object* initialize_Init(uint8_t builtin);
lean_object* initialize_SubsetSum_SubsetSum_Raw(uint8_t builtin);
static bool _G_initialized = false;
LEAN_EXPORT lean_object* initialize_SubsetSum_SubsetSum_RawAgree(uint8_t builtin) {
lean_object * res;
if (_G_initialized) return lean_io_result_mk_ok(lean_box(0));
_G_initialized = true;
res = initialize_Init(builtin);
if (lean_io_result_is_error(res)) return res;
lean_dec_ref(res);
res = initialize_SubsetSum_SubsetSum_Raw(builtin);
if (lean_io_result_is_error(res)) return res;
lean_dec_ref(res);
lp_SubsetSum_Clause_toRaw___redArg___closed__0 = _init_lp_SubsetSum_Clause_toRaw___redArg___closed__0();
lean_mark_persistent(lp_SubsetSum_Clause_toRaw___redArg___closed__0);
lp_SubsetSum_Clause_toRaw___redArg___closed__1 = _init_lp_SubsetSum_Clause_toRaw___redArg___closed__1();
lean_mark_persistent(lp_SubsetSum_Clause_toRaw___redArg___closed__1);
lp_SubsetSum_Clause_toRaw___redArg___closed__2 = _init_lp_SubsetSum_Clause_toRaw___redArg___closed__2();
lean_mark_persistent(lp_SubsetSum_Clause_toRaw___redArg___closed__2);
lp_SubsetSum_idxList___closed__0 = _init_lp_SubsetSum_idxList___closed__0();
lean_mark_persistent(lp_SubsetSum_idxList___closed__0);
return lean_io_result_mk_ok(lean_box(0));
}
#ifdef __cplusplus
}
#endif
