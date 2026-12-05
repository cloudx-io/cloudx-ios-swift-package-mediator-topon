import CloudXTopOnMediator
import CloudXTopOnMediatorPackage
import XCTest

final class CloudXTopOnMediatorSwiftTests: XCTestCase {
    func testMediatorIsLinkedAndRegistered() {
        XCTAssertEqual(CLXTopOnMediatorVersion, "6.5.94.0")
        XCTAssertNotNil(NSClassFromString("CLXTopOnMediatorMetadataProvider"))
    }
}
