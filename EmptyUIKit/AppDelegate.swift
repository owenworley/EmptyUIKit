import UIKit

@main
class AppDelegate: UIResponder, UIApplicationDelegate {
    
    
    var window: UIWindow?
    
    func application(_ application: UIApplication, didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?) -> Bool {
           
        let viewController = UIStoryboard(name: "Main", bundle: nil).instantiateInitialViewController() as? ViewController
        let rootVC = UINavigationController(rootViewController: viewController!)
   
        rootVC.view.backgroundColor = .white
        rootVC.navigationBar.prefersLargeTitles = true
        rootVC.navigationBar.barTintColor = .white
        rootVC.navigationBar.isTranslucent = false
        
        viewController?.viewModel = ViewModel()
        
        self.window?.rootViewController = rootVC
        self.window?.makeKeyAndVisible()
        return true
    }
}

