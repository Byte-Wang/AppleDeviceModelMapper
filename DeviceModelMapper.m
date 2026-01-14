#import "DeviceModelMapper.h"
#import <sys/utsname.h>

@implementation DeviceModelMapper

+ (NSString *)deviceIdentifier {
    struct utsname systemInfo;
    uname(&systemInfo);
    return [NSString stringWithCString:systemInfo.machine encoding:NSUTF8StringEncoding];
}

+ (NSDictionary<NSString *, NSString *> *)deviceMap {
    static NSDictionary *map = nil;
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        map = @{
            // MARK: - iPhone
            @"iPhone1,1": @"iPhone 2G",
            @"iPhone1,2": @"iPhone 3G",
            @"iPhone2,1": @"iPhone 3GS",
            @"iPhone3,1": @"iPhone 4",
            @"iPhone3,2": @"iPhone 4",
            @"iPhone3,3": @"iPhone 4",
            @"iPhone4,1": @"iPhone 4S",
            @"iPhone5,1": @"iPhone 5",
            @"iPhone5,2": @"iPhone 5",
            @"iPhone5,3": @"iPhone 5c",
            @"iPhone5,4": @"iPhone 5c",
            @"iPhone6,1": @"iPhone 5s",
            @"iPhone6,2": @"iPhone 5s",
            @"iPhone7,1": @"iPhone 6 Plus",
            @"iPhone7,2": @"iPhone 6",
            @"iPhone8,1": @"iPhone 6s",
            @"iPhone8,2": @"iPhone 6s Plus",
            @"iPhone8,4": @"iPhone SE (1st gen)",
            @"iPhone9,1": @"iPhone 7",
            @"iPhone9,2": @"iPhone 7 Plus",
            @"iPhone9,3": @"iPhone 7",
            @"iPhone9,4": @"iPhone 7 Plus",
            @"iPhone10,1": @"iPhone 8",
            @"iPhone10,2": @"iPhone 8 Plus",
            @"iPhone10,3": @"iPhone X",
            @"iPhone10,4": @"iPhone 8",
            @"iPhone10,5": @"iPhone 8 Plus",
            @"iPhone10,6": @"iPhone X",
            @"iPhone11,2": @"iPhone XS",
            @"iPhone11,4": @"iPhone XS Max",
            @"iPhone11,6": @"iPhone XS Max",
            @"iPhone11,8": @"iPhone XR",
            @"iPhone12,1": @"iPhone 11",
            @"iPhone12,3": @"iPhone 11 Pro",
            @"iPhone12,5": @"iPhone 11 Pro Max",
            @"iPhone12,8": @"iPhone SE (2nd gen)",
            @"iPhone13,1": @"iPhone 12 mini",
            @"iPhone13,2": @"iPhone 12",
            @"iPhone13,3": @"iPhone 12 Pro",
            @"iPhone13,4": @"iPhone 12 Pro Max",
            @"iPhone14,2": @"iPhone 13 Pro",
            @"iPhone14,3": @"iPhone 13 Pro Max",
            @"iPhone14,4": @"iPhone 13 mini",
            @"iPhone14,5": @"iPhone 13",
            @"iPhone14,6": @"iPhone SE (3rd gen)",
            @"iPhone14,7": @"iPhone 14",
            @"iPhone14,8": @"iPhone 14 Plus",
            @"iPhone15,2": @"iPhone 14 Pro",
            @"iPhone15,3": @"iPhone 14 Pro Max",
            @"iPhone15,4": @"iPhone 15",
            @"iPhone15,5": @"iPhone 15 Plus",
            @"iPhone16,1": @"iPhone 15 Pro",
            @"iPhone16,2": @"iPhone 15 Pro Max",
            @"iPhone17,3": @"iPhone 16",
            @"iPhone17,4": @"iPhone 16 Plus",
            @"iPhone17,1": @"iPhone 16 Pro",
            @"iPhone17,2": @"iPhone 16 Pro Max",
            @"iPhone17,5": @"iPhone 16e",
            @"iPhone18,1": @"iPhone 17 Pro",
            @"iPhone18,2": @"iPhone 17 Pro Max",
            @"iPhone18,3": @"iPhone 17",
            @"iPhone18,4": @"iPhone Air",

            // MARK: - iPad
            // Standard iPad models
            @"iPad1,1": @"iPad",
            @"iPad2,1": @"iPad 2",
            @"iPad2,2": @"iPad 2",
            @"iPad2,3": @"iPad 2",
            @"iPad2,4": @"iPad 2",
            @"iPad3,1": @"iPad 3",
            @"iPad3,2": @"iPad 3",
            @"iPad3,3": @"iPad 3",
            @"iPad3,4": @"iPad 4",
            @"iPad3,5": @"iPad 4",
            @"iPad3,6": @"iPad 4",
            @"iPad6,11": @"iPad 5",
            @"iPad6,12": @"iPad 5",
            @"iPad7,5": @"iPad 6",
            @"iPad7,6": @"iPad 6",
            @"iPad7,11": @"iPad 7",
            @"iPad7,12": @"iPad 7",
            @"iPad11,6": @"iPad 8",
            @"iPad11,7": @"iPad 8",
            @"iPad12,1": @"iPad 9",
            @"iPad12,2": @"iPad 9",
            @"iPad13,18": @"iPad 10",
            @"iPad13,19": @"iPad 10",
            @"iPad15,7": @"iPad (A16)",
            @"iPad15,8": @"iPad (A16)",
            
            // iPad Air models
            @"iPad4,1": @"iPad Air",
            @"iPad4,2": @"iPad Air",
            @"iPad4,3": @"iPad Air",
            @"iPad5,3": @"iPad Air 2",
            @"iPad5,4": @"iPad Air 2",
            @"iPad11,3": @"iPad Air 3",
            @"iPad11,4": @"iPad Air 3",
            @"iPad13,1": @"iPad Air 4",
            @"iPad13,2": @"iPad Air 4",
            @"iPad13,16": @"iPad Air 5",
            @"iPad13,17": @"iPad Air 5",
            @"iPad14,8": @"iPad Air 11-inch (M2)",
            @"iPad14,9": @"iPad Air 11-inch (M2)",
            @"iPad15,3": @"iPad Air 11-inch (M3)",
            @"iPad15,4": @"iPad Air 11-inch (M3)",
            @"iPad14,10": @"iPad Air 13-inch (M2)",
            @"iPad14,11": @"iPad Air 13-inch (M2)",
            @"iPad15,5": @"iPad Air 13-inch (M3)",
            @"iPad15,6": @"iPad Air 13-inch (M3)",
            
            // iPad Mini models
            @"iPad2,5": @"iPad Mini",
            @"iPad2,6": @"iPad Mini",
            @"iPad2,7": @"iPad Mini",
            @"iPad4,4": @"iPad Mini 2",
            @"iPad4,5": @"iPad Mini 2",
            @"iPad4,6": @"iPad Mini 2",
            @"iPad4,7": @"iPad Mini 3",
            @"iPad4,8": @"iPad Mini 3",
            @"iPad4,9": @"iPad Mini 3",
            @"iPad5,1": @"iPad Mini 4",
            @"iPad5,2": @"iPad Mini 4",
            @"iPad11,1": @"iPad Mini 5",
            @"iPad11,2": @"iPad Mini 5",
            @"iPad14,1": @"iPad Mini 6",
            @"iPad14,2": @"iPad Mini 6",
            @"iPad16,1": @"iPad Mini (A17 Pro)",
            @"iPad16,2": @"iPad Mini (A17 Pro)",
            
            // iPad Pro models
            @"iPad6,3": @"iPad Pro 9.7-inch",
            @"iPad6,4": @"iPad Pro 9.7-inch",
            @"iPad7,3": @"iPad Pro 10.5-inch",
            @"iPad7,4": @"iPad Pro 10.5-inch",
            @"iPad8,1": @"iPad Pro 11-inch",
            @"iPad8,2": @"iPad Pro 11-inch",
            @"iPad8,3": @"iPad Pro 11-inch",
            @"iPad8,4": @"iPad Pro 11-inch",
            @"iPad8,9": @"iPad Pro 11-inch 2",
            @"iPad8,10": @"iPad Pro 11-inch 2",
            @"iPad13,4": @"iPad Pro 11-inch 3",
            @"iPad13,5": @"iPad Pro 11-inch 3",
            @"iPad13,6": @"iPad Pro 11-inch 3",
            @"iPad13,7": @"iPad Pro 11-inch 3",
            @"iPad14,3": @"iPad Pro 11-inch (M2)",
            @"iPad14,4": @"iPad Pro 11-inch (M2)",
            @"iPad16,3": @"iPad Pro 11-inch (M4)",
            @"iPad16,4": @"iPad Pro 11-inch (M4)",
            @"iPad17,1": @"iPad Pro 11-inch (M5)",
            @"iPad17,2": @"iPad Pro 11-inch (M5)",
            @"iPad6,7": @"iPad Pro 12.9-inch",
            @"iPad6,8": @"iPad Pro 12.9-inch",
            @"iPad7,1": @"iPad Pro 12.9-inch 2",
            @"iPad7,2": @"iPad Pro 12.9-inch 2",
            @"iPad8,5": @"iPad Pro 12.9-inch 3",
            @"iPad8,6": @"iPad Pro 12.9-inch 3",
            @"iPad8,7": @"iPad Pro 12.9-inch 3",
            @"iPad8,8": @"iPad Pro 12.9-inch 3",
            @"iPad8,11": @"iPad Pro 12.9-inch 4",
            @"iPad8,12": @"iPad Pro 12.9-inch 4",
            @"iPad13,8": @"iPad Pro 12.9-inch 5",
            @"iPad13,9": @"iPad Pro 12.9-inch 5",
            @"iPad13,10": @"iPad Pro 12.9-inch 5",
            @"iPad13,11": @"iPad Pro 12.9-inch 5",
            @"iPad14,5": @"iPad Pro 12.9-inch (M2)",
            @"iPad14,6": @"iPad Pro 12.9-inch (M2)",
            @"iPad16,5": @"iPad Pro 13-inch (M4)",
            @"iPad16,6": @"iPad Pro 13-inch (M4)",
            @"iPad17,3": @"iPad Pro 13-inch (M5)",
            @"iPad17,4": @"iPad Pro 13-inch (M5)",

            // MARK: - iPod
            @"iPod1,1": @"iPod Touch",
            @"iPod2,1": @"iPod Touch 2",
            @"iPod3,1": @"iPod Touch 3",
            @"iPod4,1": @"iPod Touch 4",
            @"iPod5,1": @"iPod Touch 5",
            @"iPod7,1": @"iPod Touch 6",
            @"iPod9,1": @"iPod Touch 7",

            // MARK: - Apple TV
            @"AppleTV1,1": @"Apple TV 1",
            @"AppleTV2,1": @"Apple TV 2",
            @"AppleTV3,1": @"Apple TV 3",
            @"AppleTV3,2": @"Apple TV 3",
            @"AppleTV5,3": @"Apple TV 4",
            @"AppleTV6,2": @"Apple TV 4K",
            @"AppleTV11,1": @"Apple TV 4K 2",
            @"AppleTV14,1": @"Apple TV 4K 3",

            // MARK: - Apple Watch (虽非 iOS，但常被检测)
            @"Watch1,1": @"Apple Watch",
            @"Watch1,2": @"Apple Watch",
            @"Watch2,6": @"Apple Watch Series 1",
            @"Watch2,7": @"Apple Watch Series 1",
            @"Watch2,3": @"Apple Watch Series 2",
            @"Watch2,4": @"Apple Watch Series 2",
            @"Watch3,1": @"Apple Watch Series 3",
            @"Watch3,2": @"Apple Watch Series 3",
            @"Watch3,3": @"Apple Watch Series 3",
            @"Watch3,4": @"Apple Watch Series 3",
            @"Watch4,1": @"Apple Watch Series 4",
            @"Watch4,2": @"Apple Watch Series 4",
            @"Watch4,3": @"Apple Watch Series 4",
            @"Watch4,4": @"Apple Watch Series 4",
            @"Watch5,1": @"Apple Watch Series 5",
            @"Watch5,2": @"Apple Watch Series 5",
            @"Watch5,3": @"Apple Watch Series 5",
            @"Watch5,4": @"Apple Watch Series 5",
            @"Watch5,9": @"Apple Watch SE",
            @"Watch5,10": @"Apple Watch SE",
            @"Watch5,11": @"Apple Watch SE",
            @"Watch5,12": @"Apple Watch SE",
            @"Watch6,1": @"Apple Watch Series 6",
            @"Watch6,2": @"Apple Watch Series 6",
            @"Watch6,3": @"Apple Watch Series 6",
            @"Watch6,4": @"Apple Watch Series 6",
            @"Watch6,6": @"Apple Watch Series 7",
            @"Watch6,7": @"Apple Watch Series 7",
            @"Watch6,8": @"Apple Watch Series 7",
            @"Watch6,9": @"Apple Watch Series 7",
            @"Watch6,10": @"Apple Watch SE 2",
            @"Watch6,11": @"Apple Watch SE 2",
            @"Watch6,12": @"Apple Watch SE 2",
            @"Watch6,13": @"Apple Watch SE 2",
            @"Watch6,14": @"Apple Watch Series 8",
            @"Watch6,15": @"Apple Watch Series 8",
            @"Watch6,16": @"Apple Watch Series 8",
            @"Watch6,17": @"Apple Watch Series 8",
            @"Watch6,18": @"Apple Watch Ultra",
            @"Watch7,1": @"Apple Watch Series 9",
            @"Watch7,2": @"Apple Watch Series 9",
            @"Watch7,3": @"Apple Watch Series 9",
            @"Watch7,4": @"Apple Watch Series 9",
            @"Watch7,5": @"Apple Watch Ultra 2",
            @"Watch7,8": @"Apple Watch Series 10",
            @"Watch7,9": @"Apple Watch Series 10",
            @"Watch7,10": @"Apple Watch Series 10",
            @"Watch7,11": @"Apple Watch Series 10",
            @"Watch7,12": @"Apple Watch Ultra 3",
            @"Watch7,17": @"Apple Watch Series 11",
            @"Watch7,18": @"Apple Watch Series 11",
            @"Watch7,19": @"Apple Watch Series 11",
            @"Watch7,20": @"Apple Watch Series 11",
            @"Watch7,13": @"Apple Watch SE 3",
            @"Watch7,14": @"Apple Watch SE 3",
            @"Watch7,15": @"Apple Watch SE 3",
            @"Watch7,16": @"Apple Watch SE 3",

            // MARK: - Simulator
            @"i386":     @"Simulator",
            @"x86_64":   @"Simulator",
            @"arm64":    @"Simulator (Apple Silicon)",
            
            // MARK: - HomePod
            @"AudioAccessory1,1": @"HomePod",
            @"AudioAccessory1,2": @"HomePod",
            @"AudioAccessory5,1": @"HomePod mini",
        };
    });
    return map;
}

+ (NSString *)deviceName {
    NSString *identifier = [self deviceIdentifier];
    NSString *name = self.deviceMap[identifier];
    return name ?: [NSString stringWithFormat:@"Unknown Device (%@)", identifier];
}

+ (DeviceType)deviceType {
    NSString *identifier = [self deviceIdentifier];
    if ([identifier hasPrefix:@"iPhone"]) {
        return DeviceTypeiPhone;
    } else if ([identifier hasPrefix:@"iPad"]) {
        return DeviceTypeiPad;
    } else if ([identifier hasPrefix:@"iPod"]) {
        return DeviceTypeiPod;
    } else if ([identifier hasPrefix:@"AppleTV"]) {
        return DeviceTypeAppleTV;
    } else if ([identifier hasPrefix:@"Watch"]) {
        return DeviceTypeAppleWatch;
    } else if ([identifier isEqualToString:@"i386"] || [identifier isEqualToString:@"x86_64"] || [identifier isEqualToString:@"arm64"]) {
        return DeviceTypeSimulator;
    }
    return DeviceTypeUnknown;
}

@end