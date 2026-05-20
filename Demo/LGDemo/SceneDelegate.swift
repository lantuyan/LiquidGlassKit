import UIKit

class SceneDelegate: UIResponder, UIWindowSceneDelegate {
    var window: UIWindow?

    func scene(_ scene: UIScene, willConnectTo session: UISceneSession, options connectionOptions: UIScene.ConnectionOptions) {
        guard let scene = scene as? UIWindowScene else { return }
        let window = UIWindow(windowScene: scene)
        let mode: DemoViewController.Mode = CommandLine.arguments.contains("--native") ? .native : .custom
        window.rootViewController = DemoViewController(mode: mode)
        self.window = window
        window.makeKeyAndVisible()
    }
}
