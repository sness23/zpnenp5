// Lean compiler output
// Module: PTime.NatAdd
// Imports: public import Init public import PTime.NatBits public import PTime.Fix public import PTime.List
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
LEAN_EXPORT lean_object* lp_SubsetSum_PTime_addTriple(lean_object*);
LEAN_EXPORT lean_object* lp_SubsetSum_PTime_encState(uint8_t, lean_object*, lean_object*, lean_object*);
LEAN_EXPORT lean_object* lp_SubsetSum___private_PTime_NatAdd_0__PTime_addLoopAux_match__1_splitter___redArg___boxed(lean_object*, lean_object*, lean_object*, lean_object*);
LEAN_EXPORT lean_object* lp_SubsetSum_PTime_encodeList___at___00PTime_encState_spec__0___boxed(lean_object*);
LEAN_EXPORT lean_object* lp_SubsetSum_PTime_encodeList___at___00PTime_encState_spec__0(lean_object*);
static lean_object* lp_SubsetSum_PTime_mkBit___closed__0;
LEAN_EXPORT lean_object* lp_SubsetSum_PTime_00_u03bcAdd___boxed(lean_object*);
LEAN_EXPORT lean_object* lp_SubsetSum___private_PTime_NatAdd_0__PTime_addLoopAux_match__1_splitter(lean_object*, lean_object*, lean_object*, lean_object*, lean_object*);
LEAN_EXPORT lean_object* lp_SubsetSum_PTime_addStep(lean_object*);
LEAN_EXPORT lean_object* lp_SubsetSum_PTime_00_u03bcAdd(lean_object*);
LEAN_EXPORT lean_object* lp_SubsetSum___private_PTime_NatAdd_0__PTime_addLoopAux_match__1_splitter___boxed(lean_object*, lean_object*, lean_object*, lean_object*, lean_object*);
uint8_t lp_mathlib_instDecidableEqTree_decEq___redArg(lean_object*, lean_object*, lean_object*);
LEAN_EXPORT lean_object* lp_SubsetSum_PTime_headOr(lean_object*);
lean_object* lp_SubsetSum_PTime_revAppendT(lean_object*);
LEAN_EXPORT lean_object* lp_SubsetSum_PTime_addBits3(lean_object*);
LEAN_EXPORT lean_object* lp_SubsetSum___private_PTime_NatAdd_0__PTime_treeLeft_match__1_splitter___redArg(lean_object*, lean_object*, lean_object*);
LEAN_EXPORT lean_object* lp_SubsetSum___private_PTime_NatAdd_0__PTime_addLoopAux_match__1_splitter___redArg(lean_object*, lean_object*, lean_object*, lean_object*);
uint8_t lean_nat_dec_eq(lean_object*, lean_object*);
lean_object* lp_mathlib_Tree_numNodes___redArg(lean_object*);
LEAN_EXPORT lean_object* lp_SubsetSum_PTime_addT(lean_object*);
LEAN_EXPORT lean_object* lp_SubsetSum_PTime_addLoopAux(lean_object*, lean_object*);
lean_object* lean_nat_sub(lean_object*, lean_object*);
LEAN_EXPORT lean_object* lp_SubsetSum_PTime_encState___boxed(lean_object*, lean_object*, lean_object*, lean_object*);
lean_object* lean_nat_mul(lean_object*, lean_object*);
lean_object* lp_SubsetSum_PTime_encodeBool(uint8_t);
LEAN_EXPORT lean_object* lp_SubsetSum_PTime_mkBit;
LEAN_EXPORT lean_object* lp_SubsetSum_PTime_reverseT(lean_object*);
LEAN_EXPORT lean_object* lp_SubsetSum___private_PTime_NatAdd_0__PTime_treeLeft_match__1_splitter(lean_object*, lean_object*, lean_object*, lean_object*);
LEAN_EXPORT lean_object* lp_SubsetSum_PTime_addStepState(lean_object*);
lean_object* l_instDecidableEqPUnit___boxed(lean_object*, lean_object*);
LEAN_EXPORT lean_object* lp_SubsetSum_PTime_addLoopT(lean_object*);
lean_object* lean_nat_add(lean_object*, lean_object*);
LEAN_EXPORT lean_object* lp_SubsetSum_PTime_tailOr(lean_object*);
static lean_object* _init_lp_SubsetSum_PTime_mkBit___closed__0() {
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
static lean_object* _init_lp_SubsetSum_PTime_mkBit() {
_start:
{
lean_object* x_1; 
x_1 = lp_SubsetSum_PTime_mkBit___closed__0;
return x_1;
}
}
LEAN_EXPORT lean_object* lp_SubsetSum_PTime_headOr(lean_object* x_1) {
_start:
{
lean_object* x_2; lean_object* x_3; uint8_t x_4; 
x_2 = lean_alloc_closure((void*)(l_instDecidableEqPUnit___boxed), 2, 0);
x_3 = lean_box(0);
lean_inc(x_1);
x_4 = lp_mathlib_instDecidableEqTree_decEq___redArg(x_2, x_1, x_3);
if (x_4 == 0)
{
if (lean_obj_tag(x_1) == 0)
{
return x_1;
}
else
{
lean_object* x_5; 
x_5 = lean_ctor_get(x_1, 1);
lean_inc(x_5);
lean_dec_ref(x_1);
return x_5;
}
}
else
{
lean_dec(x_1);
return x_3;
}
}
}
LEAN_EXPORT lean_object* lp_SubsetSum_PTime_tailOr(lean_object* x_1) {
_start:
{
lean_object* x_2; lean_object* x_3; uint8_t x_4; 
x_2 = lean_alloc_closure((void*)(l_instDecidableEqPUnit___boxed), 2, 0);
x_3 = lean_box(0);
lean_inc(x_1);
x_4 = lp_mathlib_instDecidableEqTree_decEq___redArg(x_2, x_1, x_3);
if (x_4 == 0)
{
if (lean_obj_tag(x_1) == 0)
{
return x_1;
}
else
{
lean_object* x_5; 
x_5 = lean_ctor_get(x_1, 2);
lean_inc(x_5);
lean_dec_ref(x_1);
return x_5;
}
}
else
{
lean_dec(x_1);
return x_3;
}
}
}
LEAN_EXPORT lean_object* lp_SubsetSum_PTime_addBits3(lean_object* x_1) {
_start:
{
lean_object* x_2; lean_object* x_3; lean_object* x_7; lean_object* x_8; lean_object* x_9; lean_object* x_18; lean_object* x_19; lean_object* x_20; lean_object* x_32; lean_object* x_33; lean_object* x_42; lean_object* x_43; lean_object* x_44; lean_object* x_50; 
x_7 = lean_alloc_closure((void*)(l_instDecidableEqPUnit___boxed), 2, 0);
if (lean_obj_tag(x_1) == 0)
{
x_50 = x_1;
goto block_57;
}
else
{
lean_object* x_58; 
x_58 = lean_ctor_get(x_1, 1);
lean_inc(x_58);
x_50 = x_58;
goto block_57;
}
block_6:
{
lean_object* x_4; lean_object* x_5; 
x_4 = lp_SubsetSum_PTime_mkBit;
x_5 = lean_alloc_ctor(1, 3, 0);
lean_ctor_set(x_5, 0, x_2);
lean_ctor_set(x_5, 1, x_3);
lean_ctor_set(x_5, 2, x_4);
return x_5;
}
block_17:
{
uint8_t x_10; 
lean_inc(x_8);
x_10 = lp_mathlib_instDecidableEqTree_decEq___redArg(x_7, x_9, x_8);
if (x_10 == 0)
{
lean_object* x_11; lean_object* x_12; lean_object* x_13; 
x_11 = lean_box(0);
x_12 = lp_SubsetSum_PTime_mkBit;
x_13 = lean_alloc_ctor(1, 3, 0);
lean_ctor_set(x_13, 0, x_11);
lean_ctor_set(x_13, 1, x_8);
lean_ctor_set(x_13, 2, x_12);
return x_13;
}
else
{
lean_object* x_14; lean_object* x_15; lean_object* x_16; 
x_14 = lean_box(0);
x_15 = lp_SubsetSum_PTime_mkBit;
x_16 = lean_alloc_ctor(1, 3, 0);
lean_ctor_set(x_16, 0, x_14);
lean_ctor_set(x_16, 1, x_15);
lean_ctor_set(x_16, 2, x_8);
return x_16;
}
}
block_31:
{
uint8_t x_21; 
lean_inc(x_18);
lean_inc_ref(x_7);
x_21 = lp_mathlib_instDecidableEqTree_decEq___redArg(x_7, x_20, x_18);
if (x_21 == 0)
{
if (lean_obj_tag(x_19) == 0)
{
x_8 = x_18;
x_9 = x_19;
goto block_17;
}
else
{
lean_object* x_22; 
x_22 = lean_ctor_get(x_19, 2);
lean_inc(x_22);
lean_dec_ref(x_19);
x_8 = x_18;
x_9 = x_22;
goto block_17;
}
}
else
{
lean_object* x_23; 
lean_dec_ref(x_7);
x_23 = lean_box(0);
if (lean_obj_tag(x_19) == 0)
{
lean_object* x_24; 
x_24 = lean_alloc_ctor(1, 3, 0);
lean_ctor_set(x_24, 0, x_23);
lean_ctor_set(x_24, 1, x_19);
lean_ctor_set(x_24, 2, x_18);
return x_24;
}
else
{
uint8_t x_25; 
x_25 = !lean_is_exclusive(x_19);
if (x_25 == 0)
{
lean_object* x_26; lean_object* x_27; lean_object* x_28; 
x_26 = lean_ctor_get(x_19, 2);
x_27 = lean_ctor_get(x_19, 1);
lean_dec(x_27);
x_28 = lean_ctor_get(x_19, 0);
lean_dec(x_28);
lean_ctor_set(x_19, 2, x_18);
lean_ctor_set(x_19, 1, x_26);
lean_ctor_set(x_19, 0, x_23);
return x_19;
}
else
{
lean_object* x_29; lean_object* x_30; 
x_29 = lean_ctor_get(x_19, 2);
lean_inc(x_29);
lean_dec(x_19);
x_30 = lean_alloc_ctor(1, 3, 0);
lean_ctor_set(x_30, 0, x_23);
lean_ctor_set(x_30, 1, x_29);
lean_ctor_set(x_30, 2, x_18);
return x_30;
}
}
}
}
block_41:
{
uint8_t x_34; 
lean_inc(x_32);
x_34 = lp_mathlib_instDecidableEqTree_decEq___redArg(x_7, x_33, x_32);
if (x_34 == 0)
{
lean_object* x_35; lean_object* x_36; lean_object* x_37; 
x_35 = lean_box(0);
x_36 = lp_SubsetSum_PTime_mkBit;
x_37 = lean_alloc_ctor(1, 3, 0);
lean_ctor_set(x_37, 0, x_35);
lean_ctor_set(x_37, 1, x_32);
lean_ctor_set(x_37, 2, x_36);
return x_37;
}
else
{
lean_object* x_38; lean_object* x_39; lean_object* x_40; 
x_38 = lean_box(0);
x_39 = lp_SubsetSum_PTime_mkBit;
x_40 = lean_alloc_ctor(1, 3, 0);
lean_ctor_set(x_40, 0, x_38);
lean_ctor_set(x_40, 1, x_39);
lean_ctor_set(x_40, 2, x_32);
return x_40;
}
}
block_49:
{
uint8_t x_45; 
lean_inc(x_42);
lean_inc_ref(x_7);
x_45 = lp_mathlib_instDecidableEqTree_decEq___redArg(x_7, x_44, x_42);
if (x_45 == 0)
{
lean_object* x_46; 
lean_dec(x_42);
lean_dec_ref(x_7);
x_46 = lean_box(0);
if (lean_obj_tag(x_43) == 0)
{
x_2 = x_46;
x_3 = x_43;
goto block_6;
}
else
{
lean_object* x_47; 
x_47 = lean_ctor_get(x_43, 2);
lean_inc(x_47);
lean_dec_ref(x_43);
x_2 = x_46;
x_3 = x_47;
goto block_6;
}
}
else
{
if (lean_obj_tag(x_43) == 0)
{
x_32 = x_42;
x_33 = x_43;
goto block_41;
}
else
{
lean_object* x_48; 
x_48 = lean_ctor_get(x_43, 2);
lean_inc(x_48);
lean_dec_ref(x_43);
x_32 = x_42;
x_33 = x_48;
goto block_41;
}
}
}
block_57:
{
lean_object* x_51; uint8_t x_52; 
x_51 = lean_box(0);
lean_inc_ref(x_7);
x_52 = lp_mathlib_instDecidableEqTree_decEq___redArg(x_7, x_50, x_51);
if (x_52 == 0)
{
if (lean_obj_tag(x_1) == 0)
{
x_42 = x_51;
x_43 = x_1;
x_44 = x_1;
goto block_49;
}
else
{
lean_object* x_53; 
x_53 = lean_ctor_get(x_1, 2);
lean_inc(x_53);
lean_dec_ref(x_1);
if (lean_obj_tag(x_53) == 0)
{
x_42 = x_51;
x_43 = x_53;
x_44 = x_53;
goto block_49;
}
else
{
lean_object* x_54; 
x_54 = lean_ctor_get(x_53, 1);
lean_inc(x_54);
x_42 = x_51;
x_43 = x_53;
x_44 = x_54;
goto block_49;
}
}
}
else
{
if (lean_obj_tag(x_1) == 0)
{
x_18 = x_51;
x_19 = x_1;
x_20 = x_1;
goto block_31;
}
else
{
lean_object* x_55; 
x_55 = lean_ctor_get(x_1, 2);
lean_inc(x_55);
lean_dec_ref(x_1);
if (lean_obj_tag(x_55) == 0)
{
x_18 = x_51;
x_19 = x_55;
x_20 = x_55;
goto block_31;
}
else
{
lean_object* x_56; 
x_56 = lean_ctor_get(x_55, 1);
lean_inc(x_56);
x_18 = x_51;
x_19 = x_55;
x_20 = x_56;
goto block_31;
}
}
}
}
}
}
LEAN_EXPORT lean_object* lp_SubsetSum_PTime_addTriple(lean_object* x_1) {
_start:
{
lean_object* x_2; lean_object* x_3; lean_object* x_4; lean_object* x_5; lean_object* x_10; lean_object* x_11; lean_object* x_12; lean_object* x_15; 
x_2 = lean_box(0);
if (lean_obj_tag(x_1) == 0)
{
x_15 = x_1;
goto block_21;
}
else
{
lean_object* x_22; 
x_22 = lean_ctor_get(x_1, 1);
lean_inc(x_22);
x_15 = x_22;
goto block_21;
}
block_9:
{
lean_object* x_6; lean_object* x_7; lean_object* x_8; 
x_6 = lp_SubsetSum_PTime_headOr(x_5);
x_7 = lean_alloc_ctor(1, 3, 0);
lean_ctor_set(x_7, 0, x_2);
lean_ctor_set(x_7, 1, x_4);
lean_ctor_set(x_7, 2, x_6);
x_8 = lean_alloc_ctor(1, 3, 0);
lean_ctor_set(x_8, 0, x_2);
lean_ctor_set(x_8, 1, x_3);
lean_ctor_set(x_8, 2, x_7);
return x_8;
}
block_14:
{
lean_object* x_13; 
x_13 = lp_SubsetSum_PTime_headOr(x_12);
x_3 = x_10;
x_4 = x_13;
x_5 = x_11;
goto block_9;
}
block_21:
{
if (lean_obj_tag(x_1) == 0)
{
x_10 = x_15;
x_11 = x_1;
x_12 = x_1;
goto block_14;
}
else
{
lean_object* x_16; 
x_16 = lean_ctor_get(x_1, 2);
lean_inc(x_16);
lean_dec_ref(x_1);
if (lean_obj_tag(x_16) == 0)
{
x_10 = x_15;
x_11 = x_16;
x_12 = x_16;
goto block_14;
}
else
{
lean_object* x_17; lean_object* x_18; lean_object* x_19; 
x_17 = lean_ctor_get(x_16, 1);
lean_inc(x_17);
x_18 = lean_ctor_get(x_16, 2);
lean_inc(x_18);
lean_dec_ref(x_16);
x_19 = lp_SubsetSum_PTime_headOr(x_17);
if (lean_obj_tag(x_18) == 0)
{
x_3 = x_15;
x_4 = x_19;
x_5 = x_18;
goto block_9;
}
else
{
lean_object* x_20; 
x_20 = lean_ctor_get(x_18, 1);
lean_inc(x_20);
lean_dec_ref(x_18);
x_3 = x_15;
x_4 = x_19;
x_5 = x_20;
goto block_9;
}
}
}
}
}
}
LEAN_EXPORT lean_object* lp_SubsetSum_PTime_addStepState(lean_object* x_1) {
_start:
{
lean_object* x_2; lean_object* x_3; lean_object* x_4; lean_object* x_5; lean_object* x_6; lean_object* x_7; lean_object* x_13; lean_object* x_14; lean_object* x_15; lean_object* x_16; lean_object* x_17; lean_object* x_20; lean_object* x_21; lean_object* x_22; lean_object* x_23; lean_object* x_24; lean_object* x_25; lean_object* x_29; lean_object* x_30; lean_object* x_31; lean_object* x_34; lean_object* x_41; 
x_2 = lean_box(0);
lean_inc(x_1);
x_20 = lp_SubsetSum_PTime_addTriple(x_1);
x_21 = lp_SubsetSum_PTime_addBits3(x_20);
x_41 = lean_ctor_get(x_21, 2);
lean_inc(x_41);
x_34 = x_41;
goto block_40;
block_12:
{
lean_object* x_8; lean_object* x_9; lean_object* x_10; lean_object* x_11; 
x_8 = lean_alloc_ctor(1, 3, 0);
lean_ctor_set(x_8, 0, x_2);
lean_ctor_set(x_8, 1, x_4);
lean_ctor_set(x_8, 2, x_7);
x_9 = lean_alloc_ctor(1, 3, 0);
lean_ctor_set(x_9, 0, x_2);
lean_ctor_set(x_9, 1, x_6);
lean_ctor_set(x_9, 2, x_8);
x_10 = lean_alloc_ctor(1, 3, 0);
lean_ctor_set(x_10, 0, x_2);
lean_ctor_set(x_10, 1, x_5);
lean_ctor_set(x_10, 2, x_9);
x_11 = lean_alloc_ctor(1, 3, 0);
lean_ctor_set(x_11, 0, x_2);
lean_ctor_set(x_11, 1, x_3);
lean_ctor_set(x_11, 2, x_10);
return x_11;
}
block_19:
{
if (lean_obj_tag(x_13) == 0)
{
x_3 = x_14;
x_4 = x_17;
x_5 = x_15;
x_6 = x_16;
x_7 = x_13;
goto block_12;
}
else
{
lean_object* x_18; 
x_18 = lean_ctor_get(x_13, 2);
lean_inc(x_18);
lean_dec_ref(x_13);
x_3 = x_14;
x_4 = x_17;
x_5 = x_15;
x_6 = x_16;
x_7 = x_18;
goto block_12;
}
}
block_28:
{
lean_object* x_26; lean_object* x_27; 
x_26 = lp_SubsetSum_PTime_tailOr(x_25);
x_27 = lean_ctor_get(x_21, 1);
lean_inc(x_27);
lean_dec(x_21);
x_13 = x_22;
x_14 = x_23;
x_15 = x_24;
x_16 = x_26;
x_17 = x_27;
goto block_19;
}
block_33:
{
lean_object* x_32; 
x_32 = lp_SubsetSum_PTime_tailOr(x_31);
lean_inc(x_30);
x_22 = x_30;
x_23 = x_29;
x_24 = x_32;
x_25 = x_30;
goto block_28;
}
block_40:
{
if (lean_obj_tag(x_1) == 0)
{
x_29 = x_34;
x_30 = x_1;
x_31 = x_1;
goto block_33;
}
else
{
lean_object* x_35; 
x_35 = lean_ctor_get(x_1, 2);
lean_inc(x_35);
lean_dec_ref(x_1);
if (lean_obj_tag(x_35) == 0)
{
x_29 = x_34;
x_30 = x_35;
x_31 = x_35;
goto block_33;
}
else
{
lean_object* x_36; lean_object* x_37; lean_object* x_38; 
x_36 = lean_ctor_get(x_35, 1);
lean_inc(x_36);
x_37 = lean_ctor_get(x_35, 2);
lean_inc(x_37);
lean_dec_ref(x_35);
x_38 = lp_SubsetSum_PTime_tailOr(x_36);
if (lean_obj_tag(x_37) == 0)
{
x_22 = x_37;
x_23 = x_34;
x_24 = x_38;
x_25 = x_37;
goto block_28;
}
else
{
lean_object* x_39; 
x_39 = lean_ctor_get(x_37, 1);
lean_inc(x_39);
x_22 = x_37;
x_23 = x_34;
x_24 = x_38;
x_25 = x_39;
goto block_28;
}
}
}
}
}
}
LEAN_EXPORT lean_object* lp_SubsetSum_PTime_addStep(lean_object* x_1) {
_start:
{
lean_object* x_2; lean_object* x_3; lean_object* x_4; lean_object* x_13; lean_object* x_14; lean_object* x_15; lean_object* x_24; 
x_2 = lean_alloc_closure((void*)(l_instDecidableEqPUnit___boxed), 2, 0);
if (lean_obj_tag(x_1) == 0)
{
x_24 = x_1;
goto block_33;
}
else
{
lean_object* x_34; 
x_34 = lean_ctor_get(x_1, 1);
lean_inc(x_34);
x_24 = x_34;
goto block_33;
}
block_12:
{
uint8_t x_5; 
lean_inc(x_3);
x_5 = lp_mathlib_instDecidableEqTree_decEq___redArg(x_2, x_4, x_3);
if (x_5 == 0)
{
lean_object* x_6; lean_object* x_7; lean_object* x_8; lean_object* x_9; 
lean_dec(x_3);
x_6 = lean_box(0);
x_7 = lp_SubsetSum_PTime_mkBit;
x_8 = lp_SubsetSum_PTime_addStepState(x_1);
x_9 = lean_alloc_ctor(1, 3, 0);
lean_ctor_set(x_9, 0, x_6);
lean_ctor_set(x_9, 1, x_7);
lean_ctor_set(x_9, 2, x_8);
return x_9;
}
else
{
lean_object* x_10; lean_object* x_11; 
x_10 = lean_box(0);
x_11 = lean_alloc_ctor(1, 3, 0);
lean_ctor_set(x_11, 0, x_10);
lean_ctor_set(x_11, 1, x_3);
lean_ctor_set(x_11, 2, x_1);
return x_11;
}
}
block_23:
{
uint8_t x_16; 
lean_inc(x_13);
lean_inc_ref(x_2);
x_16 = lp_mathlib_instDecidableEqTree_decEq___redArg(x_2, x_15, x_13);
if (x_16 == 0)
{
lean_object* x_17; lean_object* x_18; lean_object* x_19; lean_object* x_20; 
lean_dec(x_14);
lean_dec(x_13);
lean_dec_ref(x_2);
x_17 = lean_box(0);
x_18 = lp_SubsetSum_PTime_mkBit;
x_19 = lp_SubsetSum_PTime_addStepState(x_1);
x_20 = lean_alloc_ctor(1, 3, 0);
lean_ctor_set(x_20, 0, x_17);
lean_ctor_set(x_20, 1, x_18);
lean_ctor_set(x_20, 2, x_19);
return x_20;
}
else
{
if (lean_obj_tag(x_14) == 0)
{
x_3 = x_13;
x_4 = x_14;
goto block_12;
}
else
{
lean_object* x_21; 
x_21 = lean_ctor_get(x_14, 2);
lean_inc(x_21);
lean_dec_ref(x_14);
if (lean_obj_tag(x_21) == 0)
{
x_3 = x_13;
x_4 = x_21;
goto block_12;
}
else
{
lean_object* x_22; 
x_22 = lean_ctor_get(x_21, 1);
lean_inc(x_22);
lean_dec_ref(x_21);
x_3 = x_13;
x_4 = x_22;
goto block_12;
}
}
}
}
block_33:
{
lean_object* x_25; uint8_t x_26; 
x_25 = lean_box(0);
lean_inc_ref(x_2);
x_26 = lp_mathlib_instDecidableEqTree_decEq___redArg(x_2, x_24, x_25);
if (x_26 == 0)
{
lean_object* x_27; lean_object* x_28; lean_object* x_29; lean_object* x_30; 
lean_dec_ref(x_2);
x_27 = lean_box(0);
x_28 = lp_SubsetSum_PTime_mkBit;
x_29 = lp_SubsetSum_PTime_addStepState(x_1);
x_30 = lean_alloc_ctor(1, 3, 0);
lean_ctor_set(x_30, 0, x_27);
lean_ctor_set(x_30, 1, x_28);
lean_ctor_set(x_30, 2, x_29);
return x_30;
}
else
{
if (lean_obj_tag(x_1) == 0)
{
x_13 = x_25;
x_14 = x_1;
x_15 = x_1;
goto block_23;
}
else
{
lean_object* x_31; 
x_31 = lean_ctor_get(x_1, 2);
if (lean_obj_tag(x_31) == 0)
{
x_13 = x_25;
x_14 = x_31;
x_15 = x_31;
goto block_23;
}
else
{
lean_object* x_32; 
x_32 = lean_ctor_get(x_31, 1);
lean_inc(x_32);
lean_inc_ref(x_31);
x_13 = x_25;
x_14 = x_31;
x_15 = x_32;
goto block_23;
}
}
}
}
}
}
LEAN_EXPORT lean_object* lp_SubsetSum_PTime_encodeList___at___00PTime_encState_spec__0(lean_object* x_1) {
_start:
{
if (lean_obj_tag(x_1) == 0)
{
lean_object* x_2; 
x_2 = lean_box(0);
return x_2;
}
else
{
lean_object* x_3; lean_object* x_4; lean_object* x_5; uint8_t x_6; lean_object* x_7; lean_object* x_8; lean_object* x_9; 
x_3 = lean_ctor_get(x_1, 0);
x_4 = lean_ctor_get(x_1, 1);
x_5 = lean_box(0);
x_6 = lean_unbox(x_3);
x_7 = lp_SubsetSum_PTime_encodeBool(x_6);
x_8 = lp_SubsetSum_PTime_encodeList___at___00PTime_encState_spec__0(x_4);
x_9 = lean_alloc_ctor(1, 3, 0);
lean_ctor_set(x_9, 0, x_5);
lean_ctor_set(x_9, 1, x_7);
lean_ctor_set(x_9, 2, x_8);
return x_9;
}
}
}
LEAN_EXPORT lean_object* lp_SubsetSum_PTime_encodeList___at___00PTime_encState_spec__0___boxed(lean_object* x_1) {
_start:
{
lean_object* x_2; 
x_2 = lp_SubsetSum_PTime_encodeList___at___00PTime_encState_spec__0(x_1);
lean_dec(x_1);
return x_2;
}
}
LEAN_EXPORT lean_object* lp_SubsetSum_PTime_encState(uint8_t x_1, lean_object* x_2, lean_object* x_3, lean_object* x_4) {
_start:
{
lean_object* x_5; lean_object* x_6; lean_object* x_7; lean_object* x_8; lean_object* x_9; lean_object* x_10; lean_object* x_11; lean_object* x_12; 
x_5 = lean_box(0);
x_6 = lp_SubsetSum_PTime_encodeBool(x_1);
x_7 = lp_SubsetSum_PTime_encodeList___at___00PTime_encState_spec__0(x_2);
x_8 = lp_SubsetSum_PTime_encodeList___at___00PTime_encState_spec__0(x_3);
x_9 = lp_SubsetSum_PTime_encodeList___at___00PTime_encState_spec__0(x_4);
x_10 = lean_alloc_ctor(1, 3, 0);
lean_ctor_set(x_10, 0, x_5);
lean_ctor_set(x_10, 1, x_8);
lean_ctor_set(x_10, 2, x_9);
x_11 = lean_alloc_ctor(1, 3, 0);
lean_ctor_set(x_11, 0, x_5);
lean_ctor_set(x_11, 1, x_7);
lean_ctor_set(x_11, 2, x_10);
x_12 = lean_alloc_ctor(1, 3, 0);
lean_ctor_set(x_12, 0, x_5);
lean_ctor_set(x_12, 1, x_6);
lean_ctor_set(x_12, 2, x_11);
return x_12;
}
}
LEAN_EXPORT lean_object* lp_SubsetSum_PTime_encState___boxed(lean_object* x_1, lean_object* x_2, lean_object* x_3, lean_object* x_4) {
_start:
{
uint8_t x_5; lean_object* x_6; 
x_5 = lean_unbox(x_1);
x_6 = lp_SubsetSum_PTime_encState(x_5, x_2, x_3, x_4);
lean_dec(x_4);
lean_dec(x_3);
lean_dec(x_2);
return x_6;
}
}
LEAN_EXPORT lean_object* lp_SubsetSum_PTime_00_u03bcAdd(lean_object* x_1) {
_start:
{
lean_object* x_2; lean_object* x_3; lean_object* x_7; lean_object* x_8; lean_object* x_9; lean_object* x_15; lean_object* x_16; 
x_7 = lean_unsigned_to_nat(2u);
if (lean_obj_tag(x_1) == 0)
{
x_15 = x_1;
x_16 = x_1;
goto block_18;
}
else
{
lean_object* x_19; 
x_19 = lean_ctor_get(x_1, 2);
if (lean_obj_tag(x_19) == 0)
{
x_15 = x_19;
x_16 = x_19;
goto block_18;
}
else
{
lean_object* x_20; lean_object* x_21; lean_object* x_22; 
x_20 = lean_ctor_get(x_19, 1);
x_21 = lean_ctor_get(x_19, 2);
x_22 = lp_mathlib_Tree_numNodes___redArg(x_20);
if (lean_obj_tag(x_21) == 0)
{
x_8 = x_22;
x_9 = x_21;
goto block_14;
}
else
{
lean_object* x_23; 
x_23 = lean_ctor_get(x_21, 1);
x_8 = x_22;
x_9 = x_23;
goto block_14;
}
}
}
block_6:
{
lean_object* x_4; lean_object* x_5; 
x_4 = lp_mathlib_Tree_numNodes___redArg(x_3);
x_5 = lean_nat_add(x_2, x_4);
lean_dec(x_4);
lean_dec(x_2);
return x_5;
}
block_14:
{
lean_object* x_10; lean_object* x_11; lean_object* x_12; 
x_10 = lp_mathlib_Tree_numNodes___redArg(x_9);
x_11 = lean_nat_add(x_8, x_10);
lean_dec(x_10);
lean_dec(x_8);
x_12 = lean_nat_mul(x_7, x_11);
lean_dec(x_11);
if (lean_obj_tag(x_1) == 0)
{
x_2 = x_12;
x_3 = x_1;
goto block_6;
}
else
{
lean_object* x_13; 
x_13 = lean_ctor_get(x_1, 1);
x_2 = x_12;
x_3 = x_13;
goto block_6;
}
}
block_18:
{
lean_object* x_17; 
x_17 = lp_mathlib_Tree_numNodes___redArg(x_16);
x_8 = x_17;
x_9 = x_15;
goto block_14;
}
}
}
LEAN_EXPORT lean_object* lp_SubsetSum_PTime_00_u03bcAdd___boxed(lean_object* x_1) {
_start:
{
lean_object* x_2; 
x_2 = lp_SubsetSum_PTime_00_u03bcAdd(x_1);
lean_dec(x_1);
return x_2;
}
}
LEAN_EXPORT lean_object* lp_SubsetSum___private_PTime_NatAdd_0__PTime_treeLeft_match__1_splitter___redArg(lean_object* x_1, lean_object* x_2, lean_object* x_3) {
_start:
{
if (lean_obj_tag(x_1) == 0)
{
lean_object* x_4; lean_object* x_5; 
lean_dec(x_3);
x_4 = lean_box(0);
x_5 = lean_apply_1(x_2, x_4);
return x_5;
}
else
{
lean_object* x_6; lean_object* x_7; lean_object* x_8; lean_object* x_9; 
lean_dec(x_2);
x_6 = lean_ctor_get(x_1, 0);
lean_inc(x_6);
x_7 = lean_ctor_get(x_1, 1);
lean_inc(x_7);
x_8 = lean_ctor_get(x_1, 2);
lean_inc(x_8);
lean_dec_ref(x_1);
x_9 = lean_apply_3(x_3, x_6, x_7, x_8);
return x_9;
}
}
}
LEAN_EXPORT lean_object* lp_SubsetSum___private_PTime_NatAdd_0__PTime_treeLeft_match__1_splitter(lean_object* x_1, lean_object* x_2, lean_object* x_3, lean_object* x_4) {
_start:
{
lean_object* x_5; 
x_5 = lp_SubsetSum___private_PTime_NatAdd_0__PTime_treeLeft_match__1_splitter___redArg(x_2, x_3, x_4);
return x_5;
}
}
LEAN_EXPORT lean_object* lp_SubsetSum_PTime_addLoopAux(lean_object* x_1, lean_object* x_2) {
_start:
{
lean_object* x_3; uint8_t x_4; 
x_3 = lean_unsigned_to_nat(0u);
x_4 = lean_nat_dec_eq(x_1, x_3);
if (x_4 == 1)
{
lean_dec(x_1);
return x_2;
}
else
{
lean_object* x_5; lean_object* x_6; lean_object* x_10; lean_object* x_11; lean_object* x_12; lean_object* x_15; lean_object* x_16; lean_object* x_22; 
x_5 = lean_unsigned_to_nat(1u);
x_6 = lean_nat_sub(x_1, x_5);
lean_dec(x_1);
x_10 = lean_alloc_closure((void*)(l_instDecidableEqPUnit___boxed), 2, 0);
if (lean_obj_tag(x_2) == 0)
{
x_22 = x_2;
goto block_27;
}
else
{
lean_object* x_28; 
x_28 = lean_ctor_get(x_2, 1);
lean_inc(x_28);
x_22 = x_28;
goto block_27;
}
block_9:
{
lean_object* x_7; 
x_7 = lp_SubsetSum_PTime_addStepState(x_2);
x_1 = x_6;
x_2 = x_7;
goto _start;
}
block_14:
{
uint8_t x_13; 
x_13 = lp_mathlib_instDecidableEqTree_decEq___redArg(x_10, x_12, x_11);
if (x_13 == 0)
{
goto block_9;
}
else
{
lean_dec(x_6);
return x_2;
}
}
block_21:
{
uint8_t x_17; 
lean_inc(x_15);
lean_inc_ref(x_10);
x_17 = lp_mathlib_instDecidableEqTree_decEq___redArg(x_10, x_16, x_15);
if (x_17 == 0)
{
lean_dec(x_15);
lean_dec_ref(x_10);
goto block_9;
}
else
{
if (lean_obj_tag(x_2) == 0)
{
x_11 = x_15;
x_12 = x_2;
goto block_14;
}
else
{
lean_object* x_18; 
x_18 = lean_ctor_get(x_2, 2);
if (lean_obj_tag(x_18) == 0)
{
x_11 = x_15;
x_12 = x_18;
goto block_14;
}
else
{
lean_object* x_19; 
x_19 = lean_ctor_get(x_18, 2);
if (lean_obj_tag(x_19) == 0)
{
x_11 = x_15;
x_12 = x_19;
goto block_14;
}
else
{
lean_object* x_20; 
x_20 = lean_ctor_get(x_19, 1);
lean_inc(x_20);
x_11 = x_15;
x_12 = x_20;
goto block_14;
}
}
}
}
}
block_27:
{
lean_object* x_23; uint8_t x_24; 
x_23 = lean_box(0);
lean_inc_ref(x_10);
x_24 = lp_mathlib_instDecidableEqTree_decEq___redArg(x_10, x_22, x_23);
if (x_24 == 0)
{
lean_dec_ref(x_10);
goto block_9;
}
else
{
if (lean_obj_tag(x_2) == 0)
{
x_15 = x_23;
x_16 = x_2;
goto block_21;
}
else
{
lean_object* x_25; 
x_25 = lean_ctor_get(x_2, 2);
if (lean_obj_tag(x_25) == 0)
{
x_15 = x_23;
x_16 = x_25;
goto block_21;
}
else
{
lean_object* x_26; 
x_26 = lean_ctor_get(x_25, 1);
lean_inc(x_26);
x_15 = x_23;
x_16 = x_26;
goto block_21;
}
}
}
}
}
}
}
LEAN_EXPORT lean_object* lp_SubsetSum_PTime_addLoopT(lean_object* x_1) {
_start:
{
lean_object* x_2; lean_object* x_3; lean_object* x_4; lean_object* x_5; 
x_2 = lp_SubsetSum_PTime_00_u03bcAdd(x_1);
x_3 = lean_unsigned_to_nat(1u);
x_4 = lean_nat_add(x_2, x_3);
lean_dec(x_2);
x_5 = lp_SubsetSum_PTime_addLoopAux(x_4, x_1);
return x_5;
}
}
LEAN_EXPORT lean_object* lp_SubsetSum___private_PTime_NatAdd_0__PTime_addLoopAux_match__1_splitter___redArg(lean_object* x_1, lean_object* x_2, lean_object* x_3, lean_object* x_4) {
_start:
{
lean_object* x_5; uint8_t x_6; 
x_5 = lean_unsigned_to_nat(0u);
x_6 = lean_nat_dec_eq(x_1, x_5);
if (x_6 == 1)
{
lean_object* x_7; 
lean_dec(x_4);
x_7 = lean_apply_1(x_3, x_2);
return x_7;
}
else
{
lean_object* x_8; lean_object* x_9; lean_object* x_10; 
lean_dec(x_3);
x_8 = lean_unsigned_to_nat(1u);
x_9 = lean_nat_sub(x_1, x_8);
x_10 = lean_apply_2(x_4, x_9, x_2);
return x_10;
}
}
}
LEAN_EXPORT lean_object* lp_SubsetSum___private_PTime_NatAdd_0__PTime_addLoopAux_match__1_splitter___redArg___boxed(lean_object* x_1, lean_object* x_2, lean_object* x_3, lean_object* x_4) {
_start:
{
lean_object* x_5; 
x_5 = lp_SubsetSum___private_PTime_NatAdd_0__PTime_addLoopAux_match__1_splitter___redArg(x_1, x_2, x_3, x_4);
lean_dec(x_1);
return x_5;
}
}
LEAN_EXPORT lean_object* lp_SubsetSum___private_PTime_NatAdd_0__PTime_addLoopAux_match__1_splitter(lean_object* x_1, lean_object* x_2, lean_object* x_3, lean_object* x_4, lean_object* x_5) {
_start:
{
lean_object* x_6; 
x_6 = lp_SubsetSum___private_PTime_NatAdd_0__PTime_addLoopAux_match__1_splitter___redArg(x_2, x_3, x_4, x_5);
return x_6;
}
}
LEAN_EXPORT lean_object* lp_SubsetSum___private_PTime_NatAdd_0__PTime_addLoopAux_match__1_splitter___boxed(lean_object* x_1, lean_object* x_2, lean_object* x_3, lean_object* x_4, lean_object* x_5) {
_start:
{
lean_object* x_6; 
x_6 = lp_SubsetSum___private_PTime_NatAdd_0__PTime_addLoopAux_match__1_splitter(x_1, x_2, x_3, x_4, x_5);
lean_dec(x_2);
return x_6;
}
}
LEAN_EXPORT lean_object* lp_SubsetSum_PTime_reverseT(lean_object* x_1) {
_start:
{
lean_object* x_2; lean_object* x_3; lean_object* x_4; lean_object* x_5; 
x_2 = lean_box(0);
x_3 = lean_box(0);
x_4 = lean_alloc_ctor(1, 3, 0);
lean_ctor_set(x_4, 0, x_2);
lean_ctor_set(x_4, 1, x_1);
lean_ctor_set(x_4, 2, x_3);
x_5 = lp_SubsetSum_PTime_revAppendT(x_4);
return x_5;
}
}
LEAN_EXPORT lean_object* lp_SubsetSum_PTime_addT(lean_object* x_1) {
_start:
{
lean_object* x_2; lean_object* x_9; lean_object* x_10; lean_object* x_11; lean_object* x_12; lean_object* x_19; 
x_9 = lean_box(0);
x_10 = lean_box(0);
if (lean_obj_tag(x_1) == 0)
{
x_19 = x_1;
goto block_21;
}
else
{
lean_object* x_22; 
x_22 = lean_ctor_get(x_1, 1);
lean_inc(x_22);
x_19 = x_22;
goto block_21;
}
block_8:
{
if (lean_obj_tag(x_2) == 0)
{
lean_object* x_3; 
x_3 = lp_SubsetSum_PTime_reverseT(x_2);
return x_3;
}
else
{
lean_object* x_4; 
x_4 = lean_ctor_get(x_2, 2);
lean_inc(x_4);
lean_dec_ref(x_2);
if (lean_obj_tag(x_4) == 0)
{
lean_object* x_5; 
x_5 = lp_SubsetSum_PTime_reverseT(x_4);
return x_5;
}
else
{
lean_object* x_6; lean_object* x_7; 
x_6 = lean_ctor_get(x_4, 2);
lean_inc(x_6);
lean_dec_ref(x_4);
x_7 = lp_SubsetSum_PTime_reverseT(x_6);
return x_7;
}
}
}
block_18:
{
lean_object* x_13; lean_object* x_14; lean_object* x_15; lean_object* x_16; 
x_13 = lean_alloc_ctor(1, 3, 0);
lean_ctor_set(x_13, 0, x_9);
lean_ctor_set(x_13, 1, x_12);
lean_ctor_set(x_13, 2, x_10);
x_14 = lean_alloc_ctor(1, 3, 0);
lean_ctor_set(x_14, 0, x_9);
lean_ctor_set(x_14, 1, x_11);
lean_ctor_set(x_14, 2, x_13);
x_15 = lean_alloc_ctor(1, 3, 0);
lean_ctor_set(x_15, 0, x_9);
lean_ctor_set(x_15, 1, x_10);
lean_ctor_set(x_15, 2, x_14);
x_16 = lp_SubsetSum_PTime_addLoopT(x_15);
if (lean_obj_tag(x_16) == 0)
{
x_2 = x_16;
goto block_8;
}
else
{
lean_object* x_17; 
x_17 = lean_ctor_get(x_16, 2);
lean_inc(x_17);
lean_dec_ref(x_16);
x_2 = x_17;
goto block_8;
}
}
block_21:
{
if (lean_obj_tag(x_1) == 0)
{
x_11 = x_19;
x_12 = x_1;
goto block_18;
}
else
{
lean_object* x_20; 
x_20 = lean_ctor_get(x_1, 2);
lean_inc(x_20);
lean_dec_ref(x_1);
x_11 = x_19;
x_12 = x_20;
goto block_18;
}
}
}
}
lean_object* initialize_Init(uint8_t builtin);
lean_object* initialize_SubsetSum_PTime_NatBits(uint8_t builtin);
lean_object* initialize_SubsetSum_PTime_Fix(uint8_t builtin);
lean_object* initialize_SubsetSum_PTime_List(uint8_t builtin);
static bool _G_initialized = false;
LEAN_EXPORT lean_object* initialize_SubsetSum_PTime_NatAdd(uint8_t builtin) {
lean_object * res;
if (_G_initialized) return lean_io_result_mk_ok(lean_box(0));
_G_initialized = true;
res = initialize_Init(builtin);
if (lean_io_result_is_error(res)) return res;
lean_dec_ref(res);
res = initialize_SubsetSum_PTime_NatBits(builtin);
if (lean_io_result_is_error(res)) return res;
lean_dec_ref(res);
res = initialize_SubsetSum_PTime_Fix(builtin);
if (lean_io_result_is_error(res)) return res;
lean_dec_ref(res);
res = initialize_SubsetSum_PTime_List(builtin);
if (lean_io_result_is_error(res)) return res;
lean_dec_ref(res);
lp_SubsetSum_PTime_mkBit___closed__0 = _init_lp_SubsetSum_PTime_mkBit___closed__0();
lean_mark_persistent(lp_SubsetSum_PTime_mkBit___closed__0);
lp_SubsetSum_PTime_mkBit = _init_lp_SubsetSum_PTime_mkBit();
lean_mark_persistent(lp_SubsetSum_PTime_mkBit);
return lean_io_result_mk_ok(lean_box(0));
}
#ifdef __cplusplus
}
#endif
