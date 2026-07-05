// Lean compiler output
// Module: PTime.NatMul
// Imports: public import Init public import PTime.NatAdd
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
lean_object* lp_SubsetSum_PTime_encodeNat(lean_object*);
LEAN_EXPORT lean_object* lp_SubsetSum___private_PTime_NatMul_0__PTime_mulAccVal_match__1_splitter___redArg(lean_object*, lean_object*, lean_object*, lean_object*, lean_object*);
lean_object* lp_SubsetSum_PTime_encodeList___at___00PTime_encState_spec__0(lean_object*);
LEAN_EXPORT lean_object* lp_SubsetSum_PTime_mulAccVal(lean_object*, lean_object*, lean_object*);
LEAN_EXPORT lean_object* lp_SubsetSum___private_PTime_NatMul_0__PTime_mulAccVal_match__1_splitter(lean_object*, lean_object*, lean_object*, lean_object*, lean_object*, lean_object*);
uint8_t lp_mathlib_instDecidableEqTree_decEq___redArg(lean_object*, lean_object*, lean_object*);
LEAN_EXPORT lean_object* lp_SubsetSum_PTime_encStateM(lean_object*, lean_object*, lean_object*);
lean_object* lp_SubsetSum_PTime_addT(lean_object*);
LEAN_EXPORT lean_object* lp_SubsetSum_PTime_mulStep(lean_object*);
lean_object* lean_nat_mul(lean_object*, lean_object*);
extern lean_object* lp_SubsetSum_PTime_mkBit;
lean_object* l_instDecidableEqPUnit___boxed(lean_object*, lean_object*);
LEAN_EXPORT lean_object* lp_SubsetSum_PTime_shiftT(lean_object*);
LEAN_EXPORT lean_object* lp_SubsetSum_PTime_encStateM___boxed(lean_object*, lean_object*, lean_object*);
lean_object* lean_nat_add(lean_object*, lean_object*);
LEAN_EXPORT lean_object* lp_SubsetSum_PTime_mulAccVal___boxed(lean_object*, lean_object*, lean_object*);
lean_object* lp_SubsetSum_PTime_tailOr(lean_object*);
LEAN_EXPORT lean_object* lp_SubsetSum_PTime_shiftT(lean_object* x_1) {
_start:
{
lean_object* x_2; lean_object* x_3; uint8_t x_4; 
x_2 = lean_alloc_closure((void*)(l_instDecidableEqPUnit___boxed), 2, 0);
x_3 = lean_box(0);
lean_inc(x_1);
x_4 = lp_mathlib_instDecidableEqTree_decEq___redArg(x_2, x_1, x_3);
if (x_4 == 0)
{
lean_object* x_5; lean_object* x_6; 
x_5 = lean_box(0);
x_6 = lean_alloc_ctor(1, 3, 0);
lean_ctor_set(x_6, 0, x_5);
lean_ctor_set(x_6, 1, x_3);
lean_ctor_set(x_6, 2, x_1);
return x_6;
}
else
{
lean_dec(x_1);
return x_3;
}
}
}
LEAN_EXPORT lean_object* lp_SubsetSum_PTime_mulStep(lean_object* x_1) {
_start:
{
lean_object* x_2; lean_object* x_3; lean_object* x_4; lean_object* x_5; lean_object* x_6; lean_object* x_11; lean_object* x_12; lean_object* x_13; lean_object* x_14; lean_object* x_15; lean_object* x_16; lean_object* x_20; lean_object* x_21; lean_object* x_22; lean_object* x_23; lean_object* x_24; lean_object* x_25; lean_object* x_26; lean_object* x_27; lean_object* x_28; lean_object* x_33; lean_object* x_34; lean_object* x_35; lean_object* x_36; lean_object* x_37; lean_object* x_38; lean_object* x_39; lean_object* x_43; 
x_20 = lean_alloc_closure((void*)(l_instDecidableEqPUnit___boxed), 2, 0);
if (lean_obj_tag(x_1) == 0)
{
x_43 = x_1;
goto block_67;
}
else
{
lean_object* x_68; 
x_68 = lean_ctor_get(x_1, 1);
lean_inc(x_68);
x_43 = x_68;
goto block_67;
}
block_10:
{
lean_object* x_7; lean_object* x_8; lean_object* x_9; 
x_7 = lean_alloc_ctor(1, 3, 0);
lean_ctor_set(x_7, 0, x_3);
lean_ctor_set(x_7, 1, x_2);
lean_ctor_set(x_7, 2, x_6);
x_8 = lean_alloc_ctor(1, 3, 0);
lean_ctor_set(x_8, 0, x_3);
lean_ctor_set(x_8, 1, x_5);
lean_ctor_set(x_8, 2, x_7);
x_9 = lean_alloc_ctor(1, 3, 0);
lean_ctor_set(x_9, 0, x_3);
lean_ctor_set(x_9, 1, x_4);
lean_ctor_set(x_9, 2, x_8);
return x_9;
}
block_19:
{
lean_object* x_17; lean_object* x_18; 
x_17 = lean_alloc_ctor(1, 3, 0);
lean_ctor_set(x_17, 0, x_13);
lean_ctor_set(x_17, 1, x_16);
lean_ctor_set(x_17, 2, x_11);
x_18 = lp_SubsetSum_PTime_addT(x_17);
x_2 = x_12;
x_3 = x_13;
x_4 = x_14;
x_5 = x_15;
x_6 = x_18;
goto block_10;
}
block_32:
{
uint8_t x_29; 
x_29 = lp_mathlib_instDecidableEqTree_decEq___redArg(x_20, x_28, x_22);
if (x_29 == 0)
{
if (lean_obj_tag(x_26) == 0)
{
x_11 = x_21;
x_12 = x_23;
x_13 = x_24;
x_14 = x_25;
x_15 = x_27;
x_16 = x_26;
goto block_19;
}
else
{
lean_object* x_30; 
x_30 = lean_ctor_get(x_26, 2);
lean_inc(x_30);
lean_dec_ref(x_26);
x_11 = x_21;
x_12 = x_23;
x_13 = x_24;
x_14 = x_25;
x_15 = x_27;
x_16 = x_30;
goto block_19;
}
}
else
{
lean_dec(x_21);
if (lean_obj_tag(x_26) == 0)
{
x_2 = x_23;
x_3 = x_24;
x_4 = x_25;
x_5 = x_27;
x_6 = x_26;
goto block_10;
}
else
{
lean_object* x_31; 
x_31 = lean_ctor_get(x_26, 2);
lean_inc(x_31);
lean_dec_ref(x_26);
x_2 = x_23;
x_3 = x_24;
x_4 = x_25;
x_5 = x_27;
x_6 = x_31;
goto block_10;
}
}
}
block_42:
{
lean_object* x_40; 
lean_inc(x_39);
x_40 = lp_SubsetSum_PTime_shiftT(x_39);
if (lean_obj_tag(x_38) == 0)
{
x_21 = x_39;
x_22 = x_33;
x_23 = x_40;
x_24 = x_34;
x_25 = x_35;
x_26 = x_36;
x_27 = x_37;
x_28 = x_38;
goto block_32;
}
else
{
lean_object* x_41; 
x_41 = lean_ctor_get(x_38, 1);
lean_inc(x_41);
lean_dec_ref(x_38);
x_21 = x_39;
x_22 = x_33;
x_23 = x_40;
x_24 = x_34;
x_25 = x_35;
x_26 = x_36;
x_27 = x_37;
x_28 = x_41;
goto block_32;
}
}
block_67:
{
lean_object* x_44; uint8_t x_45; 
x_44 = lean_box(0);
lean_inc(x_43);
lean_inc_ref(x_20);
x_45 = lp_mathlib_instDecidableEqTree_decEq___redArg(x_20, x_43, x_44);
if (x_45 == 0)
{
lean_object* x_46; lean_object* x_47; lean_object* x_48; 
x_46 = lean_box(0);
x_47 = lp_SubsetSum_PTime_mkBit;
lean_inc(x_43);
x_48 = lp_SubsetSum_PTime_tailOr(x_43);
if (lean_obj_tag(x_1) == 0)
{
x_33 = x_44;
x_34 = x_46;
x_35 = x_47;
x_36 = x_1;
x_37 = x_48;
x_38 = x_43;
x_39 = x_1;
goto block_42;
}
else
{
lean_object* x_49; 
x_49 = lean_ctor_get(x_1, 2);
lean_inc(x_49);
lean_dec_ref(x_1);
if (lean_obj_tag(x_49) == 0)
{
x_33 = x_44;
x_34 = x_46;
x_35 = x_47;
x_36 = x_49;
x_37 = x_48;
x_38 = x_43;
x_39 = x_49;
goto block_42;
}
else
{
lean_object* x_50; 
x_50 = lean_ctor_get(x_49, 1);
lean_inc(x_50);
x_33 = x_44;
x_34 = x_46;
x_35 = x_47;
x_36 = x_49;
x_37 = x_48;
x_38 = x_43;
x_39 = x_50;
goto block_42;
}
}
}
else
{
lean_object* x_51; 
lean_dec(x_43);
lean_dec_ref(x_20);
x_51 = lean_box(0);
if (lean_obj_tag(x_1) == 0)
{
lean_object* x_52; 
x_52 = lean_alloc_ctor(1, 3, 0);
lean_ctor_set(x_52, 0, x_51);
lean_ctor_set(x_52, 1, x_44);
lean_ctor_set(x_52, 2, x_1);
return x_52;
}
else
{
uint8_t x_53; 
x_53 = !lean_is_exclusive(x_1);
if (x_53 == 0)
{
lean_object* x_54; lean_object* x_55; lean_object* x_56; 
x_54 = lean_ctor_get(x_1, 2);
x_55 = lean_ctor_get(x_1, 1);
lean_dec(x_55);
x_56 = lean_ctor_get(x_1, 0);
lean_dec(x_56);
if (lean_obj_tag(x_54) == 0)
{
lean_ctor_set(x_1, 1, x_44);
lean_ctor_set(x_1, 0, x_51);
return x_1;
}
else
{
uint8_t x_57; 
lean_free_object(x_1);
x_57 = !lean_is_exclusive(x_54);
if (x_57 == 0)
{
lean_object* x_58; lean_object* x_59; 
x_58 = lean_ctor_get(x_54, 1);
lean_dec(x_58);
x_59 = lean_ctor_get(x_54, 0);
lean_dec(x_59);
lean_ctor_set(x_54, 1, x_44);
lean_ctor_set(x_54, 0, x_51);
return x_54;
}
else
{
lean_object* x_60; lean_object* x_61; 
x_60 = lean_ctor_get(x_54, 2);
lean_inc(x_60);
lean_dec(x_54);
x_61 = lean_alloc_ctor(1, 3, 0);
lean_ctor_set(x_61, 0, x_51);
lean_ctor_set(x_61, 1, x_44);
lean_ctor_set(x_61, 2, x_60);
return x_61;
}
}
}
else
{
lean_object* x_62; 
x_62 = lean_ctor_get(x_1, 2);
lean_inc(x_62);
lean_dec(x_1);
if (lean_obj_tag(x_62) == 0)
{
lean_object* x_63; 
x_63 = lean_alloc_ctor(1, 3, 0);
lean_ctor_set(x_63, 0, x_51);
lean_ctor_set(x_63, 1, x_44);
lean_ctor_set(x_63, 2, x_62);
return x_63;
}
else
{
lean_object* x_64; lean_object* x_65; lean_object* x_66; 
x_64 = lean_ctor_get(x_62, 2);
lean_inc(x_64);
if (lean_is_exclusive(x_62)) {
 lean_ctor_release(x_62, 0);
 lean_ctor_release(x_62, 1);
 lean_ctor_release(x_62, 2);
 x_65 = x_62;
} else {
 lean_dec_ref(x_62);
 x_65 = lean_box(0);
}
if (lean_is_scalar(x_65)) {
 x_66 = lean_alloc_ctor(1, 3, 0);
} else {
 x_66 = x_65;
}
lean_ctor_set(x_66, 0, x_51);
lean_ctor_set(x_66, 1, x_44);
lean_ctor_set(x_66, 2, x_64);
return x_66;
}
}
}
}
}
}
}
LEAN_EXPORT lean_object* lp_SubsetSum_PTime_encStateM(lean_object* x_1, lean_object* x_2, lean_object* x_3) {
_start:
{
lean_object* x_4; lean_object* x_5; lean_object* x_6; lean_object* x_7; lean_object* x_8; lean_object* x_9; 
x_4 = lean_box(0);
x_5 = lp_SubsetSum_PTime_encodeList___at___00PTime_encState_spec__0(x_1);
x_6 = lp_SubsetSum_PTime_encodeNat(x_2);
x_7 = lp_SubsetSum_PTime_encodeNat(x_3);
x_8 = lean_alloc_ctor(1, 3, 0);
lean_ctor_set(x_8, 0, x_4);
lean_ctor_set(x_8, 1, x_6);
lean_ctor_set(x_8, 2, x_7);
x_9 = lean_alloc_ctor(1, 3, 0);
lean_ctor_set(x_9, 0, x_4);
lean_ctor_set(x_9, 1, x_5);
lean_ctor_set(x_9, 2, x_8);
return x_9;
}
}
LEAN_EXPORT lean_object* lp_SubsetSum_PTime_encStateM___boxed(lean_object* x_1, lean_object* x_2, lean_object* x_3) {
_start:
{
lean_object* x_4; 
x_4 = lp_SubsetSum_PTime_encStateM(x_1, x_2, x_3);
lean_dec(x_3);
lean_dec(x_2);
lean_dec(x_1);
return x_4;
}
}
LEAN_EXPORT lean_object* lp_SubsetSum_PTime_mulAccVal(lean_object* x_1, lean_object* x_2, lean_object* x_3) {
_start:
{
if (lean_obj_tag(x_1) == 0)
{
lean_dec(x_2);
return x_3;
}
else
{
lean_object* x_4; lean_object* x_5; lean_object* x_6; lean_object* x_7; uint8_t x_8; 
x_4 = lean_ctor_get(x_1, 0);
x_5 = lean_ctor_get(x_1, 1);
x_6 = lean_unsigned_to_nat(2u);
x_7 = lean_nat_mul(x_6, x_2);
x_8 = lean_unbox(x_4);
if (x_8 == 0)
{
lean_dec(x_2);
x_1 = x_5;
x_2 = x_7;
goto _start;
}
else
{
lean_object* x_10; 
x_10 = lean_nat_add(x_3, x_2);
lean_dec(x_2);
lean_dec(x_3);
x_1 = x_5;
x_2 = x_7;
x_3 = x_10;
goto _start;
}
}
}
}
LEAN_EXPORT lean_object* lp_SubsetSum_PTime_mulAccVal___boxed(lean_object* x_1, lean_object* x_2, lean_object* x_3) {
_start:
{
lean_object* x_4; 
x_4 = lp_SubsetSum_PTime_mulAccVal(x_1, x_2, x_3);
lean_dec(x_1);
return x_4;
}
}
LEAN_EXPORT lean_object* lp_SubsetSum___private_PTime_NatMul_0__PTime_mulAccVal_match__1_splitter___redArg(lean_object* x_1, lean_object* x_2, lean_object* x_3, lean_object* x_4, lean_object* x_5) {
_start:
{
if (lean_obj_tag(x_1) == 0)
{
lean_object* x_6; 
lean_dec(x_5);
x_6 = lean_apply_2(x_4, x_2, x_3);
return x_6;
}
else
{
lean_object* x_7; lean_object* x_8; lean_object* x_9; 
lean_dec(x_4);
x_7 = lean_ctor_get(x_1, 0);
lean_inc(x_7);
x_8 = lean_ctor_get(x_1, 1);
lean_inc(x_8);
lean_dec_ref(x_1);
x_9 = lean_apply_4(x_5, x_7, x_8, x_2, x_3);
return x_9;
}
}
}
LEAN_EXPORT lean_object* lp_SubsetSum___private_PTime_NatMul_0__PTime_mulAccVal_match__1_splitter(lean_object* x_1, lean_object* x_2, lean_object* x_3, lean_object* x_4, lean_object* x_5, lean_object* x_6) {
_start:
{
lean_object* x_7; 
x_7 = lp_SubsetSum___private_PTime_NatMul_0__PTime_mulAccVal_match__1_splitter___redArg(x_2, x_3, x_4, x_5, x_6);
return x_7;
}
}
lean_object* initialize_Init(uint8_t builtin);
lean_object* initialize_SubsetSum_PTime_NatAdd(uint8_t builtin);
static bool _G_initialized = false;
LEAN_EXPORT lean_object* initialize_SubsetSum_PTime_NatMul(uint8_t builtin) {
lean_object * res;
if (_G_initialized) return lean_io_result_mk_ok(lean_box(0));
_G_initialized = true;
res = initialize_Init(builtin);
if (lean_io_result_is_error(res)) return res;
lean_dec_ref(res);
res = initialize_SubsetSum_PTime_NatAdd(builtin);
if (lean_io_result_is_error(res)) return res;
lean_dec_ref(res);
return lean_io_result_mk_ok(lean_box(0));
}
#ifdef __cplusplus
}
#endif
