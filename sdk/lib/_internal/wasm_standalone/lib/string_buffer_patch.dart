// Copyright (c) 2025, the Dart project authors.  Please see the AUTHORS file
// for details. All rights reserved. Use of this source code is governed by a
// BSD-style license that can be found in the LICENSE file.

import 'dart:_internal' show patch;
import 'dart:_runtime' as rt;
import 'dart:_string';
import 'dart:_wasm';

@patch
class StringBuffer {
  WasmExternRef? _nativeBuffer = rt.createStringBuffer();

  @patch
  @pragma("wasm:prefer-inline")
  StringBuffer([Object content = ""]) {
    write(content);
  }

  @patch
  @pragma("wasm:prefer-inline")
  int get length => rt.stringBufferLength(_nativeBuffer).toIntSigned();

  @patch
  @pragma("wasm:prefer-inline")
  void write(Object? obj) {
    if (obj is String) {
      _writeString(obj);
    } else {
      _writeString(obj.toString());
    }
  }

  @patch
  @pragma("wasm:prefer-inline")
  void writeCharCode(int charCode) =>
      rt.stringBufferWriteCharCode(_nativeBuffer, charCode.toWasmI32());

  @patch
  void writeAll(Iterable<dynamic> objects, [String separator = ""]) {
    if (separator.isEmpty) {
      for (final value in objects) {
        write(value);
      }
    } else {
      for (final value in objects) {
        write(value);
        write(separator);
      }
    }
  }

  @patch
  @pragma("wasm:prefer-inline")
  void writeln([Object? obj = ""]) => _writeString('$obj\n');

  @patch
  @pragma("wasm:prefer-inline")
  void clear() => rt.stringBufferClear(_nativeBuffer);

  @patch
  @pragma("wasm:prefer-inline")
  String toString() =>
      ExternStringImpl.fromRefUnchecked(rt.stringBufferToString(_nativeBuffer));

  @pragma("wasm:prefer-inline")
  void _writeString(String str) {
    rt.stringBufferWriteString(
      _nativeBuffer,
      unsafeCast<ExternStringImpl>(str).toExternRef,
    );
  }
}
