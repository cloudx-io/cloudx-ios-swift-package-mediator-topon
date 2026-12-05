@import CloudXTopOnMediator;
@import CloudXTopOnMediatorPackage;
@import XCTest;

@interface CloudXTopOnMediatorObjCTests : XCTestCase
@end

@implementation CloudXTopOnMediatorObjCTests

- (void)testMediatorIsLinkedAndRegistered {
    XCTAssertEqualObjects(CLXTopOnMediatorVersion, @"6.5.94.0");
    XCTAssertNotNil(NSClassFromString(@"CLXTopOnMediatorMetadataProvider"));
}

@end
