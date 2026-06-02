import XCTest
@testable import EmptyUIKit

final class MockService: ServiceProtocol {
    var dataToReturn: [String]?
    var errorToThrow: Service.ServiceError?
    func fetchData() async throws -> [String] {
        
        if let error = errorToThrow {
            throw error
        }
        
        if let data = dataToReturn {
            return data
        }
       
        return []
    }
}
final class EmptyUIKitTests: XCTestCase {

    override func setUpWithError() throws {
        // Put setup code here. This method is called before the invocation of each test method in the class.
    }

    override func tearDownWithError() throws {
        // Put teardown code here. This method is called after the invocation of each test method in the class.
    }
    func testViewModel_FetchThrowsError_UpdatesStateWithError() throws {
        
        let mockService = MockService()
        mockService.errorToThrow = .unknown
        let viewModel = ViewModel(service: mockService)
        var capturedStates: [ViewModel.State] = []
        let expectation = expectation(description: "Update state called")
        
        viewModel.updatedState = {
            capturedStates.append(viewModel.state)
            if capturedStates.count == 2 {
                expectation.fulfill()
            }
        }
        
        viewModel.fetchData()
        
        waitForExpectations(timeout: 5.0)
        
        XCTAssertEqual(capturedStates, [.loading, .error])
    }
    func testViewModel_Fetch_UpdatesStateWithLoaded() throws {
        
        let mockService = MockService()
        mockService.dataToReturn = ["Data"]
        let viewModel = ViewModel(service: mockService)
        var capturedStates: [ViewModel.State] = []
        let expectation = expectation(description: "Update state called")
        
        viewModel.updatedState = {
            capturedStates.append(viewModel.state)
            if capturedStates.count == 2 {
                expectation.fulfill()
            }
        }
        
        viewModel.fetchData()
        
        waitForExpectations(timeout: 5.0)
        
        XCTAssertEqual(capturedStates, [.loading, .loaded(["Data"])])
    }
}
