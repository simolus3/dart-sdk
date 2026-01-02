// Copyright (c) 2025, the Dart project authors.  Please see the AUTHORS file
// for details. All rights reserved. Use of this source code is governed by a
// BSD-style license that can be found in the LICENSE file.

import "dart:_internal" show patch;
import 'dart:_runtime' as rt;

import 'dart:_string';
import 'dart:_wasm';

@patch
class DateTime {
  @patch
  static int _getCurrentMicros() => rt.currentTimeMicros().toInt();

  @patch
  static String _timeZoneNameForClampedSeconds(int secondsSinceEpoch) =>
      ExternStringImpl.fromRefUnchecked(
        rt.timeZoneNameForClampedSeconds(secondsSinceEpoch.toWasmI64()),
      );

  @patch
  static int _timeZoneOffsetInSecondsForClampedSeconds(int secondsSinceEpoch) =>
      rt
          .timeZoneOffsetForClampedSeconds(secondsSinceEpoch.toWasmI64())
          .toIntSigned();
}
