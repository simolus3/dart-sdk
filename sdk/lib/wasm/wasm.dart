// Copyright (c) 2025, the Dart project authors.  Please see the AUTHORS file
// for details. All rights reserved. Use of this source code is governed by a
// BSD-style license that can be found in the LICENSE file.

/// Access to WebAssembly-specific constructs.
///
/// This library allows a Dart program compiled to WebAssembly to interact with
/// constructs such as linear memories or custom imports.
library dart.wasm;

/// An instance of linear memory available to this WebAssembly module.
///
/// ## Using memories
///
/// By default, compiling Dart to WebAssembly does not create a memory instance
/// (since Dart uses garbage collected types for everything instead). Especially
/// when interacting with other modules written in languages based on linear
/// memory though, it is necessary to access a linear memory instance from Dart.
///
/// This class provides methods to load and store values at certain positions in
/// linear memory (e.g. [loadInt8] and [storeInt8]), to inspect the [size] of
/// memory and to [grow] it (for memory instances with support for that).
///
/// In WebAssembly, instructions can't be polymorphic with regards to the memory
/// instance they operate on: Each `i8.load` instruction has the target memory
/// instance encoded into it.
/// This also restricts how memory instances can be used in Dart: Every call
/// must use a top-level getter defining the memory as a receiver. It is not
/// allowed to call methods on other instances of [Memory]:
///
/// ```dart
/// @MemoryType(limits: Limits(1, 10))
/// external Memory get additionalMemory;
///
/// void main() {
///   // Allowed: Direct access to memory instance
///   print(additionalMemory.size);
///
///   // Not allowed: Loading a reference to the memory instance.
///   useMemory(additionalMemory);
/// }
///
/// void useMemory(Memory memory) {
///   // Not allowed: Dynamic memory instance.
///   memory.loadInt32(0, 1337);
/// }
/// ```
///
/// Further, tearing-off methods from [Memory] is a compile-time error.
///
/// ## Obtaining memory instances
///
/// To access linear memory, a [Memory] instance needs to be defined or
/// imported.
///
/// To define a memory instance, use a top-level getter defined as `external`
/// and with a [MemoryType] annotation:
///
/// ```dart
/// @MemoryType(limits: Limits(1, 10))
/// external Memory get additionalMemory;
/// ```
///
/// Memory instances can also be imported from the host environment by
/// annotating such getter with [Import.memory]:
///
/// ```dart
/// @Import.memory('foo', 'mem', MemoryType(limits: Limits(1, 10)))
/// external Memory get mySecondMemory;
/// ```
///
/// ## Restrictions
///
/// Note that only 32-bit [Memory] instances are supported by Dart at the
/// moment.
@pragma("wasm:entry-point")
final class Memory {
  Memory._();

  /// Returns the size of this memory instance in units of [pageSize]
  /// (65536 bytes).
  external int get size;

  /// Grows the size of this memory instance by the amount of [pages].
  ///
  /// This returns the old size (also in units of [pageSize]) if growing this
  /// memory instance was successful, or `-1` otherwise (e.g. due to an
  /// out-of-memory error).
  external int grow(int pages);

  /// Copies the byte [value] to the memory region from [startOffset] to
  /// [startOffset] plus [length] (exclusive).
  ///
  /// This causes a WebAssembly trap if the target region is out-of-bounds for
  /// this memory.
  external void fill(int value, int startOffset, int length);

  /// The floating point number represented by the four bytes at the specified
  /// [address] (plus [offset]) in this memory, in IEEE 754 single-precision
  /// binary floating-point format (binary32).
  ///
  /// The [address] must be non-negative, and `address + offset + 4` must be
  /// less than or equal to the length of this memory. This is not verified in
  /// Dart, the call will cause a trap for illegal offsets.
  ///
  /// If set, [offset] is added to the [address] before accessing memory. For
  /// compile-time constants, this may translate into an optimized
  /// representation in bytecode.
  ///
  /// [align] is an optional hint to the compiler and runtime indicating that
  /// `address` + `offset` = 0 (mod 2<sup>[align]</sup>). This methods defaults
  /// to unaligned access, but setting [align] to `2` may improve performance on
  /// some architectures.
  external int loadFloat32(int address, {int align = 0, int offset = 0});
  external int loadFloat64(int address, {int align = 0, int offset = 0});

  external int loadInt8(int address, {int align = 0, int offset = 0});
  external int loadInt16(int address, {int align = 0, int offset = 0});
  external int loadInt32(int address, {int align = 0, int offset = 0});
  external int loadInt64(int address, {int align = 0, int offset = 0});

  external int loadUint8(int address, {int align = 0, int offset = 0});
  external int loadUint16(int address, {int align = 0, int offset = 0});
  external int loadUint32(int address, {int align = 0, int offset = 0});

  external void storeFloat32(
    int address,
    double value, {
    int align = 0,
    int offset = 0,
  });
  external void storeFloat64(
    int address,
    double value, {
    int align = 0,
    int offset = 0,
  });

  external void storeInt8(
    int address,
    int value, {
    int align = 0,
    int offset = 0,
  });
  external void storeInt16(
    int address,
    int value, {
    int align = 0,
    int offset = 0,
  });
  external void storeInt32(
    int address,
    int value, {
    int align = 0,
    int offset = 0,
  });
  external void storeInt64(
    int address,
    int value, {
    int align = 0,
    int offset = 0,
  });

  /// The size of a memory page in bytes, 65536.
  static const pageSize = 65536;
}

/// A [memory type] in WebAssembly, describing the address range and [Limits]
/// for memory instances.
///
/// Dart currently only supports 32-bit memory instances.
///
/// [memory type]: https://webassembly.github.io/spec/core/syntax/types.html#memory-types
final class MemoryType {
  /// Minimum and optional maximum size for the memory.
  final Limits limits;

  const MemoryType({required this.limits});
}

/// Limits for the size of memories or tables in WebAssembly.
final class Limits {
  /// The minimum size for the memory instance (in units of WebAssembly pages).
  final int minimum;

  /// An optional maximum size for the instance (in units of WebAsembly pages).
  final int? maximum;

  const Limits(this.minimum, [this.maximum]);
}

/// An annotation describing a top-level variable referencing an imported
/// WebAssembly element.
///
/// This class provides a constructor for each type of element that can be
/// imported into the compiled WebAssembly module.
/// For instance, an [Import.memory] annotation declares a [Memory] instance to
/// import into the module.
final class Import {
  /// The name for the module from which an item should be imported.
  final String moduleName;

  /// The name of the element to import.
  final String itemName;

  final Object _externType;

  /// An annotation on a field declaring a [Memory] instance to be imported into
  /// the compiled WebAssembly module.
  ///
  /// For example, this declares a memory instance to import from `foo.mem`,
  /// where the instance allows memories between 1 and 10 pages in size:
  ///
  /// ```dart
  /// @Import.memory('foo', 'mem', MemoryType(limits: Limits(1, 10)))
  /// external Memory get importedMemory;
  /// ```
  const Import.memory(
    this.moduleName,
    this.itemName,
    MemoryType this._externType,
  );
}
