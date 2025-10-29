//
//  Nonstop1App.swift
//  Nonstop1
//
//  Created by Haris Mirza on 10/24/25.
//


import SwiftUI

@main
struct Nonstop1App: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
    }
}

struct ContentView: View {
    var body: some View {
        TabView {
            HomeTab()
                .tabItem {
                    Label("Home", systemImage: "house.fill")
                }
            
            HelperView()
                .tabItem {
                    Label("Helper", systemImage: "person.crop.circle.fill")
                }
            
            ClaimsView()
                .tabItem {
                    Label("Claims", systemImage: "doc.text.magnifyingglass")
                }
        }
    }
}
