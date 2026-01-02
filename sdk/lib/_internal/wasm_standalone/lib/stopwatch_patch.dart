// Copyright (c) 2022, the Dart project authors.  Please see the AUTHORS file
// for details. All rights reserved. Use of this source code is governed by a
// BSD-style license that can be found in the LICENSE file.

part of "core_patch.dart";

@patch
class Stopwatch {
  @patch
  static int _initTicker() {
    return 1000000;
  }

  @patch
  static int _now() => rt.currentTimeMicros().toInt();

  @patch
  int get elapsedMicroseconds {
    return elapsedTicks;
  }

  @patch
  int get elapsedMilliseconds {
    int ticks = elapsedTicks;
    return ticks ~/ 1000;
  }
}
