# Apple Device Model Mapper

> 用于将苹果设备的内部型号（如 "iPhone17,1"）映射为用户友好的设备名称（如 "iPhone 16 Pro"）

> A tool to map Apple device internal models (e.g., "iPhone17,1") to user-friendly device names (e.g., "iPhone 16 Pro")

## 安装 | Installation

将以下文件添加到您的项目中：

- `DeviceModelMapper.h` 和 `DeviceModelMapper.m` (Objective-C)
- `DeviceModelMapper.swift` (Swift)

## 使用方法 | Usage

### Objective-C

```objc
// 导入头文件
#import "DeviceModelMapper.h"

// 获取设备名称
NSString *deviceName = [DeviceModelMapper deviceName];
NSLog(@"当前设备: %@", deviceName);

// 获取设备型号
NSString *deviceModel = [DeviceModelMapper deviceIdentifier];
NSLog(@"设备型号: %@", deviceModel);

// 获取设备类型
DeviceType deviceType = [DeviceModelMapper deviceType];
```

### Swift

```swift
// 导入模块
import Foundation

// 获取设备名称
let deviceName = DeviceModelMapper.deviceName
print("当前设备: \(deviceName)")

// 获取设备型号
let deviceModel = DeviceModelMapper.deviceIdentifier
print("设备型号: \(deviceModel)")

// 获取设备类型
let deviceType = DeviceModelMapper.deviceType

// 兼容旧版本API（可选）
let legacyDeviceName = DeviceModelMapper.name
let legacyDeviceType = DeviceModelMapper.type
let legacyIdentifier = DeviceModelMapper.identifier
```

## 支持设备 | Supported Devices

- **iPhone** (iPhone 2G 至 iPhone 17 Air)
- **iPad** (标准款、Air、Mini、Pro 系列)
- **iPod** (iPod Touch 1 至 7 代)
- **Apple TV** (Apple TV 1 至 4K 3)
- **Apple Watch** (Series 1 至 11、SE、Ultra 系列)
