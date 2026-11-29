import {
  UndefinedType,
  ObjectType,
  BooleanType,
  NumberType,
  BigIntType,
  StringType,
  SymbolType,
  FunctionType,
} from "./helper.mjs";

export function type_of(value) {
  switch (typeof value) {
    case "undefined":
      return new UndefinedType();
    case "object":
      return new ObjectType();
    case "boolean":
      return new BooleanType();
    case "number":
      return new NumberType();
    case "bigint":
      return new BigIntType();
    case "string":
      return new StringType();
    case "symbol":
      return new SymbolType();
    case "function":
      return new FunctionType();
    default:
      throw new globalThis.Error(`Unexpected typeof ${typeof value}`);
  }
}

var side_effects = []

export function add_side_effect(str) {
  side_effects.push(str)
}

export function read_side_effects() {
  return side_effects
}

export function watch_side_effects(fn) {
  side_effects = []
  return fn().finally(() => {
    side_effects = []
  })
}

export function promise_reject(value) {
  return Promise.reject(value)
}

export function throw_exception(message) {
  throw message
}

export function describe_exception(error) {
  return error instanceof Error ? error.message : String(error)
}
