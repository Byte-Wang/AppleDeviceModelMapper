#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

typedef NS_ENUM(NSInteger, DeviceType) {
    DeviceTypeiPhone,
    DeviceTypeiPad,
    DeviceTypeiPod,
    DeviceTypeAppleTV,
    DeviceTypeAppleWatch,
    DeviceTypeSimulator,
    DeviceTypeUnknown
};

@interface DeviceModelMapper : NSObject
+ (NSString *)deviceName;
+ (NSString *)deviceIdentifier; // 返回如 iPhone16,2
+ (DeviceType)deviceType;
@end

NS_ASSUME_NONNULL_END