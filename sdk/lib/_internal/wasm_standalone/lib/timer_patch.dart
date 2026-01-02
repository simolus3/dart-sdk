// Copyright (c) 2025, the Dart project authors.  Please see the AUTHORS file
// for details. All rights reserved. Use of this source code is governed by a
// BSD-style license that can be found in the LICENSE file.

part of 'async_patch.dart';

@patch
class Timer {
  @patch
  static Timer _createTimer(Duration duration, void callback()) {
    return _OneShotTimer(duration, callback);
  }

  @patch
  static Timer _createPeriodicTimer(
    Duration duration,
    void callback(Timer timer),
  ) {
    return _PeriodicTimer(duration, callback);
  }
}

abstract class _Timer implements Timer {
  final int _microseconds;
  int _tick;
  WasmExternRef? _handle;

  @override
  int get tick => _tick;

  @override
  bool get isActive => _handle != null;

  _Timer(Duration duration)
    : _microseconds = duration.inMicroseconds,
      _tick = 0,
      _handle = null {
    _schedule();
  }

  void _schedule();

  @override
  void cancel() {
    if (!_handle.isNull) {
      rt.clearSchedule(_handle);
      _handle = WasmExternRef.nullRef;
    }
  }
}

class _OneShotTimer extends _Timer {
  final void Function() _callback;

  _OneShotTimer(Duration duration, this._callback) : super(duration);

  @override
  void _schedule() {
    _handle = rt.scheduleAfterMicros(
      _microseconds.toWasmI64(),
      rt.runCallback0,
      WasmAnyRef.fromObject(() {
        _tick++;
        _handle = null;
        _callback();
      }),
    );
  }
}

class _PeriodicTimer extends _Timer {
  final void Function(Timer) _callback;

  _PeriodicTimer(Duration duration, this._callback) : super(duration);

  @override
  void _schedule() {
    final int start = rt.currentTimeMicros().toInt();
    _handle = rt.scheduleRepeated(
      _microseconds.toWasmI64(),
      rt.runCallback0,
      WasmAnyRef.fromObject(() {
        _tick++;
        if (_microseconds > 0) {
          final int duration = rt.currentTimeMicros().toInt() - start;
          if (duration > _tick * _microseconds) {
            _tick = duration ~/ _microseconds;
          }
        }
        _callback(this);
      }),
    );
  }
}

@patch
class _AsyncRun {
  @patch
  static void _scheduleImmediate(void callback()) {
    rt.queueMicrotask(rt.runCallback0, WasmAnyRef.fromObject(callback));
  }
}
