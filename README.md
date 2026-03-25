# system_info_max

A Flutter plugin to get device Random Access Memory (RAM) size.

# 技术支持邮箱(1539841933@qq.com)。

## Getting Started

This project is a starting point for a Flutter
[plug-in package](https://flutter.dev/developing-packages/),
a specialized package that includes platform-specific implementation code for
Android and/or iOS.

## How to use?

**Basic example:**

Step 1:

```dart
import 'package:system_info_max/system_info_max.dart';
```

Step 2:

```dart
void getDeviceMemory() async {
    int? deviceMemory = await SystemInfoMax.physicalMemory; // returns in MB
}
```
