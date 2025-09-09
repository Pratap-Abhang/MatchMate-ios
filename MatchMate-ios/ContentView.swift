//
//  ContentView.swift
//  MatchMate-ios
//
//  Created by Pratap Eknath Abhang on 09/09/25.
//

import SwiftUI

struct ContentView: View {
    @StateObject private var viewModel = DIContainer.shared.makeUserViewModel()
    
    var body: some View {
        NavigationView {
            VStack {
                
                if viewModel.isLoading {
                    ProgressView("Loading...")
                        .progressViewStyle(CircularProgressViewStyle())
                        .padding()
                } else if let error = viewModel.errorMessage {
                    Text("Error: \(error)")
                        .foregroundColor(.red)
                        .padding()
                } else if let userData = viewModel.userResponse {
                    
                    List(userData) { user in
                        VStack(alignment: .leading, spacing: 4) {
                            Text(user.name)
                                .font(.headline)
                            Text("ID: \(user.id)")
                                .font(.subheadline)
                                .foregroundColor(.gray)
                        }
                        .padding(.vertical, 8)
                    }
                    .listStyle(PlainListStyle())
                    
                } else {
                    Text("No users available.")
                        .foregroundColor(.gray)
                        .padding()
                }
                
            }
            .navigationTitle("Users List")
            .task {
                await viewModel.getUserData(results: 10, page: 1, gender: "male")
            }
        }
    }
}


#Preview {
    ContentView()
}
