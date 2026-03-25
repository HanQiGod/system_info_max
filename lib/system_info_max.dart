import 'dart:async';

import 'package:flutter/services.dart';

/// [SystemInfoMax] is to get the running device information.
class SystemInfoMax {
  static const MethodChannel _channel = MethodChannel('dev/system_info_max');

  /// Returns an [int] device physical memory in Megabytes
  static Future<int?> get physicalMemory async {
    final int? ramSize = await _channel.invokeMethod('getMemorySpace');
    return ramSize;
  }
}
