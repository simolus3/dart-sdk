// Copyright (c) 2025, the Dart project authors.  Please see the AUTHORS file
// for details. All rights reserved. Use of this source code is governed by a
// BSD-style license that can be found in the LICENSE file.
//
// dart2wasmOptions=--enable-deferred-loading

import 'deferred_memory_def.dart' deferred as M;

import 'package:expect/expect.dart';

void main() async {
  await M.loadLibrary();

  write();
  Expect.equals(42, M.read());
}

void write() {
  M.memory.storeInt64(0, 42);
}
