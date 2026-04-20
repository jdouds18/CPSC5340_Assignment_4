//
//  ContentView.swift
//  FireBaseAuthDemo
//
//  Created by Jeremy Douds on 4/19/26.
//

import SwiftUI

struct ContentView: View {
    @EnvironmentObject var authVM: AuthViewModel

    var body: some View {
        Group {
            if authVM.user != nil {
                HomeView()
            } else {
                NavigationStack {
                    LoginView()
                }
            }
        }
    }
}
