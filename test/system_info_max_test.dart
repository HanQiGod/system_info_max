import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:system_info_max/system_info_max.dart';

void main() {
  const MethodChannel channel = MethodChannel('dev/system_info_max');

  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() {
    channel.setMockMethodCallHandler((MethodCall methodCall) async {
      return 42;
    });
  });

  tearDown(() {
    channel.setMockMethodCallHandler(null);
  });

  test('physicalMemory', () async {
    expect(await SystemInfoMax.physicalMemory, 42);
  });
}
