//
//  HelperView.swift
//  Nonstop1
//
//  Created by Haris Mirza on 10/24/25.
//
// This is the base page of the code, where the traveler enters the app.

import SwiftUI

struct HelperView: View {
    @State private var showingFlightInput = false
    
    var body: some View {
        NavigationStack {
            VStack(spacing: 30) {
                // Header
                VStack() {
                    Text("🧑‍✈️")
                        .font(.system(size: 70))
                    
                    Text("Captain Nonstop")
                        .font(.title)
                        .fontWeight(.bold)
                    
                    Text("At your duty to assist you on your journey.")
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                        .multilineTextAlignment(.center)
                }
                
                // Features, explaining the steps of the flight assistance
                VStack(spacing: 20) {
                    FeatureCard(
                        icon: "airplane.departure",
                        title: "Check Flight Status",
                        description: "Enter your airline and flight number to check real-time status"
                    )
                    
                    FeatureCard(
                        icon: "exclamationmark.triangle",
                        title: "Report Problems",
                        description: "Select your specific issue and get personalized guidance"
                    )
                    
                    FeatureCard(
                        icon: "book.closed",
                        title: "Know Your Rights",
                        description: "Learn your passenger rights according to DOT regulations"
                    )
                    
                    FeatureCard(
                        icon: "doc.text",
                        title: "File Complaints",
                        description: "Submit complaints to the Department of Transportation"
                    )
                }
                
                // Start Button
                Button(action: {
                    showingFlightInput = true
                }) {
                    Text("Start Flight Assistance")
                        .font(.headline)
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.accent)
                        .cornerRadius(12)
                }
                
                Spacer()
                    .navigationDestination(isPresented: $showingFlightInput) {
                        FlightInputView()
                    }
            }
            .padding()
        }
    }
}

struct FeatureCard: View {
    let icon: String
    let title: String
    let description: String
    
    var body: some View {
        HStack(spacing: 15) {
            Image(systemName: icon)
                .font(.title2)
                .foregroundColor(.accent)
                .frame(width: 30)
            
            VStack(alignment: .leading, spacing: 4) {
                Text(title)
                    .font(.headline)
                
                Text(description)
                    .font(.caption)
                    .foregroundColor(.secondary)
            }
            
            Spacer()
        }
        .padding()
        .background(Color(.systemGray6))
        .cornerRadius(10)
    }
}

#Preview {
    HelperView()
}
