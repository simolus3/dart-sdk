import 'dart:wasm';

import 'package:expect/expect.dart';

@MemoryType(limits: Limits(1, 10))
external Memory get _memory;

void main() {
  _testSizeAndGrow();
  _testFill();

  _testFloat();
  _testInt();
  _testOffset();

  _testAlignSideEffect();
}

void _testSizeAndGrow() {
  Expect.equals(_memory.size, 1);
  Expect.equals(_memory.grow(1), 1);
  Expect.equals(_memory.size, 2);
}

void _testFill() {
  _memory.fill(42, 0, 1024);
  for (var i = 0; i < 1024; i++) {
    Expect.equals(42, _memory.loadUint8(i));
  }
}

void _testFloat() {
  _memory.storeFloat64(0, 1.5);
  Expect.equals(1.5, _memory.loadFloat64(0));

  _memory.storeFloat32(0, 1.5);
  Expect.equals(1.5, _memory.loadFloat32(0));
}

void _testInt() {
  _memory.storeInt8(0, -1);
  Expect.equals(-1, _memory.loadInt8(0));
  Expect.equals(255, _memory.loadUint8(0));
}

void _testOffset() {
  _memory.storeInt32(0, 0x01020304);
  Expect.equals(0x01, _memory.loadInt8(0, offset: 3));
  Expect.equals(0x02, _memory.loadInt8(0, offset: 2));
  Expect.equals(0x03, _memory.loadInt8(0, offset: 1));
  Expect.equals(0x04, _memory.loadInt8(0, offset: 0));
}

void _testAlignSideEffect() {
  var sideEffectEvaluated = false;
  int evalAlign() {
    sideEffectEvaluated = true;
    return 1;
  }

  // Aligns are compile-time hints, but the expression still needs to be
  // evaluated even if the compiler ignores it.
  _memory.loadInt8(0, align: evalAlign());
  Expect.isTrue(sideEffectEvaluated);
}
