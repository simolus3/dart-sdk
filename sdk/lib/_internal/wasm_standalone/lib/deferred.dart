// Copyright (c) 2022, the Dart project authors.  Please see the AUTHORS file
// for details. All rights reserved. Use of this source code is governed by a
// BSD-style license that can be found in the LICENSE file.

part of "internal_patch.dart";

/// Contains the set of entities (either modules or IDs) already loaded.
final Set<int> _loaded = {};

/// Only used when loading modules directly, will get populated by the compiler.
external ImmutableWasmArray<ImmutableWasmArray<WasmExternRef>> get _loadingMap;

/// Maps load id to (import uri, import prefix).
external ImmutableWasmArray<WasmExternRef> get _loadingMapNames;

Never get _unsupportedOnThisPlatform {
  throw UnsupportedError(
    'Deferred imports are not supported on WASM standalone',
  );
}

String _importUri(int loadId) => _unsupportedOnThisPlatform;
String _prefixName(int loadId) => _unsupportedOnThisPlatform;

int _loadIdInJson(int loadId) {
  // The load-id.json will contain 1-based indexing.
  return loadId + 1;
}

class DeferredLoadIdNotLoadedError extends Error implements NoSuchMethodError {
  final int loadId;

  DeferredLoadIdNotLoadedError(this.loadId);

  String toString() {
    if (minify) {
      return 'Deferred load id ${_loadIdInJson(loadId)} has not loaded.';
    }
    return 'Deferred library ${_importUri(loadId)} has not '
        'loaded ${_prefixName(loadId)}.';
  }
}

// NOTE: We'll inject a `@pragma('wasm:entry-point')` before TFA if we need this
// method at runtime.
bool checkLibraryIsLoadedFromLoadId(int loadId) {
  if (_loaded.contains(loadId)) {
    return true;
  }
  throw DeferredLoadIdNotLoadedError(loadId);
}

// NOTE: We'll inject a `@pragma('wasm:entry-point')` before TFA if we need this
// method at runtime.
Future<void> loadLibraryFromLoadId(int loadId) {
  return Future(() => _unsupportedOnThisPlatform);
}
