import gleam/dynamic.{type Dynamic}
import gleam/javascript/array.{type Array}
import gleam/javascript/promise.{type Promise}

/// The variants that `type_of` can return.
pub type TypeOf {
  /// It is the value `undefined`.
  UndefinedType
  /// It is some object, or it is `null`.
  ObjectType
  /// It is either `true` or `false`.
  BooleanType
  /// It is some number, a 64 bit float.
  NumberType
  /// It is a JavaScript big-integer.
  BigIntType
  /// It is a string.
  StringType
  /// It is a JavaScript symbol.
  SymbolType
  /// It is a function of unknown argument types and return type.
  FunctionType
}

/// Determine what category of JavaScript type a value belongs to.
///
/// This uses the JavaScript `typeof` operator and has limited accuracy. It
/// cannot tell you anything about what Gleam type a value has.
///
/// For further information view the MDN documentation:
/// <https://developer.mozilla.org/en-US/docs/Web/JavaScript/Reference/Global_Objects/Symbol>
///
@external(javascript, "./gleam_javascript_test_ffi.mjs", "type_of")
pub fn type_of(a: value) -> TypeOf

/// Add a side effect value to show something happens when using `promise.finally`.
@external(javascript, "./gleam_javascript_test_ffi.mjs", "add_side_effect")
pub fn add_side_effect(a: value) -> Nil

/// Read side effects stored by `add_side_effect`.
@external(javascript, "./gleam_javascript_test_ffi.mjs", "read_side_effects")
pub fn read_side_effects() -> Array(value)

/// Run a function while ensuring the side effects stored by `add_side_effect`
/// are cleared both before and after the function's execution.
@external(javascript, "./gleam_javascript_test_ffi.mjs", "watch_side_effects")
pub fn watch_side_effects(a: fn() -> Promise(value)) -> Promise(value)

/// Explicitly call `promise.reject` on the provided value.
@external(javascript, "./gleam_javascript_test_ffi.mjs", "promise_reject")
pub fn promise_reject(b: value) -> Promise(value)

/// Explicitly raise an exception with the provided message.
@external(javascript, "./gleam_javascript_test_ffi.mjs", "throw_exception")
pub fn throw_exception(a: value) -> Nil

/// Return an exception value as a string.
@external(javascript, "./gleam_javascript_test_ffi.mjs", "describe_exception")
pub fn describe_exception(a: Dynamic) -> String
