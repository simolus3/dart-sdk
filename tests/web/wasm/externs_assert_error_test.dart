// Copyright (c) 2025, the Dart project authors.  Please see the AUTHORS file
// for details. All rights reserved. Use of this source code is governed by a
// BSD-style license that can be found in the LICENSE file.

import 'dart:wasm';

external Memory get missingAnnotation;
//                  ^
// [cfe] This external getter returns a memory instance, but no annotation describing it was found

@Import.memory('foo', 'mem', MemoryType(limits: Limits(1, 10)))
external Memory get validDefinition;

void main() {
  validDefinition.loadUint8(10);

  print(validDefinition);
  //    ^
  // [cfe] WebAssembly elements may only be referenced to directly call a method on them.
}

void invalidDynamicMemory(Memory memory) {
  memory.loadUint8(10);
  //     ^
  // [cfe] The receiver of this call must be a top-level variable describing the WebAssembly element.
}
