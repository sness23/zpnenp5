// Lean compiler output
// Module: SubsetSum.Main
// Imports: public import Init public import SubsetSum.Encode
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
static lean_object* lp_SubsetSum_exampleFormula___closed__15;
LEAN_EXPORT lean_object* lp_SubsetSum_numOf(lean_object*, lean_object*, lean_object*, lean_object*);
static lean_object* lp_SubsetSum_exampleFormula___closed__10;
static lean_object* lp_SubsetSum_exampleFormula___closed__1;
lean_object* l_Fin_cases___redArg(lean_object*, lean_object*, lean_object*);
static lean_object* lp_SubsetSum_exampleFormula___closed__2;
static lean_object* lp_SubsetSum_exampleFormula___closed__7;
static lean_object* lp_SubsetSum_exampleFormula___closed__11;
LEAN_EXPORT lean_object* lp_SubsetSum_exampleFormula___lam__1___boxed(lean_object*);
static lean_object* lp_SubsetSum_exampleFormula___closed__17;
static lean_object* lp_SubsetSum_exampleFormula___closed__3;
static lean_object* lp_SubsetSum_exampleFormula___closed__9;
LEAN_EXPORT lean_object* lp_SubsetSum_exampleFormula___boxed(lean_object*, lean_object*);
static lean_object* lp_SubsetSum_exampleFormula___closed__14;
LEAN_EXPORT lean_object* lp_SubsetSum_targetOf(lean_object*, lean_object*);
static lean_object* lp_SubsetSum_exampleFormula___closed__6;
LEAN_EXPORT lean_object* lp_SubsetSum_exampleFormula___lam__1(lean_object*);
static lean_object* lp_SubsetSum_exampleFormula___closed__12;
LEAN_EXPORT lean_object* lp_SubsetSum_exampleFormula___lam__0(lean_object*, lean_object*);
LEAN_EXPORT lean_object* lp_SubsetSum_exampleFormula___lam__8(lean_object*, lean_object*, lean_object*, lean_object*);
static lean_object* lp_SubsetSum_exampleFormula___closed__13;
LEAN_EXPORT lean_object* lp_SubsetSum_exampleFormula___lam__0___boxed(lean_object*, lean_object*);
lean_object* lp_SubsetSum_encode(lean_object*, lean_object*, lean_object*);
static lean_object* lp_SubsetSum_exampleFormula___closed__16;
static lean_object* lp_SubsetSum_exampleFormula___closed__0;
LEAN_EXPORT lean_object* lp_SubsetSum_exampleFormula___lam__2___boxed(lean_object*, lean_object*, lean_object*);
lean_object* lean_nat_mod(lean_object*, lean_object*);
LEAN_EXPORT lean_object* lp_SubsetSum_exampleFormula___lam__2(lean_object*, lean_object*, lean_object*);
LEAN_EXPORT lean_object* lp_SubsetSum_exampleFormula(lean_object*, lean_object*);
LEAN_EXPORT lean_object* lp_SubsetSum_exampleFormula___lam__8___boxed(lean_object*, lean_object*, lean_object*, lean_object*);
lean_object* lp_SubsetSum_vecNum___boxed(lean_object*, lean_object*, lean_object*, lean_object*, lean_object*);
static lean_object* lp_SubsetSum_exampleFormula___closed__8;
static lean_object* lp_SubsetSum_exampleFormula___closed__5;
static lean_object* lp_SubsetSum_exampleFormula___closed__4;
lean_object* lp_SubsetSum_vecTarget___boxed(lean_object*, lean_object*, lean_object*);
LEAN_EXPORT lean_object* lp_SubsetSum_numOf(lean_object* x_1, lean_object* x_2, lean_object* x_3, lean_object* x_4) {
_start:
{
lean_object* x_5; lean_object* x_6; 
lean_inc(x_2);
lean_inc(x_1);
x_5 = lean_alloc_closure((void*)(lp_SubsetSum_vecNum___boxed), 5, 4);
lean_closure_set(x_5, 0, x_1);
lean_closure_set(x_5, 1, x_2);
lean_closure_set(x_5, 2, x_3);
lean_closure_set(x_5, 3, x_4);
x_6 = lp_SubsetSum_encode(x_1, x_2, x_5);
return x_6;
}
}
LEAN_EXPORT lean_object* lp_SubsetSum_targetOf(lean_object* x_1, lean_object* x_2) {
_start:
{
lean_object* x_3; lean_object* x_4; 
lean_inc(x_2);
lean_inc(x_1);
x_3 = lean_alloc_closure((void*)(lp_SubsetSum_vecTarget___boxed), 3, 2);
lean_closure_set(x_3, 0, x_1);
lean_closure_set(x_3, 1, x_2);
x_4 = lp_SubsetSum_encode(x_1, x_2, x_3);
return x_4;
}
}
LEAN_EXPORT lean_object* lp_SubsetSum_exampleFormula___lam__0(lean_object* x_1, lean_object* x_2) {
_start:
{
lean_internal_panic_unreachable();
}
}
LEAN_EXPORT lean_object* lp_SubsetSum_exampleFormula___lam__0___boxed(lean_object* x_1, lean_object* x_2) {
_start:
{
lean_object* x_3; 
x_3 = lp_SubsetSum_exampleFormula___lam__0(x_1, x_2);
lean_dec(x_2);
lean_dec(x_1);
return x_3;
}
}
LEAN_EXPORT lean_object* lp_SubsetSum_exampleFormula___lam__1(lean_object* x_1) {
_start:
{
lean_internal_panic_unreachable();
}
}
LEAN_EXPORT lean_object* lp_SubsetSum_exampleFormula___lam__1___boxed(lean_object* x_1) {
_start:
{
lean_object* x_2; 
x_2 = lp_SubsetSum_exampleFormula___lam__1(x_1);
lean_dec(x_1);
return x_2;
}
}
LEAN_EXPORT lean_object* lp_SubsetSum_exampleFormula___lam__2(lean_object* x_1, lean_object* x_2, lean_object* x_3) {
_start:
{
lean_object* x_4; 
x_4 = l_Fin_cases___redArg(x_1, x_2, x_3);
return x_4;
}
}
LEAN_EXPORT lean_object* lp_SubsetSum_exampleFormula___lam__2___boxed(lean_object* x_1, lean_object* x_2, lean_object* x_3) {
_start:
{
lean_object* x_4; 
x_4 = lp_SubsetSum_exampleFormula___lam__2(x_1, x_2, x_3);
lean_dec(x_3);
lean_dec_ref(x_1);
return x_4;
}
}
LEAN_EXPORT lean_object* lp_SubsetSum_exampleFormula___lam__8(lean_object* x_1, lean_object* x_2, lean_object* x_3, lean_object* x_4) {
_start:
{
lean_object* x_5; lean_object* x_6; 
x_5 = l_Fin_cases___redArg(x_1, x_2, x_3);
x_6 = lean_apply_1(x_5, x_4);
return x_6;
}
}
LEAN_EXPORT lean_object* lp_SubsetSum_exampleFormula___lam__8___boxed(lean_object* x_1, lean_object* x_2, lean_object* x_3, lean_object* x_4) {
_start:
{
lean_object* x_5; 
x_5 = lp_SubsetSum_exampleFormula___lam__8(x_1, x_2, x_3, x_4);
lean_dec(x_3);
lean_dec_ref(x_1);
return x_5;
}
}
static lean_object* _init_lp_SubsetSum_exampleFormula___closed__0() {
_start:
{
lean_object* x_1; 
x_1 = lean_alloc_closure((void*)(lp_SubsetSum_exampleFormula___lam__0___boxed), 2, 0);
return x_1;
}
}
static lean_object* _init_lp_SubsetSum_exampleFormula___closed__1() {
_start:
{
lean_object* x_1; 
x_1 = lean_alloc_closure((void*)(lp_SubsetSum_exampleFormula___lam__1___boxed), 1, 0);
return x_1;
}
}
static lean_object* _init_lp_SubsetSum_exampleFormula___closed__2() {
_start:
{
lean_object* x_1; lean_object* x_2; lean_object* x_3; 
x_1 = lean_unsigned_to_nat(3u);
x_2 = lean_unsigned_to_nat(0u);
x_3 = lean_nat_mod(x_2, x_1);
return x_3;
}
}
static lean_object* _init_lp_SubsetSum_exampleFormula___closed__3() {
_start:
{
uint8_t x_1; lean_object* x_2; lean_object* x_3; 
x_1 = 1;
x_2 = lp_SubsetSum_exampleFormula___closed__2;
x_3 = lean_alloc_ctor(0, 1, 1);
lean_ctor_set(x_3, 0, x_2);
lean_ctor_set_uint8(x_3, sizeof(void*)*1, x_1);
return x_3;
}
}
static lean_object* _init_lp_SubsetSum_exampleFormula___closed__4() {
_start:
{
lean_object* x_1; lean_object* x_2; lean_object* x_3; 
x_1 = lean_unsigned_to_nat(3u);
x_2 = lean_unsigned_to_nat(1u);
x_3 = lean_nat_mod(x_2, x_1);
return x_3;
}
}
static lean_object* _init_lp_SubsetSum_exampleFormula___closed__5() {
_start:
{
uint8_t x_1; lean_object* x_2; lean_object* x_3; 
x_1 = 1;
x_2 = lp_SubsetSum_exampleFormula___closed__4;
x_3 = lean_alloc_ctor(0, 1, 1);
lean_ctor_set(x_3, 0, x_2);
lean_ctor_set_uint8(x_3, sizeof(void*)*1, x_1);
return x_3;
}
}
static lean_object* _init_lp_SubsetSum_exampleFormula___closed__6() {
_start:
{
lean_object* x_1; lean_object* x_2; lean_object* x_3; 
x_1 = lean_unsigned_to_nat(3u);
x_2 = lean_unsigned_to_nat(2u);
x_3 = lean_nat_mod(x_2, x_1);
return x_3;
}
}
static lean_object* _init_lp_SubsetSum_exampleFormula___closed__7() {
_start:
{
uint8_t x_1; lean_object* x_2; lean_object* x_3; 
x_1 = 0;
x_2 = lp_SubsetSum_exampleFormula___closed__6;
x_3 = lean_alloc_ctor(0, 1, 1);
lean_ctor_set(x_3, 0, x_2);
lean_ctor_set_uint8(x_3, sizeof(void*)*1, x_1);
return x_3;
}
}
static lean_object* _init_lp_SubsetSum_exampleFormula___closed__8() {
_start:
{
lean_object* x_1; lean_object* x_2; lean_object* x_3; 
x_1 = lp_SubsetSum_exampleFormula___closed__1;
x_2 = lp_SubsetSum_exampleFormula___closed__7;
x_3 = lean_alloc_closure((void*)(lp_SubsetSum_exampleFormula___lam__2___boxed), 3, 2);
lean_closure_set(x_3, 0, x_2);
lean_closure_set(x_3, 1, x_1);
return x_3;
}
}
static lean_object* _init_lp_SubsetSum_exampleFormula___closed__9() {
_start:
{
lean_object* x_1; lean_object* x_2; lean_object* x_3; 
x_1 = lp_SubsetSum_exampleFormula___closed__8;
x_2 = lp_SubsetSum_exampleFormula___closed__5;
x_3 = lean_alloc_closure((void*)(lp_SubsetSum_exampleFormula___lam__2___boxed), 3, 2);
lean_closure_set(x_3, 0, x_2);
lean_closure_set(x_3, 1, x_1);
return x_3;
}
}
static lean_object* _init_lp_SubsetSum_exampleFormula___closed__10() {
_start:
{
lean_object* x_1; lean_object* x_2; lean_object* x_3; 
x_1 = lp_SubsetSum_exampleFormula___closed__9;
x_2 = lp_SubsetSum_exampleFormula___closed__3;
x_3 = lean_alloc_closure((void*)(lp_SubsetSum_exampleFormula___lam__2___boxed), 3, 2);
lean_closure_set(x_3, 0, x_2);
lean_closure_set(x_3, 1, x_1);
return x_3;
}
}
static lean_object* _init_lp_SubsetSum_exampleFormula___closed__11() {
_start:
{
uint8_t x_1; lean_object* x_2; lean_object* x_3; 
x_1 = 0;
x_2 = lp_SubsetSum_exampleFormula___closed__2;
x_3 = lean_alloc_ctor(0, 1, 1);
lean_ctor_set(x_3, 0, x_2);
lean_ctor_set_uint8(x_3, sizeof(void*)*1, x_1);
return x_3;
}
}
static lean_object* _init_lp_SubsetSum_exampleFormula___closed__12() {
_start:
{
uint8_t x_1; lean_object* x_2; lean_object* x_3; 
x_1 = 0;
x_2 = lp_SubsetSum_exampleFormula___closed__4;
x_3 = lean_alloc_ctor(0, 1, 1);
lean_ctor_set(x_3, 0, x_2);
lean_ctor_set_uint8(x_3, sizeof(void*)*1, x_1);
return x_3;
}
}
static lean_object* _init_lp_SubsetSum_exampleFormula___closed__13() {
_start:
{
uint8_t x_1; lean_object* x_2; lean_object* x_3; 
x_1 = 1;
x_2 = lp_SubsetSum_exampleFormula___closed__6;
x_3 = lean_alloc_ctor(0, 1, 1);
lean_ctor_set(x_3, 0, x_2);
lean_ctor_set_uint8(x_3, sizeof(void*)*1, x_1);
return x_3;
}
}
static lean_object* _init_lp_SubsetSum_exampleFormula___closed__14() {
_start:
{
lean_object* x_1; lean_object* x_2; lean_object* x_3; 
x_1 = lp_SubsetSum_exampleFormula___closed__1;
x_2 = lp_SubsetSum_exampleFormula___closed__13;
x_3 = lean_alloc_closure((void*)(lp_SubsetSum_exampleFormula___lam__2___boxed), 3, 2);
lean_closure_set(x_3, 0, x_2);
lean_closure_set(x_3, 1, x_1);
return x_3;
}
}
static lean_object* _init_lp_SubsetSum_exampleFormula___closed__15() {
_start:
{
lean_object* x_1; lean_object* x_2; lean_object* x_3; 
x_1 = lp_SubsetSum_exampleFormula___closed__14;
x_2 = lp_SubsetSum_exampleFormula___closed__12;
x_3 = lean_alloc_closure((void*)(lp_SubsetSum_exampleFormula___lam__2___boxed), 3, 2);
lean_closure_set(x_3, 0, x_2);
lean_closure_set(x_3, 1, x_1);
return x_3;
}
}
static lean_object* _init_lp_SubsetSum_exampleFormula___closed__16() {
_start:
{
lean_object* x_1; lean_object* x_2; lean_object* x_3; 
x_1 = lp_SubsetSum_exampleFormula___closed__15;
x_2 = lp_SubsetSum_exampleFormula___closed__11;
x_3 = lean_alloc_closure((void*)(lp_SubsetSum_exampleFormula___lam__2___boxed), 3, 2);
lean_closure_set(x_3, 0, x_2);
lean_closure_set(x_3, 1, x_1);
return x_3;
}
}
static lean_object* _init_lp_SubsetSum_exampleFormula___closed__17() {
_start:
{
lean_object* x_1; lean_object* x_2; lean_object* x_3; 
x_1 = lp_SubsetSum_exampleFormula___closed__0;
x_2 = lp_SubsetSum_exampleFormula___closed__16;
x_3 = lean_alloc_closure((void*)(lp_SubsetSum_exampleFormula___lam__8___boxed), 4, 2);
lean_closure_set(x_3, 0, x_2);
lean_closure_set(x_3, 1, x_1);
return x_3;
}
}
LEAN_EXPORT lean_object* lp_SubsetSum_exampleFormula(lean_object* x_1, lean_object* x_2) {
_start:
{
lean_object* x_3; lean_object* x_4; lean_object* x_5; lean_object* x_6; 
x_3 = lp_SubsetSum_exampleFormula___closed__10;
x_4 = lp_SubsetSum_exampleFormula___closed__17;
x_5 = l_Fin_cases___redArg(x_3, x_4, x_1);
x_6 = lean_apply_1(x_5, x_2);
return x_6;
}
}
LEAN_EXPORT lean_object* lp_SubsetSum_exampleFormula___boxed(lean_object* x_1, lean_object* x_2) {
_start:
{
lean_object* x_3; 
x_3 = lp_SubsetSum_exampleFormula(x_1, x_2);
lean_dec(x_1);
return x_3;
}
}
lean_object* initialize_Init(uint8_t builtin);
lean_object* initialize_SubsetSum_SubsetSum_Encode(uint8_t builtin);
static bool _G_initialized = false;
LEAN_EXPORT lean_object* initialize_SubsetSum_SubsetSum_Main(uint8_t builtin) {
lean_object * res;
if (_G_initialized) return lean_io_result_mk_ok(lean_box(0));
_G_initialized = true;
res = initialize_Init(builtin);
if (lean_io_result_is_error(res)) return res;
lean_dec_ref(res);
res = initialize_SubsetSum_SubsetSum_Encode(builtin);
if (lean_io_result_is_error(res)) return res;
lean_dec_ref(res);
lp_SubsetSum_exampleFormula___closed__0 = _init_lp_SubsetSum_exampleFormula___closed__0();
lean_mark_persistent(lp_SubsetSum_exampleFormula___closed__0);
lp_SubsetSum_exampleFormula___closed__1 = _init_lp_SubsetSum_exampleFormula___closed__1();
lean_mark_persistent(lp_SubsetSum_exampleFormula___closed__1);
lp_SubsetSum_exampleFormula___closed__2 = _init_lp_SubsetSum_exampleFormula___closed__2();
lean_mark_persistent(lp_SubsetSum_exampleFormula___closed__2);
lp_SubsetSum_exampleFormula___closed__3 = _init_lp_SubsetSum_exampleFormula___closed__3();
lean_mark_persistent(lp_SubsetSum_exampleFormula___closed__3);
lp_SubsetSum_exampleFormula___closed__4 = _init_lp_SubsetSum_exampleFormula___closed__4();
lean_mark_persistent(lp_SubsetSum_exampleFormula___closed__4);
lp_SubsetSum_exampleFormula___closed__5 = _init_lp_SubsetSum_exampleFormula___closed__5();
lean_mark_persistent(lp_SubsetSum_exampleFormula___closed__5);
lp_SubsetSum_exampleFormula___closed__6 = _init_lp_SubsetSum_exampleFormula___closed__6();
lean_mark_persistent(lp_SubsetSum_exampleFormula___closed__6);
lp_SubsetSum_exampleFormula___closed__7 = _init_lp_SubsetSum_exampleFormula___closed__7();
lean_mark_persistent(lp_SubsetSum_exampleFormula___closed__7);
lp_SubsetSum_exampleFormula___closed__8 = _init_lp_SubsetSum_exampleFormula___closed__8();
lean_mark_persistent(lp_SubsetSum_exampleFormula___closed__8);
lp_SubsetSum_exampleFormula___closed__9 = _init_lp_SubsetSum_exampleFormula___closed__9();
lean_mark_persistent(lp_SubsetSum_exampleFormula___closed__9);
lp_SubsetSum_exampleFormula___closed__10 = _init_lp_SubsetSum_exampleFormula___closed__10();
lean_mark_persistent(lp_SubsetSum_exampleFormula___closed__10);
lp_SubsetSum_exampleFormula___closed__11 = _init_lp_SubsetSum_exampleFormula___closed__11();
lean_mark_persistent(lp_SubsetSum_exampleFormula___closed__11);
lp_SubsetSum_exampleFormula___closed__12 = _init_lp_SubsetSum_exampleFormula___closed__12();
lean_mark_persistent(lp_SubsetSum_exampleFormula___closed__12);
lp_SubsetSum_exampleFormula___closed__13 = _init_lp_SubsetSum_exampleFormula___closed__13();
lean_mark_persistent(lp_SubsetSum_exampleFormula___closed__13);
lp_SubsetSum_exampleFormula___closed__14 = _init_lp_SubsetSum_exampleFormula___closed__14();
lean_mark_persistent(lp_SubsetSum_exampleFormula___closed__14);
lp_SubsetSum_exampleFormula___closed__15 = _init_lp_SubsetSum_exampleFormula___closed__15();
lean_mark_persistent(lp_SubsetSum_exampleFormula___closed__15);
lp_SubsetSum_exampleFormula___closed__16 = _init_lp_SubsetSum_exampleFormula___closed__16();
lean_mark_persistent(lp_SubsetSum_exampleFormula___closed__16);
lp_SubsetSum_exampleFormula___closed__17 = _init_lp_SubsetSum_exampleFormula___closed__17();
lean_mark_persistent(lp_SubsetSum_exampleFormula___closed__17);
return lean_io_result_mk_ok(lean_box(0));
}
#ifdef __cplusplus
}
#endif
