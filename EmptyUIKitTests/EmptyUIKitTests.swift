import XCTest
@testable import EmptyUIKit

final class EmptyUIKitTests: XCTestCase {

    override func setUpWithError() throws {
        // Put setup code here. This method is called before the invocation of each test method in the class.
    }

    override func tearDownWithError() throws {
        // Put teardown code here. This method is called after the invocation of each test method in the class.
    }

    func testViewModel_Fetch_UpdatesStateWithLoaded() throws {
        let viewModel = ViewModel()
        var capturedState: ViewModel.State?
        let expectation = expectation(description: "Update state called")
        
        viewModel.updatedState = {
            capturedState = viewModel.state
            expectation.fulfill()
        }
        
        viewModel.fetchData()
        
        waitForExpectations(timeout: 0.1)
        
        XCTAssertEqual(capturedState, .loaded)
    }
}
