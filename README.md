# Apple Device Model Mapper

> 用于将苹果设备的内部型号（如 "iPhone17,1"）映射为用户友好的设备名称（如 "iPhone 16 Pro"）

> A tool to map Apple device internal models (e.g., "iPhone17,1") to user-friendly device names (e.g., "iPhone 16 Pro")

## 功能特点 | Features

- ✅ 支持 Objective-C 和 Swift 双语言实现
- ✅ 全面覆盖 iPhone、iPad、iPod、Apple TV、Apple Watch 等设备
- ✅ 包含最新的苹果设备型号映射
- ✅ 简单易用的 API 接口

## 支持设备 | Supported Devices

- **iPhone** (iPhone 2G 至 iPhone 17 Air)
- **iPad** (标准款、Air、Mini、Pro 系列)
- **iPod** (iPod Touch 1 至 7 代)
- **Apple TV** (Apple TV 1 至 4K 3)
- **Apple Watch** (Series 1 至 11、SE、Ultra 系列)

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

// 获取设备类型
DeviceType deviceType = [DeviceModelMapper deviceType];
```

### Swift

```swift
// 导入模块
import Foundation

// 获取设备名称
let deviceName = DeviceModelMapper.name
print("当前设备: \(deviceName)")

// 获取设备类型
let deviceType = DeviceModelMapper.type
```

## 文件结构 | File Structure

```
AppleDeviceModelMapper/
├── DeviceModelMapper.h      # Objective-C 头文件
├── DeviceModelMapper.m      # Objective-C 实现
├── DeviceModelMapper.swift  # Swift 实现
└── README.md               # 项目说明文档
```

## 更新日志 | Changelog

### 2026-01-14
- 更新了 iPhone 16 系列设备映射
- 补充了 iPad Pro (M4/M5)、iPad Air (M2/M3) 等最新 iPad 型号
- 更新了 Apple Watch Series 11、SE 3、Ultra 3 型号
- 优化了设备命名格式的一致性

## 如何贡献 | How to Contribute

1. Fork 本仓库
2. 创建您的特性分支 (`git checkout -b feature/AmazingFeature`)
3. 提交您的更改 (`git commit -m 'Add some AmazingFeature'`)
4. 推送到分支 (`git push origin feature/AmazingFeature`)
5. 开启一个 Pull Request

## 更新设备映射 | Update Device Mapping

当苹果发布新设备时，您可以通过以下方式更新映射表：

1. 找到新设备的内部型号（如 "iPhone18,1"）
2. 在 `DeviceModelMapper.m` 和 `DeviceModelMapper.swift` 中添加对应的映射条目
3. 保持两个文件的映射内容一致

## 许可证 | License

本项目采用 MIT 许可证 - 查看 [LICENSE](LICENSE) 文件了解详情

## 联系方式 | Contact

如有问题或建议，欢迎提交 Issue 或 Pull Request。