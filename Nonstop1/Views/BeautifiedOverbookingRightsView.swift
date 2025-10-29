//
//  BeautifiedOverbookingRightsView.swift
//  Nonstop1
//
//  Created by Haris Mirza on 10/24/25.
//

import SwiftUI
/**
 * BeautifiedOverbookingRightsView - Enhanced UI for overbooking rights information
 *
 * This view displays comprehensive overbooking and bumping rights information
 * with a modern, card-based design that matches the delay/cancellation decision view styling.
 * It includes compensation amounts based on arrival delays and additional passenger rights.
 */

struct BeautifiedOverbookingRightsView: View {
    // Using asset catalog accent color for better memory efficiency
    
    var body: some View {
        ScrollView {
            VStack(spacing: 25) {
                // Header Section
                VStack(spacing: 15) {
                    Image(systemName: "person.2.fill")
                        .font(.system(size: 60))
                        .foregroundColor(Color.accent)
                    
                    Text("Overbooking Rights")
                        .font(.largeTitle)
                        .fontWeight(.bold)
                    
                    Text("Compensation for involuntary bumping")
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                        .multilineTextAlignment(.center)
                        .padding(.horizontal)
                }
                .padding(.top, 20)
                
                // Compensation Information Card
                VStack(alignment: .leading, spacing: 15) {
                    Text("Compensation Amounts")
                        .font(.title2)
                        .fontWeight(.bold)
                        .foregroundColor(Color.accent)
                    
                    VStack(alignment: .leading, spacing: 15) {
                        Text("Arrival < 1 Hour Late")
                            .font(.title3)
                            .fontWeight(.bold)
                            .foregroundColor(Color.accent)
                        
                        Text("If you're involuntarily bumped from a flight but the airline gets you to your final destination within one hour of your original arrival time, you **won't receive any compensation.**")
                            .font(.body)
                    }
                    .padding()
                    .background(Color(.systemGray6))
                    .cornerRadius(12)
                    
                    VStack(alignment: .leading, spacing: 15) {
                        Text("Domestic: 1-2 Hours Late or International: 1-4 Hours Late")
                            .font(.title3)
                            .fontWeight(.bold)
                            .foregroundColor(Color.accent)
                        
                        Text("The airline must pay you 200% of your one-way fare to your final destination that day, up to a **maximum of $1,075 USD.**")
                            .font(.body)
                    }
                    .padding()
                    .background(Color(.systemGray6))
                    .cornerRadius(12)
                    
                    VStack(alignment: .leading, spacing: 15) {
                        Text("Domestic: >2 Hours Late or International: >4 Hours Late")
                            .font(.title3)
                            .fontWeight(.bold)
                            .foregroundColor(Color.accent)
                        
                        Text("The airline must pay you 400% of your one-way fare, up to a **maximum of $2,150 USD.**")
                            .font(.body)
                    }
                    .padding()
                    .background(Color(.systemGray6))
                    .cornerRadius(12)
                }
                .padding()
                .background(Color(.systemBackground))
                .cornerRadius(15)
                .shadow(color: Color.black.opacity(0.05), radius: 8, x: 0, y: 4)
                
                // Additional Rights Information Card
                VStack(alignment: .leading, spacing: 15) {
                    Text("Additional Rights")
                        .font(.title2)
                        .fontWeight(.bold)
                        .foregroundColor(Color.accent)
                    
                    Text("If you paid for optional services on your original flight (e.g., seat selection, checked baggage) and you did not receive those services on your substitute flight or were required to pay a second time, the airline that bumped you must refund those payments to you.")
                        .font(.body)
                        .padding()
                        .background(Color(.systemGray6))
                        .cornerRadius(12)
                }
                .padding()
                .background(Color(.systemBackground))
                .cornerRadius(15)
                .shadow(color: Color.black.opacity(0.05), radius: 8, x: 0, y: 4)
                
                // Source Link
                Link("Department of Transportation Source 🔗", destination: URL(string: "https://www.transportation.gov/airconsumer/fly-rights#Overbooking")!)
                    .font(.caption)
                    .foregroundColor(Color.accent)
                    .frame(maxWidth: .infinity, alignment: .center)
                
                Spacer(minLength: 20)
            }
            .padding()
        }
        .navigationTitle("Overbooking Rights")
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    NavigationStack {
        BeautifiedOverbookingRightsView()
    }
}
