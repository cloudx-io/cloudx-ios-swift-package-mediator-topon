#import <CloudXTopOnMediator/CloudXTopOnMediator.h>

@interface CloudXTopOnMediatorPackageLoader : NSObject
@end

@implementation CloudXTopOnMediatorPackageLoader

+ (void)load {
    CloudXTopOnMediatorRegister();
}

@end
