//
//  AppDelegate.swift
//  MTSI
//
//  Created by Frank Yang on 7/21/24.
//

import UIKit

//@UIApplicationMain
class AppDelegate: UIResponder, UIApplicationDelegate {
    
    var stuffedAnimal = StuffedAnimal.shared
    
    var window: UIWindow?

    // Called when the app has finished launching
    func application(_ application: UIApplication,
                     didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?) -> Bool {
        print("App has started!")
        // Your initialization code here
        
//        stuffedAnimal.startWebSocket() 
        
        return true
    }

    // Other AppDelegate methods...
    
    private func initializeWebSocket() {
        // Your WebSocket initialization and connection code here
    }
}
