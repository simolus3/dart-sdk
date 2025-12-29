// The memory argument to all memory intrinsics must be a reference to the
// _index field in a transformed Memory subclass.
import 'dart:_internal' show patch;

@patch
final class Memory {
  @pragma("wasm:intrinsic")
  @patch
  external int get size;

  @pragma("wasm:intrinsic")
  @patch
  external int grow(int pages);

  @pragma("wasm:intrinsic")
  @patch
  external void fill(int value, int startOffset, int length);

  @pragma("wasm:intrinsic")
  @patch
  external int loadFloat32(int address, {int align = 0, int offset = 0});
  @pragma("wasm:intrinsic")
  @patch
  external int loadFloat64(int address, {int align = 0, int offset = 0});

  @pragma("wasm:intrinsic")
  @patch
  external int loadInt8(int address, {int align = 0, int offset = 0});
  @pragma("wasm:intrinsic")
  @patch
  external int loadInt16(int address, {int align = 0, int offset = 0});
  @pragma("wasm:intrinsic")
  @patch
  external int loadInt32(int address, {int align = 0, int offset = 0});
  @pragma("wasm:intrinsic")
  @patch
  external int loadInt64(int address, {int align = 0, int offset = 0});

  @pragma("wasm:intrinsic")
  @patch
  external int loadUint8(int address, {int align = 0, int offset = 0});
  @pragma("wasm:intrinsic")
  @patch
  external int loadUint16(int address, {int align = 0, int offset = 0});
  @pragma("wasm:intrinsic")
  @patch
  external int loadUint32(int address, {int align = 0, int offset = 0});

  @pragma("wasm:intrinsic")
  @patch
  external void storeFloat32(
    int address,
    double value, {
    int align = 0,
    int offset = 0,
  });
  @pragma("wasm:intrinsic")
  @patch
  external void storeFloat64(
    int address,
    double value, {
    int align = 0,
    int offset = 0,
  });

  @pragma("wasm:intrinsic")
  @patch
  external void storeInt8(
    int address,
    int value, {
    int align = 0,
    int offset = 0,
  });
  @pragma("wasm:intrinsic")
  @patch
  external void storeInt16(
    int address,
    int value, {
    int align = 0,
    int offset = 0,
  });
  @pragma("wasm:intrinsic")
  @patch
  external void storeInt32(
    int address,
    int value, {
    int align = 0,
    int offset = 0,
  });
  @pragma("wasm:intrinsic")
  @patch
  external void storeInt64(
    int address,
    int value, {
    int align = 0,
    int offset = 0,
  });
}
