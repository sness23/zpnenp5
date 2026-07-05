// Lean compiler output
// Module: PTime
// Imports: public import Init public import PTime.Code public import PTime.Polytime public import PTime.Encode public import PTime.Fix public import PTime.List public import PTime.NatBits public import PTime.NatAdd public import PTime.NatMul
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
lean_object* initialize_Init(uint8_t builtin);
lean_object* initialize_SubsetSum_PTime_Code(uint8_t builtin);
lean_object* initialize_SubsetSum_PTime_Polytime(uint8_t builtin);
lean_object* initialize_SubsetSum_PTime_Encode(uint8_t builtin);
lean_object* initialize_SubsetSum_PTime_Fix(uint8_t builtin);
lean_object* initialize_SubsetSum_PTime_List(uint8_t builtin);
lean_object* initialize_SubsetSum_PTime_NatBits(uint8_t builtin);
lean_object* initialize_SubsetSum_PTime_NatAdd(uint8_t builtin);
lean_object* initialize_SubsetSum_PTime_NatMul(uint8_t builtin);
static bool _G_initialized = false;
LEAN_EXPORT lean_object* initialize_SubsetSum_PTime(uint8_t builtin) {
lean_object * res;
if (_G_initialized) return lean_io_result_mk_ok(lean_box(0));
_G_initialized = true;
res = initialize_Init(builtin);
if (lean_io_result_is_error(res)) return res;
lean_dec_ref(res);
res = initialize_SubsetSum_PTime_Code(builtin);
if (lean_io_result_is_error(res)) return res;
lean_dec_ref(res);
res = initialize_SubsetSum_PTime_Polytime(builtin);
if (lean_io_result_is_error(res)) return res;
lean_dec_ref(res);
res = initialize_SubsetSum_PTime_Encode(builtin);
if (lean_io_result_is_error(res)) return res;
lean_dec_ref(res);
res = initialize_SubsetSum_PTime_Fix(builtin);
if (lean_io_result_is_error(res)) return res;
lean_dec_ref(res);
res = initialize_SubsetSum_PTime_List(builtin);
if (lean_io_result_is_error(res)) return res;
lean_dec_ref(res);
res = initialize_SubsetSum_PTime_NatBits(builtin);
if (lean_io_result_is_error(res)) return res;
lean_dec_ref(res);
res = initialize_SubsetSum_PTime_NatAdd(builtin);
if (lean_io_result_is_error(res)) return res;
lean_dec_ref(res);
res = initialize_SubsetSum_PTime_NatMul(builtin);
if (lean_io_result_is_error(res)) return res;
lean_dec_ref(res);
return lean_io_result_mk_ok(lean_box(0));
}
#ifdef __cplusplus
}
#endif
