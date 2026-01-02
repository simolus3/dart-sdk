// Copyright (c) 2025, the Dart project authors.  Please see the AUTHORS file
// for details. All rights reserved. Use of this source code is governed by a
// BSD-style license that can be found in the LICENSE file.

import 'dart:core';
import 'dart:core' as core;
import 'dart:_wasm';

const _import = 'dartrt';

WasmVoid? _runCallback0(WasmAnyRef function) {
  final callback = function.toObject() as void Function();
  callback();
}

WasmVoid? _runCallback1(WasmAnyRef function, WasmExternRef? arg) {
  final callback = function.toObject() as void Function(WasmExternRef?);
  callback(arg);
}

WasmFunction<WasmVoid? Function(WasmAnyRef)> get runCallback0 =>
    WasmFunction.fromFunction(_runCallback0);

WasmFunction<WasmVoid? Function(WasmAnyRef, WasmExternRef?)> get runCallback1 =>
    WasmFunction.fromFunction(_runCallback1);

@pragma("wasm:import", "$_import.scheduleAfterMicros")
external WasmExternRef scheduleAfterMicros(
  WasmI64 delay,
  WasmFunction<void Function(WasmAnyRef)> callback,
  WasmAnyRef arg,
);

@pragma("wasm:import", "$_import.scheduleRepeated")
external WasmExternRef scheduleRepeated(
  WasmI64 interval,
  WasmFunction<void Function(WasmAnyRef)> callback,
  WasmAnyRef arg,
);

@pragma("wasm:import", "$_import.queueMicrotask")
external void queueMicrotask(
  WasmFunction<void Function(WasmAnyRef)> callback,
  WasmAnyRef arg,
);

@pragma("wasm:import", "$_import.clearSchedule")
external void clearSchedule(WasmExternRef? schedule);

@pragma("wasm:import", "$_import.currentTime")
external WasmI64 currentTimeMicros();

@pragma("wasm:import", "$_import.encodeStringAsJson")
external WasmExternRef encodeStringAsJson(WasmExternRef? string);

@pragma("wasm:import", "$_import.isString")
external WasmI32 isString(WasmExternRef? maybeString);

@pragma("wasm:import", "$_import.concat")
external WasmExternRef stringConcat(WasmExternRef? a, WasmExternRef? b);

@pragma("wasm:import", "$_import.stringLength")
external WasmI32 stringLength(WasmExternRef? str);

@pragma("wasm:import", "$_import.stringFromAsciiBytes")
external WasmExternRef stringFromAscii(
  WasmArrayRef array,
  WasmI32 start,
  WasmI32 end,
);

@pragma("wasm:import", "$_import.stringFromCharCodes")
external WasmExternRef stringFromChars(
  WasmArrayRef array,
  WasmI32 start,
  WasmI32 end,
);

@pragma("wasm:import", "$_import.stringCharCodeAt")
external WasmI32 stringCodeUnitAt(WasmExternRef? string, WasmI32 index);

@pragma("wasm:import", "$_import.stringToUpper")
external WasmExternRef stringToUpperCase(WasmExternRef? string);

@pragma("wasm:import", "$_import.stringToLower")
external WasmExternRef stringToLowerCase(WasmExternRef? string);

@pragma("wasm:import", "$_import.stringSubstring")
external WasmExternRef stringSubstring(
  WasmExternRef? string,
  WasmI32 start,
  WasmI32 end,
);

@pragma("wasm:import", "$_import.stringTrim")
external WasmExternRef stringTrim(
  WasmExternRef? string,
  WasmI32 trimLeft,
  WasmI32 trimRight,
);

@pragma("wasm:import", "$_import.stringEqual")
external WasmI32 stringEqual(WasmExternRef? a, WasmExternRef? b);

@pragma("wasm:import", "$_import.stringCompare")
external WasmI32 stringCompare(WasmExternRef? a, WasmExternRef? b);

@pragma("wasm:import", "$_import.stringFromDouble")
external WasmExternRef stringFromDouble(WasmF64 value);

@pragma("wasm:import", "$_import.doubleParse")
external double doubleParse(WasmExternRef? string);

@pragma("wasm:import", "$_import.stringFromDoubleToPrecision")
external WasmExternRef stringFromDoubleToPrecision(
  WasmF64 value,
  WasmI32 fractionDigits,
);

@pragma("wasm:import", "$_import.stringFromDoubleToFixed")
external WasmExternRef stringFromDoubleToFixed(
  WasmF64 value,
  WasmI32 fractionDigits,
);

