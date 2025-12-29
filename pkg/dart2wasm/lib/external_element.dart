import 'package:wasm_builder/wasm_builder.dart' as ir;

final class ImportName {
  final String moduleName;
  final String itemName;

  ImportName(this.moduleName, this.itemName);

  factory ImportName.deserialize(Object source) {
    final [module, item] = (source as List).cast<String>();
    return ImportName(module, item);
  }

  Object? serialize() => [moduleName, itemName];
}

abstract base class ExternSource<T extends Object> {
  Map<String, Object?> serialize();

  T instantiate(ir.ModuleBuilder module);

  static ExternSource deserialize(Object source) {
    final asMap = source as Map<String, Object?>;
    return switch (asMap['type']) {
      'memory' => MemorySource.deserialize(asMap),
      _ => throw ArgumentError.value(source, 'source', 'Invalid extern'),
    };
  }
}

final class MemorySource extends ExternSource<ir.Memory> {
  final ImportName? import;
  final int minSize;
  final int? maxSize;

  MemorySource({this.import, required this.minSize, this.maxSize});

  factory MemorySource.deserialize(Map<String, Object?> source) {
    final {
      'import': import as List?,
      'minSize': minSize as int,
      'maxSize': maxSize as int?
    } = source;

    return MemorySource(
        import: import == null ? null : ImportName.deserialize(import),
        minSize: minSize,
        maxSize: maxSize);
  }

  @override
  Map<String, Object?> serialize() {
    return {
      'type': 'memory',
      'import': import?.serialize(),
      'minSize': minSize,
      'maxSize': maxSize,
    };
  }

  @override
  ir.Memory instantiate(ir.ModuleBuilder module) {
    if (import case final import?) {
      return module.memories
          .import(import.moduleName, import.itemName, false, minSize, maxSize);
    } else {
      return module.memories.define(false, minSize, maxSize);
    }
  }
}
