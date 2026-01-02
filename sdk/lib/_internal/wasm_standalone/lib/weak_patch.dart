// Copyright (c) 2025, the Dart project authors.  Please see the AUTHORS file
// for details. All rights reserved. Use of this source code is governed by a
// BSD-style license that can be found in the LICENSE file.

import 'dart:_internal' show patch, unsafeCast;
import 'dart:_wasm';
import 'dart:_runtime' as rt;

void _checkValidWeakTarget(Object object) {
  if ((object is bool) ||
      (object is num) ||
      (object is String) ||
      (object is Record)) {
    throw ArgumentError.value(
      object,
      "A string, number, boolean, record, Pointer, Struct or Union "
      "can't be a weak target",
    );
  }
}

@patch
class Expando<T extends Object> {
  final WasmExternRef _jsWeakMap;

  @patch
  Expando([String? name]) : name = name, _jsWeakMap = rt.weakMapNew();

  @patch
  T? operator [](Object object) {
    _checkValidWeakTarget(object);

    final value = rt
        .weakMapGet(_jsWeakMap, WasmAnyRef.fromObject(object).externalize())
        .internalize()
        ?.toObject();

    return unsafeCast(value);
  }

  @patch
  void operator []=(Object object, T? value) {
    _checkValidWeakTarget(object);

    final target = WasmAnyRef.fromObject(object).externalize();
    final externValue = value == null
        ? null.externalize()
        : WasmAnyRef.fromObject(value).externalize();

    rt.weakMapSet(_jsWeakMap, target, externValue);
  }
}

@patch
class WeakReference<T extends Object> {
  @patch
  factory WeakReference(T target) {
    _checkValidWeakTarget(target);
    return _WeakReferenceWrapper<T>(target);
  }
}

class _WeakReferenceWrapper<T extends Object> implements WeakReference<T> {
  final WasmExternRef _ref;
  _WeakReferenceWrapper(T target)
    : _ref = rt.weakRefNew(WasmAnyRef.fromObject(target).externalize());
  T? get target => unsafeCast(rt.weakRefGet(_ref).internalize());
}

@patch
class Finalizer<T> {
  @patch
  factory Finalizer(void Function(T) object) {
    return _FinalizationRegistryWrapper<T>(object);
  }
}

class _FinalizationRegistryWrapper<T> implements Finalizer<T> {
  final WasmExternRef _jsFinalizationRegistry;

  _FinalizationRegistryWrapper(void Function(T) callback)
    : _jsFinalizationRegistry = rt.finalizationRegistryNew(
        rt.runCallback1,
        WasmAnyRef.fromObject((WasmExternRef? peer) {
          callback(peer.internalize()?.toObject() as T);
        }),
      );

  void attach(Object value, T peer, {Object? detach}) {
    _checkValidWeakTarget(value);
    rt.finalizationRegistryAttach(
      _jsFinalizationRegistry,
      switch (peer) {
        null => WasmExternRef.nullRef,
        final target => WasmAnyRef.fromObject(target).externalize(),
      },
      switch (detach) {
        null => WasmExternRef.nullRef,
        final token => WasmAnyRef.fromObject(token).externalize(),
      },
    );
  }

  void detach(Object detach) {
    _checkValidWeakTarget(detach);
    rt.finalizationRegistryDetach(
      _jsFinalizationRegistry,
      WasmAnyRef.fromObject(detach).externalize(),
    );
  }
}
