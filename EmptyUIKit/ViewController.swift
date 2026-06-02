import UIKit
class ViewModel {
    enum State {
        case loading
        case loaded
        case error
        
        var title: String? {
            switch self {
            case .loaded:
                return "Loaded"
            case .loading:
                return "Loading"
            case .error:
                return nil
            }
        }
    }
    
    var updatedState: (() -> Void)?

    var state: State {
        didSet {
            updatedState?()
        }
    }
    
    init() {
        self.state = .loading
    }
    
    func fetchData() {
        //Fetch data or perform work. Update state
        self.state = .loaded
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

