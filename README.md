# Apple Device Model Mapper

This repository provides a utility to map Apple device model identifiers (such as "iPhone17,1") to human-readable device names (such as "iPhone 16"). It supports both Objective-C and Swift languages for use in iOS, macOS, and other Apple platform projects.

## Features

- **Dual Language Support**: Available in both Objective-C and Swift
- **Comprehensive Device Coverage**: Includes iPhone, iPad, iPod, Apple TV, and Apple Watch models
- **Up-to-date**: Includes the latest device models (as of 2026)
- **Easy to Use**: Simple API for retrieving device information

## Supported Devices

### iPhone
- iPhone 2G to iPhone 16 Series
- All Pro and Plus models
- All SE generations

### iPad
- iPad (1st gen) to iPad (11th gen)
- iPad mini (1st gen) to iPad mini (7th gen)
- iPad Air (1st gen) to iPad Air (6th gen)
- iPad Pro models (all sizes and generations)

### iPod
- iPod touch (1st gen) to iPod touch (7th gen)

### Apple TV
- Apple TV (1st gen) to Apple TV 4K (4th gen)
- Apple TV HD

### Apple Watch
- Apple Watch (1st gen) to Apple Watch Series 10
- All SE generations
- All Ultra generations

## Usage

### Objective-C

1. Import the header file:
```objc
#import "DeviceModelMapper.h"
```

2. Get the device name:
```objc
NSString *deviceName = [DeviceModelMapper deviceName];
// Example output: "iPhone 16 Pro Max"
```

3. Get the device identifier:
```objc
NSString *deviceIdentifier = [DeviceModelMapper deviceIdentifier];
// Example output: "iPhone17,4"
```

### Swift

1. Import the module:
```swift
import Foundation
```

2. Get the device information:
```swift
// Get device name
let deviceName = DeviceInfo.name
// Example output: "iPhone 16 Pro Max"

// Get device identifier
let deviceIdentifier = DeviceInfo.identifier
// Example output: "iPhone17,4"

// Get device type
let deviceType = DeviceInfo.type
// Example output: .iPhone
```

## Files

- `DeviceModelMapper.h` - Objective-C header file
- `DeviceModelMapper.m` - Objective-C implementation
- `DeviceModelMapper.swift` - Swift implementation

## How to Update

To update the device mappings with new models:

1. Find the new device model identifier (e.g., "iPhone17,1")
2. Add the mapping to both `DeviceModelMapper.m` and `DeviceModelMapper.swift`
3. Follow the existing format for consistency

## Device Identifiers

Apple devices use unique model identifiers that can be retrieved using the `uname()` system call. This utility translates these identifiers into user-friendly names.

Example identifiers:
- `iPhone17,1` = iPhone 16
- `iPad15,1` = iPad mini (7th gen)
- `Watch8,1` = Apple Watch Series 10 - 41mm (GPS)
- `AppleTV15,1` = Apple TV 4K (4th gen)

## License

This project is open source and available under the MIT License.

## Contributing

Contributions are welcome! Please feel free to submit a Pull Request with updated device mappings or improvements.
