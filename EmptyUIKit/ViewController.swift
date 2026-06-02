import UIKit
class ViewModel {
    enum State: Equatable {
        case loading
        case loaded([String])
        case error
        
        var title: String? {
            switch self {
            case .loaded:
                return "Loaded"
            case .loading:
                return "Loading"
            case .error:
                return "Error"
            }
        }
    }
    
    let service: ServiceProtocol
    
    var updatedState: (() -> Void)?

    var state: State {
        didSet {
            updatedState?()
        }
    }
    
    init(service: ServiceProtocol = Service()) {
        self.state = .loading
        self.service = service
    }
    
    func fetchData() {
        //Fetch data or perform work. Update state
        Task {
            self.state = .loading
            do {
                let data = try await service.fetchData()
                self.state = .loaded(data)
            }
            catch {
                self.state = .error
            }
        }
    }
}
class ViewController: UIViewController {

    var viewModel: ViewModel!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        title = "ViewController"
        updateFromViewModel()
        bindViewModel()
        viewModel.fetchData()
        // Do any additional setup after loading the view.
    }

    private func bindViewModel() {
        viewModel.updatedState = { [weak self] in
            guard let self else { return }
            DispatchQueue.main.async {
                self.updateFromViewModel()
            }
        }
    }

    private func updateFromViewModel() {
        let state = viewModel.state
        title = state.title
        
        switch state {
        case .loading:
            break
        case .loaded:
            break
        case .error:
            break
        }
    }
}

