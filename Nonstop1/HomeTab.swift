//
//  HomeTab.swift
//  Nonstop1
//
//  Created by Haris Mirza on 10/27/25.
//

import SwiftUI

struct HomeTab: View {
    @State private var showingHelper = false
    
    // Using asset catalog accent color for better memory efficiency
    
    var body: some View {
        ScrollView {
            VStack(spacing: 30) {
                // Header Section
                VStack(spacing: 15) {
                    Image(systemName: "airplane.departure")
                        .font(.system(size: 60))
                        .foregroundStyle(
                            LinearGradient(
                                colors: [Color.accent, Color.accent.opacity(0.7)],
                                startPoint: .topLeading,
                                endPoint: .bottomTrailing
                            )
                        )
                    
                    Text("Welcome Traveler")
                        .font(.largeTitle)
                        .fontWeight(.bold)
                    
                    Text("At your duty to assist you on your journey.")
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                        .multilineTextAlignment(.center)
                        .padding(.horizontal)
                }
                .padding(.top, 40)
                
                // Quick Stats
                HStack(spacing: 15) {
                    StatCard(
                        number: "10",
                        label: "Airlines",
                        icon: "airplane",
                        color: Color.accent
                    )
                    StatCard(
                        number: "24/7",
                        label: "Support",
                        icon: "headphones",
                        color: Color.accent.opacity(0.8)
                    )
                    StatCard(
                        number: "100%",
                        label: "Your Rights",
                        icon: "shield",
                        color: Color.accent.opacity(0.6)
                    )
                }
                .padding(.horizontal)
                
                // Main CTA
                Button(action: {
                    showingHelper = true
                }) {
                    HStack {
                        Image(systemName: "rocket.fill")
                        Text("Get Started")
                            .font(.headline)
                    }
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(
                        LinearGradient(
                            colors: [Color.accent, Color.accent.opacity(0.8)],
                            startPoint: .leading,
                            endPoint: .trailing
                        )
                    )
                    .cornerRadius(15)
                    .shadow(color: Color.accent.opacity(0.3), radius: 10, x: 0, y: 5)
                }
                .padding(.horizontal)
                
                // How It Works
                VStack(alignment: .leading, spacing: 15) {
                    Text("How It Works")
                        .font(.title2)
                        .fontWeight(.bold)
                        .padding(.horizontal)
                    
                    VStack(spacing: 12) {
                        StepCard(
                            number: "1",
                            title: "Report Your Issue",
                            description: "Tell us what happened with your flight",
                            color: Color.accent
                        )
                        StepCard(
                            number: "2",
                            title: "Know Your Rights",
                            description: "Get airline-specific information about your rights",
                            color: Color.accent.opacity(0.8)
                        )
                        StepCard(
                            number: "3",
                            title: "Take Action",
                            description: "File complaints or seek compensation",
                            color: Color.accent.opacity(0.6)
                        )
                    }
                    .padding(.horizontal)
                }
                
                Spacer(minLength: 20)
            }
        }
        .navigationDestination(isPresented: $showingHelper) {
            HelperView()
        }
    }
}

struct StatCard: View {
    let number: String
    let label: String
    let icon: String
    let color: Color
    
    var body: some View {
        VStack(spacing: 8) {
            Image(systemName: icon)
                .font(.title2)
                .foregroundColor(color)
            
            Text(number)
                .font(.title3)
                .fontWeight(.bold)
            
            Text(label)
                .font(.caption)
                .foregroundColor(.secondary)
        }
        .frame(maxWidth: .infinity)
        .padding()
        .background(Color(.systemGray6))
        .cornerRadius(15)
    }
}

struct StepCard: View {
    let number: String
    let title: String
    let description: String
    let color: Color
    
    var body: some View {
        HStack(spacing: 15) {
            ZStack {
                Circle()
                    .fill(color.opacity(0.1))
                    .frame(width: 50, height: 50)
                
                Text(number)
                    .font(.title2)
                    .fontWeight(.bold)
                    .foregroundColor(color)
            }
            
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
        .background(Color(.systemBackground))
        .cornerRadius(12)
        .shadow(color: Color.black.opacity(0.05), radius: 5, x: 0, y: 2)
    }
}

#Preview {
    NavigationStack {
        HomeTab()
    }
}

