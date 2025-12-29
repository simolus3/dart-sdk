// Copyright (c) 2025, the Dart project authors.  Please see the AUTHORS file
// for details. All rights reserved. Use of this source code is governed by a
// BSD-style license that can be found in the LICENSE file.

// functionFilter=main
// compilerOption=--no-minify

import 'dart:wasm';

@Import.memory('foo', 'mem', MemoryType(limits: Limits(1)))
external Memory get memory;

@pragma('wasm:never-inline')
void main() {
  memory.size;
  memory.grow(1);
  print(memory.loadFloat32(0, align: 2));
  print(memory.loadFloat32(0, align: 2));
  print(memory.loadFloat64(0, align: 3));

  print(memory.loadFloat32(0, offset: 1, align: 2));
  print(memory.loadFloat32(
    0,
    align: 2,
    offset: 1,
  ));
}
