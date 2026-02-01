import UIKit
import FirebaseCore
import FirebaseFirestore
//import IQKeyboardManagerSwift

@UIApplicationMain
class AppDelegate: UIResponder, UIApplicationDelegate {

    func application(
        _ application: UIApplication,
        didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
    ) -> Bool {

        FirebaseApp.configure()
        let _ = Firestore.firestore()

//        IQKeyboardManager.shared.isEnabled = true
      

        return true
    }
}
