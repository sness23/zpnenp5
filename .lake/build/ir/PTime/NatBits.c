// Lean compiler output
// Module: PTime.NatBits
// Imports: public import Init public import PTime.Encode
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
lean_object* l_Bool_toNat(uint8_t);
lean_object* lean_nat_shiftr(lean_object*, lean_object*);
LEAN_EXPORT lean_object* lp_SubsetSum_PTime_ofBits___boxed(lean_object*);
LEAN_EXPORT lean_object* lp_SubsetSum___private_PTime_NatBits_0__PTime_bitsAdd_match__1_splitter___redArg(uint8_t, lean_object*, lean_object*, lean_object*, lean_object*, lean_object*, lean_object*);
LEAN_EXPORT lean_object* lp_SubsetSum___private_PTime_NatBits_0__PTime_natBits_match__1_splitter(lean_object*, lean_object*, lean_object*, lean_object*);
LEAN_EXPORT lean_object* lp_SubsetSum_PTime_bitsAdd(uint8_t, lean_object*, lean_object*);
LEAN_EXPORT lean_object* lp_SubsetSum___private_PTime_NatBits_0__PTime_bitsAdd_match__1_splitter(lean_object*, uint8_t, lean_object*, lean_object*, lean_object*, lean_object*, lean_object*, lean_object*);
LEAN_EXPORT lean_object* lp_SubsetSum_PTime_natBits(lean_object*);
LEAN_EXPORT lean_object* lp_SubsetSum___private_PTime_NatBits_0__PTime_natBits_match__1_splitter___redArg___boxed(lean_object*, lean_object*, lean_object*);
LEAN_EXPORT lean_object* lp_SubsetSum___private_PTime_NatBits_0__PTime_natBits_match__1_splitter___boxed(lean_object*, lean_object*, lean_object*, lean_object*);
LEAN_EXPORT lean_object* lp_SubsetSum___private_PTime_NatBits_0__PTime_ofBits_match__1_splitter___redArg(lean_object*, lean_object*, lean_object*);
LEAN_EXPORT lean_object* lp_SubsetSum___private_PTime_NatBits_0__PTime_ofBits_match__1_splitter(lean_object*, lean_object*, lean_object*, lean_object*);
LEAN_EXPORT lean_object* lp_SubsetSum___private_PTime_NatBits_0__PTime_bitsAdd_match__1_splitter___redArg___boxed(lean_object*, lean_object*, lean_object*, lean_object*, lean_object*, lean_object*, lean_object*);
uint8_t lean_nat_dec_eq(lean_object*, lean_object*);
LEAN_EXPORT lean_object* lp_SubsetSum___private_PTime_NatBits_0__PTime_bitsAdd_match__1_splitter___boxed(lean_object*, lean_object*, lean_object*, lean_object*, lean_object*, lean_object*, lean_object*, lean_object*);
lean_object* lean_nat_mod(lean_object*, lean_object*);
LEAN_EXPORT lean_object* lp_SubsetSum_PTime_bitsAdd___boxed(lean_object*, lean_object*, lean_object*);
lean_object* lean_nat_sub(lean_object*, lean_object*);
lean_object* lean_nat_mul(lean_object*, lean_object*);
LEAN_EXPORT lean_object* lp_SubsetSum___private_PTime_NatBits_0__PTime_natBits_match__1_splitter___redArg(lean_object*, lean_object*, lean_object*);
LEAN_EXPORT lean_object* lp_SubsetSum_PTime_ofBits(lean_object*);
LEAN_EXPORT lean_object* lp_SubsetSum_PTime_natBits___boxed(lean_object*);
lean_object* lean_nat_add(lean_object*, lean_object*);
LEAN_EXPORT lean_object* lp_SubsetSum_PTime_natBits(lean_object* x_1) {
_start:
{
lean_object* x_2; uint8_t x_3; 
x_2 = lean_unsigned_to_nat(0u);
x_3 = lean_nat_dec_eq(x_1, x_2);
if (x_3 == 1)
{
lean_object* x_4; 
x_4 = lean_box(0);
return x_4;
}
else
{
lean_object* x_5; lean_object* x_6; lean_object* x_7; lean_object* x_8; lean_object* x_9; uint8_t x_10; lean_object* x_11; lean_object* x_12; lean_object* x_13; lean_object* x_14; 
x_5 = lean_unsigned_to_nat(1u);
x_6 = lean_nat_sub(x_1, x_5);
x_7 = lean_nat_add(x_6, x_5);
lean_dec(x_6);
x_8 = lean_unsigned_to_nat(2u);
x_9 = lean_nat_mod(x_7, x_8);
x_10 = lean_nat_dec_eq(x_9, x_5);
lean_dec(x_9);
x_11 = lean_nat_shiftr(x_7, x_5);
lean_dec(x_7);
x_12 = lp_SubsetSum_PTime_natBits(x_11);
lean_dec(x_11);
x_13 = lean_box(x_10);
x_14 = lean_alloc_ctor(1, 2, 0);
lean_ctor_set(x_14, 0, x_13);
lean_ctor_set(x_14, 1, x_12);
return x_14;
}
}
}
LEAN_EXPORT lean_object* lp_SubsetSum_PTime_natBits___boxed(lean_object* x_1) {
_start:
{
lean_object* x_2; 
x_2 = lp_SubsetSum_PTime_natBits(x_1);
lean_dec(x_1);
return x_2;
}
}
LEAN_EXPORT lean_object* lp_SubsetSum___private_PTime_NatBits_0__PTime_natBits_match__1_splitter___redArg(lean_object* x_1, lean_object* x_2, lean_object* x_3) {
_start:
{
lean_object* x_4; uint8_t x_5; 
x_4 = lean_unsigned_to_nat(0u);
x_5 = lean_nat_dec_eq(x_1, x_4);
if (x_5 == 1)
{
lean_object* x_6; lean_object* x_7; 
lean_dec(x_3);
x_6 = lean_box(0);
x_7 = lean_apply_1(x_2, x_6);
return x_7;
}
else
{
lean_object* x_8; lean_object* x_9; lean_object* x_10; 
lean_dec(x_2);
x_8 = lean_unsigned_to_nat(1u);
x_9 = lean_nat_sub(x_1, x_8);
x_10 = lean_apply_1(x_3, x_9);
return x_10;
}
}
}
LEAN_EXPORT lean_object* lp_SubsetSum___private_PTime_NatBits_0__PTime_natBits_match__1_splitter___redArg___boxed(lean_object* x_1, lean_object* x_2, lean_object* x_3) {
_start:
{
lean_object* x_4; 
x_4 = lp_SubsetSum___private_PTime_NatBits_0__PTime_natBits_match__1_splitter___redArg(x_1, x_2, x_3);
lean_dec(x_1);
return x_4;
}
}
LEAN_EXPORT lean_object* lp_SubsetSum___private_PTime_NatBits_0__PTime_natBits_match__1_splitter(lean_object* x_1, lean_object* x_2, lean_object* x_3, lean_object* x_4) {
_start:
{
lean_object* x_5; 
x_5 = lp_SubsetSum___private_PTime_NatBits_0__PTime_natBits_match__1_splitter___redArg(x_2, x_3, x_4);
return x_5;
}
}
LEAN_EXPORT lean_object* lp_SubsetSum___private_PTime_NatBits_0__PTime_natBits_match__1_splitter___boxed(lean_object* x_1, lean_object* x_2, lean_object* x_3, lean_object* x_4) {
_start:
{
lean_object* x_5; 
x_5 = lp_SubsetSum___private_PTime_NatBits_0__PTime_natBits_match__1_splitter(x_1, x_2, x_3, x_4);
lean_dec(x_2);
return x_5;
}
}
LEAN_EXPORT lean_object* lp_SubsetSum_PTime_ofBits(lean_object* x_1) {
_start:
{
if (lean_obj_tag(x_1) == 0)
{
lean_object* x_2; 
x_2 = lean_unsigned_to_nat(0u);
return x_2;
}
else
{
lean_object* x_3; lean_object* x_4; uint8_t x_5; lean_object* x_6; lean_object* x_7; lean_object* x_8; lean_object* x_9; lean_object* x_10; 
x_3 = lean_ctor_get(x_1, 0);
x_4 = lean_ctor_get(x_1, 1);
x_5 = lean_unbox(x_3);
x_6 = l_Bool_toNat(x_5);
x_7 = lean_unsigned_to_nat(2u);
x_8 = lp_SubsetSum_PTime_ofBits(x_4);
x_9 = lean_nat_mul(x_7, x_8);
lean_dec(x_8);
x_10 = lean_nat_add(x_6, x_9);
lean_dec(x_9);
lean_dec(x_6);
return x_10;
}
}
}
LEAN_EXPORT lean_object* lp_SubsetSum_PTime_ofBits___boxed(lean_object* x_1) {
_start:
{
lean_object* x_2; 
x_2 = lp_SubsetSum_PTime_ofBits(x_1);
lean_dec(x_1);
return x_2;
}
}
LEAN_EXPORT lean_object* lp_SubsetSum___private_PTime_NatBits_0__PTime_ofBits_match__1_splitter___redArg(lean_object* x_1, lean_object* x_2, lean_object* x_3) {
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
lean_object* x_6; lean_object* x_7; lean_object* x_8; 
lean_dec(x_2);
x_6 = lean_ctor_get(x_1, 0);
lean_inc(x_6);
x_7 = lean_ctor_get(x_1, 1);
lean_inc(x_7);
lean_dec_ref(x_1);
x_8 = lean_apply_2(x_3, x_6, x_7);
return x_8;
}
}
}
LEAN_EXPORT lean_object* lp_SubsetSum___private_PTime_NatBits_0__PTime_ofBits_match__1_splitter(lean_object* x_1, lean_object* x_2, lean_object* x_3, lean_object* x_4) {
_start:
{
lean_object* x_5; 
x_5 = lp_SubsetSum___private_PTime_NatBits_0__PTime_ofBits_match__1_splitter___redArg(x_2, x_3, x_4);
return x_5;
}
}
LEAN_EXPORT lean_object* lp_SubsetSum_PTime_bitsAdd(uint8_t x_1, lean_object* x_2, lean_object* x_3) {
_start:
{
if (lean_obj_tag(x_2) == 0)
{
if (lean_obj_tag(x_3) == 0)
{
if (x_1 == 0)
{
return x_3;
}
else
{
lean_object* x_4; lean_object* x_5; 
x_4 = lean_box(x_1);
x_5 = lean_alloc_ctor(1, 2, 0);
lean_ctor_set(x_5, 0, x_4);
lean_ctor_set(x_5, 1, x_3);
return x_5;
}
}
else
{
lean_object* x_6; lean_object* x_7; lean_object* x_8; uint8_t x_9; uint8_t x_10; uint8_t x_15; 
x_6 = lean_ctor_get(x_3, 0);
lean_inc(x_6);
x_7 = lean_ctor_get(x_3, 1);
lean_inc(x_7);
if (lean_is_exclusive(x_3)) {
 lean_ctor_release(x_3, 0);
 lean_ctor_release(x_3, 1);
 x_8 = x_3;
} else {
 lean_dec_ref(x_3);
 x_8 = lean_box(0);
}
if (x_1 == 0)
{
uint8_t x_22; 
x_22 = lean_unbox(x_6);
if (x_22 == 0)
{
goto block_21;
}
else
{
goto block_19;
}
}
else
{
uint8_t x_23; 
x_23 = lean_unbox(x_6);
if (x_23 == 0)
{
goto block_19;
}
else
{
goto block_21;
}
}
block_14:
{
lean_object* x_11; lean_object* x_12; lean_object* x_13; 
x_11 = lp_SubsetSum_PTime_bitsAdd(x_10, x_2, x_7);
x_12 = lean_box(x_9);
if (lean_is_scalar(x_8)) {
 x_13 = lean_alloc_ctor(1, 2, 0);
} else {
 x_13 = x_8;
}
lean_ctor_set(x_13, 0, x_12);
lean_ctor_set(x_13, 1, x_11);
return x_13;
}
block_17:
{
if (x_1 == 0)
{
lean_dec(x_6);
x_9 = x_15;
x_10 = x_1;
goto block_14;
}
else
{
uint8_t x_16; 
x_16 = lean_unbox(x_6);
lean_dec(x_6);
x_9 = x_15;
x_10 = x_16;
goto block_14;
}
}
block_19:
{
uint8_t x_18; 
x_18 = 1;
x_15 = x_18;
goto block_17;
}
block_21:
{
uint8_t x_20; 
x_20 = 0;
x_15 = x_20;
goto block_17;
}
}
}
else
{
lean_object* x_24; lean_object* x_25; lean_object* x_26; uint8_t x_27; uint8_t x_28; uint8_t x_33; 
x_24 = lean_ctor_get(x_2, 0);
lean_inc(x_24);
x_25 = lean_ctor_get(x_2, 1);
lean_inc(x_25);
if (lean_is_exclusive(x_2)) {
 lean_ctor_release(x_2, 0);
 lean_ctor_release(x_2, 1);
 x_26 = x_2;
} else {
 lean_dec_ref(x_2);
 x_26 = lean_box(0);
}
if (lean_obj_tag(x_3) == 0)
{
if (x_1 == 0)
{
uint8_t x_40; 
x_40 = lean_unbox(x_24);
if (x_40 == 0)
{
goto block_39;
}
else
{
goto block_37;
}
}
else
{
uint8_t x_41; 
x_41 = lean_unbox(x_24);
if (x_41 == 0)
{
goto block_37;
}
else
{
goto block_39;
}
}
}
else
{
lean_object* x_42; lean_object* x_43; lean_object* x_44; uint8_t x_45; uint8_t x_46; uint8_t x_51; uint8_t x_56; uint8_t x_67; 
lean_dec(x_26);
x_42 = lean_ctor_get(x_3, 0);
lean_inc(x_42);
x_43 = lean_ctor_get(x_3, 1);
lean_inc(x_43);
if (lean_is_exclusive(x_3)) {
 lean_ctor_release(x_3, 0);
 lean_ctor_release(x_3, 1);
 x_44 = x_3;
} else {
 lean_dec_ref(x_3);
 x_44 = lean_box(0);
}
x_67 = lean_unbox(x_24);
if (x_67 == 0)
{
uint8_t x_68; 
x_68 = lean_unbox(x_42);
if (x_68 == 0)
{
goto block_66;
}
else
{
goto block_65;
}
}
else
{
uint8_t x_69; 
x_69 = lean_unbox(x_42);
if (x_69 == 0)
{
goto block_65;
}
else
{
goto block_66;
}
}
block_50:
{
lean_object* x_47; lean_object* x_48; lean_object* x_49; 
x_47 = lp_SubsetSum_PTime_bitsAdd(x_46, x_25, x_43);
x_48 = lean_box(x_45);
if (lean_is_scalar(x_44)) {
 x_49 = lean_alloc_ctor(1, 2, 0);
} else {
 x_49 = x_44;
}
lean_ctor_set(x_49, 0, x_48);
lean_ctor_set(x_49, 1, x_47);
return x_49;
}
block_55:
{
uint8_t x_52; 
x_52 = lean_unbox(x_24);
lean_dec(x_24);
if (x_52 == 0)
{
uint8_t x_53; 
x_53 = lean_unbox(x_42);
if (x_53 == 0)
{
uint8_t x_54; 
x_54 = lean_unbox(x_42);
lean_dec(x_42);
x_45 = x_51;
x_46 = x_54;
goto block_50;
}
else
{
lean_dec(x_42);
x_45 = x_51;
x_46 = x_1;
goto block_50;
}
}
else
{
lean_dec(x_42);
x_45 = x_51;
x_46 = x_1;
goto block_50;
}
}
block_60:
{
uint8_t x_57; 
x_57 = lean_unbox(x_24);
if (x_57 == 0)
{
x_51 = x_56;
goto block_55;
}
else
{
uint8_t x_58; 
x_58 = lean_unbox(x_42);
if (x_58 == 0)
{
x_51 = x_56;
goto block_55;
}
else
{
uint8_t x_59; 
lean_dec(x_24);
x_59 = lean_unbox(x_42);
lean_dec(x_42);
x_45 = x_56;
x_46 = x_59;
goto block_50;
}
}
}
block_62:
{
uint8_t x_61; 
x_61 = 1;
x_56 = x_61;
goto block_60;
}
block_64:
{
uint8_t x_63; 
x_63 = 0;
x_56 = x_63;
goto block_60;
}
block_65:
{
if (x_1 == 0)
{
goto block_62;
}
else
{
goto block_64;
}
}
block_66:
{
if (x_1 == 0)
{
goto block_64;
}
else
{
goto block_62;
}
}
}
block_32:
{
lean_object* x_29; lean_object* x_30; lean_object* x_31; 
x_29 = lp_SubsetSum_PTime_bitsAdd(x_28, x_25, x_3);
x_30 = lean_box(x_27);
if (lean_is_scalar(x_26)) {
 x_31 = lean_alloc_ctor(1, 2, 0);
} else {
 x_31 = x_26;
}
lean_ctor_set(x_31, 0, x_30);
lean_ctor_set(x_31, 1, x_29);
return x_31;
}
block_35:
{
if (x_1 == 0)
{
lean_dec(x_24);
x_27 = x_33;
x_28 = x_1;
goto block_32;
}
else
{
uint8_t x_34; 
x_34 = lean_unbox(x_24);
lean_dec(x_24);
x_27 = x_33;
x_28 = x_34;
goto block_32;
}
}
block_37:
{
uint8_t x_36; 
x_36 = 1;
x_33 = x_36;
goto block_35;
}
block_39:
{
uint8_t x_38; 
x_38 = 0;
x_33 = x_38;
goto block_35;
}
}
}
}
LEAN_EXPORT lean_object* lp_SubsetSum_PTime_bitsAdd___boxed(lean_object* x_1, lean_object* x_2, lean_object* x_3) {
_start:
{
uint8_t x_4; lean_object* x_5; 
x_4 = lean_unbox(x_1);
x_5 = lp_SubsetSum_PTime_bitsAdd(x_4, x_2, x_3);
return x_5;
}
}
LEAN_EXPORT lean_object* lp_SubsetSum___private_PTime_NatBits_0__PTime_bitsAdd_match__1_splitter___redArg(uint8_t x_1, lean_object* x_2, lean_object* x_3, lean_object* x_4, lean_object* x_5, lean_object* x_6, lean_object* x_7) {
_start:
{
if (lean_obj_tag(x_2) == 0)
{
lean_dec(x_7);
lean_dec(x_6);
if (lean_obj_tag(x_3) == 0)
{
lean_object* x_8; lean_object* x_9; 
lean_dec(x_5);
x_8 = lean_box(x_1);
x_9 = lean_apply_1(x_4, x_8);
return x_9;
}
else
{
lean_object* x_10; lean_object* x_11; lean_object* x_12; lean_object* x_13; 
lean_dec(x_4);
x_10 = lean_ctor_get(x_3, 0);
lean_inc(x_10);
x_11 = lean_ctor_get(x_3, 1);
lean_inc(x_11);
lean_dec_ref(x_3);
x_12 = lean_box(x_1);
x_13 = lean_apply_3(x_5, x_12, x_10, x_11);
return x_13;
}
}
else
{
lean_dec(x_5);
lean_dec(x_4);
if (lean_obj_tag(x_3) == 0)
{
lean_object* x_14; lean_object* x_15; lean_object* x_16; lean_object* x_17; 
lean_dec(x_7);
x_14 = lean_ctor_get(x_2, 0);
lean_inc(x_14);
x_15 = lean_ctor_get(x_2, 1);
lean_inc(x_15);
lean_dec_ref(x_2);
x_16 = lean_box(x_1);
x_17 = lean_apply_3(x_6, x_16, x_14, x_15);
return x_17;
}
else
{
lean_object* x_18; lean_object* x_19; lean_object* x_20; lean_object* x_21; lean_object* x_22; lean_object* x_23; 
lean_dec(x_6);
x_18 = lean_ctor_get(x_2, 0);
lean_inc(x_18);
x_19 = lean_ctor_get(x_2, 1);
lean_inc(x_19);
lean_dec_ref(x_2);
x_20 = lean_ctor_get(x_3, 0);
lean_inc(x_20);
x_21 = lean_ctor_get(x_3, 1);
lean_inc(x_21);
lean_dec_ref(x_3);
x_22 = lean_box(x_1);
x_23 = lean_apply_5(x_7, x_22, x_18, x_19, x_20, x_21);
return x_23;
}
}
}
}
LEAN_EXPORT lean_object* lp_SubsetSum___private_PTime_NatBits_0__PTime_bitsAdd_match__1_splitter___redArg___boxed(lean_object* x_1, lean_object* x_2, lean_object* x_3, lean_object* x_4, lean_object* x_5, lean_object* x_6, lean_object* x_7) {
_start:
{
uint8_t x_8; lean_object* x_9; 
x_8 = lean_unbox(x_1);
x_9 = lp_SubsetSum___private_PTime_NatBits_0__PTime_bitsAdd_match__1_splitter___redArg(x_8, x_2, x_3, x_4, x_5, x_6, x_7);
return x_9;
}
}
LEAN_EXPORT lean_object* lp_SubsetSum___private_PTime_NatBits_0__PTime_bitsAdd_match__1_splitter(lean_object* x_1, uint8_t x_2, lean_object* x_3, lean_object* x_4, lean_object* x_5, lean_object* x_6, lean_object* x_7, lean_object* x_8) {
_start:
{
lean_object* x_9; 
x_9 = lp_SubsetSum___private_PTime_NatBits_0__PTime_bitsAdd_match__1_splitter___redArg(x_2, x_3, x_4, x_5, x_6, x_7, x_8);
return x_9;
}
}
LEAN_EXPORT lean_object* lp_SubsetSum___private_PTime_NatBits_0__PTime_bitsAdd_match__1_splitter___boxed(lean_object* x_1, lean_object* x_2, lean_object* x_3, lean_object* x_4, lean_object* x_5, lean_object* x_6, lean_object* x_7, lean_object* x_8) {
_start:
{
uint8_t x_9; lean_object* x_10; 
x_9 = lean_unbox(x_2);
x_10 = lp_SubsetSum___private_PTime_NatBits_0__PTime_bitsAdd_match__1_splitter(x_1, x_9, x_3, x_4, x_5, x_6, x_7, x_8);
return x_10;
}
}
lean_object* initialize_Init(uint8_t builtin);
lean_object* initialize_SubsetSum_PTime_Encode(uint8_t builtin);
static bool _G_initialized = false;
LEAN_EXPORT lean_object* initialize_SubsetSum_PTime_NatBits(uint8_t builtin) {
lean_object * res;
if (_G_initialized) return lean_io_result_mk_ok(lean_box(0));
_G_initialized = true;
res = initialize_Init(builtin);
if (lean_io_result_is_error(res)) return res;
lean_dec_ref(res);
res = initialize_SubsetSum_PTime_Encode(builtin);
if (lean_io_result_is_error(res)) return res;
lean_dec_ref(res);
return lean_io_result_mk_ok(lean_box(0));
}
#ifdef __cplusplus
}
#endif
