import UIKit

@main
final class AppDelegate: UIResponder, UIApplicationDelegate {

    var window: UIWindow?

    func application(
        _ application: UIApplication,
        didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
    ) -> Bool {
        window = UIWindow(frame: UIScreen.main.bounds)

        let mainVC = MainViewController()
        let navController = UINavigationController(rootViewController: mainVC)
        navController.navigationBar.isHidden = true

        window?.rootViewController = navController
        window?.makeKeyAndVisible()

        return true
    }
}
