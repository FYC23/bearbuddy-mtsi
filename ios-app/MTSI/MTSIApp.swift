//
//  MTSIApp.swift
//  MTSI
//
//  Created by Frank Yang on 7/20/24.
//

import SwiftUI

@main
struct MTSIApp: App {
//    @StateObject private var stuffedAnimal = StuffedAnimal()
    
    @StateObject private var stuffedAnimal = StuffedAnimal.shared
    
    @UIApplicationDelegateAdaptor(AppDelegate.self) var appDelegate
    
    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(stuffedAnimal)
        }
    }
}
