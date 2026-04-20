//
//  HomeView.swift
//  FireBaseAuthDemo
//
//  Created by Jeremy Douds on 4/19/26.
//

import SwiftUI
import FirebaseAuth

struct HomeView: View {
    @EnvironmentObject var authVM: AuthViewModel

    var body: some View {
        NavigationStack {
            VStack(spacing: 20) {
                Text("Home")
                    .font(.largeTitle)
                    .bold()

                Text("You are logged in.")
                    .font(.title3)

                if let email = authVM.user?.email {
                    Text("Signed in as: \(email)")
                        .foregroundColor(.secondary)
                }

                Button("Log Out") {
                    authVM.signOut()
                }
                .buttonStyle(.borderedProminent)

                if !authVM.errorMessage.isEmpty {
                    Text(authVM.errorMessage)
                        .foregroundColor(.red)
                        .multilineTextAlignment(.center)
                }

                Spacer()
            }
            .padding()
            .navigationTitle("Home")
        }
    }
}