@pragma("wasm:import", "$_import.stringFromDoubleToExponential")
external WasmExternRef stringFromDoubleToExponential(WasmF64 value);

@pragma("wasm:import", "$_import.stringFromDoubleToExponentialPrecision")
external WasmExternRef stringFromDoubleToExponentialWithPrecision(
  WasmF64 value,
  WasmI32 fractionDigits,
);

@pragma("wasm:import", "$_import.getCurrentStackTrace")
external WasmExternRef getCurrentStackTrace();

@pragma("wasm:import", "$_import.stringIntoCharCodeArray")
external void stringIntoCharCodeArray(
  WasmExternRef? string,
  WasmArray<WasmI16> target,
  WasmI32 startOffset,
  WasmI32 endOffset,
);

@pragma("wasm:import", "$_import.print")
external void print(WasmExternRef? string);

@pragma("wasm:import", "$_import.atan2")
external double atan2(double a, double b);
@pragma("wasm:import", "$_import.sin")
external double sin(double x);
@pragma("wasm:import", "$_import.cos")
external double cos(double x);
@pragma("wasm:import", "$_import.tan")
external double tan(double x);
@pragma("wasm:import", "$_import.acos")
external double acos(double x);
@pragma("wasm:import", "$_import.asin")
external double asin(double x);
@pragma("wasm:import", "$_import.atan")
external double atan(double x);
@pragma("wasm:import", "$_import.exp")
external double exp(double x);
@pragma("wasm:import", "$_import.log")
external double log(double x);

@pragma("wasm:import", "$_import.random")
external WasmI64 random(WasmI32 secure);

@pragma("wasm:import", "$_import.timeZoneNameForClampedSeconds")
external WasmExternRef timeZoneNameForClampedSeconds(WasmI64 secondsSinceEpoch);

@pragma("wasm:import", "$_import.timeZoneOffsetForClampedSeconds")
external WasmI32 timeZoneOffsetForClampedSeconds(WasmI64 secondsSinceEpoch);

@pragma("wasm:import", "$_import.stringBufferNew")
external WasmExternRef createStringBuffer();

@pragma("wasm:import", "$_import.stringBufferLength")
external WasmI32 stringBufferLength(WasmExternRef? buffer);

@pragma("wasm:import", "$_import.stringBufferWriteCharCode")
external void stringBufferWriteCharCode(WasmExternRef? buffer, WasmI32 code);

@pragma("wasm:import", "$_import.stringBufferWriteString")
external void stringBufferWriteString(
  WasmExternRef? buffer,
  WasmExternRef? string,
);

@pragma("wasm:import", "$_import.stringBufferClear")
external void stringBufferClear(WasmExternRef? buffer);

@pragma("wasm:import", "$_import.stringBufferToString")
external WasmExternRef stringBufferToString(WasmExternRef? buffer);

@pragma("wasm:import", "$_import.weakMapNew")
external WasmExternRef weakMapNew();

@pragma("wasm:import", "$_import.weakMapSet")
external WasmExternRef weakMapSet(
  WasmExternRef? map,
  WasmExternRef target,
  WasmExternRef? value,
);

@pragma("wasm:import", "$_import.weakMapGet")
external WasmExternRef? weakMapGet(WasmExternRef? map, WasmExternRef target);

@pragma("wasm:import", "$_import.weakRefNew")
external WasmExternRef weakRefNew(WasmExternRef? referencedObject);

@pragma("wasm:import", "$_import.weakRefGet")
external WasmExternRef? weakRefGet(WasmExternRef? ref);

@pragma("wasm:import", "$_import.finalizationRegistryNew")
external WasmExternRef finalizationRegistryNew(
  WasmFunction<void Function(WasmAnyRef, WasmExternRef?)> callback,
  WasmAnyRef firstCallbackArg,
);

@pragma("wasm:import", "$_import.finalizationRegistryAttach")
external void finalizationRegistryAttach(
  WasmExternRef? registry,
  WasmExternRef? target,
  WasmExternRef? detach,
);

@pragma("wasm:import", "$_import.finalizationRegistryDetach")
external void finalizationRegistryDetach(
  WasmExternRef? registry,
  WasmExternRef detach,
);

@pragma("wasm:import", "$_import.isWindows")
external WasmI32 isWindows();

@pragma("wasm:import", "$_import.baseUri")
external WasmExternRef baseUri();
