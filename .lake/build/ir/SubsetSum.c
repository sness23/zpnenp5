// Lean compiler output
// Module: SubsetSum
// Imports: public import Init public import SubsetSum.Defs public import SubsetSum.ColSum public import SubsetSum.Forward public import SubsetSum.Backward public import SubsetSum.Encode public import SubsetSum.Main public import SubsetSum.Raw public import SubsetSum.RawAgree public import SubsetSum.RawPrimrec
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
lean_object* initialize_SubsetSum_SubsetSum_Defs(uint8_t builtin);
lean_object* initialize_SubsetSum_SubsetSum_ColSum(uint8_t builtin);
lean_object* initialize_SubsetSum_SubsetSum_Forward(uint8_t builtin);
lean_object* initialize_SubsetSum_SubsetSum_Backward(uint8_t builtin);
lean_object* initialize_SubsetSum_SubsetSum_Encode(uint8_t builtin);
lean_object* initialize_SubsetSum_SubsetSum_Main(uint8_t builtin);
lean_object* initialize_SubsetSum_SubsetSum_Raw(uint8_t builtin);
lean_object* initialize_SubsetSum_SubsetSum_RawAgree(uint8_t builtin);
lean_object* initialize_SubsetSum_SubsetSum_RawPrimrec(uint8_t builtin);
static bool _G_initialized = false;
LEAN_EXPORT lean_object* initialize_SubsetSum_SubsetSum(uint8_t builtin) {
lean_object * res;
if (_G_initialized) return lean_io_result_mk_ok(lean_box(0));
_G_initialized = true;
res = initialize_Init(builtin);
if (lean_io_result_is_error(res)) return res;
lean_dec_ref(res);
res = initialize_SubsetSum_SubsetSum_Defs(builtin);
if (lean_io_result_is_error(res)) return res;
lean_dec_ref(res);
res = initialize_SubsetSum_SubsetSum_ColSum(builtin);
if (lean_io_result_is_error(res)) return res;
lean_dec_ref(res);
res = initialize_SubsetSum_SubsetSum_Forward(builtin);
if (lean_io_result_is_error(res)) return res;
lean_dec_ref(res);
res = initialize_SubsetSum_SubsetSum_Backward(builtin);
if (lean_io_result_is_error(res)) return res;
lean_dec_ref(res);
res = initialize_SubsetSum_SubsetSum_Encode(builtin);
if (lean_io_result_is_error(res)) return res;
lean_dec_ref(res);
res = initialize_SubsetSum_SubsetSum_Main(builtin);
if (lean_io_result_is_error(res)) return res;
lean_dec_ref(res);
res = initialize_SubsetSum_SubsetSum_Raw(builtin);
if (lean_io_result_is_error(res)) return res;
lean_dec_ref(res);
res = initialize_SubsetSum_SubsetSum_RawAgree(builtin);
if (lean_io_result_is_error(res)) return res;
lean_dec_ref(res);
res = initialize_SubsetSum_SubsetSum_RawPrimrec(builtin);
if (lean_io_result_is_error(res)) return res;
lean_dec_ref(res);
return lean_io_result_mk_ok(lean_box(0));
}
#ifdef __cplusplus
}
#endif
