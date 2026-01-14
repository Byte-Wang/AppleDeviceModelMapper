#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface DeviceModelMapper : NSObject
+ (NSString *)deviceName;
+ (NSString *)deviceIdentifier; // 返回如 iPhone16,2
@end

NS_ASSUME_NONNULL_END