//
//  FireBaseAuthDemoApp.swift
//  FireBaseAuthDemo
//
//  Created by Jeremy Douds on 4/19/26.
//

import SwiftUI

@main
struct FirebaseAuthDemoApp: App {
    @UIApplicationDelegateAdaptor(AppDelegate.self) var delegate
    @StateObject private var authVM = AuthViewModel()

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(authVM)
        }
    }
}
