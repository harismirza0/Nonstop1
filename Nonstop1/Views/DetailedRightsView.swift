//
//  DetailedRightsView.swift
//  Nonstop1
//
//  Created by Haris Mirza on 10/24/25.
//

/**
 * DetailedRightsView - Main rights display coordinator
 * 
 * This view serves as the central coordinator for displaying passenger rights
 * based on the selected flight problem type. It routes to appropriate sub-views
 * for delays, cancellations, baggage issues, and overbooking scenarios.
 * 
 * Features:
 * - Unified rights display with consistent styling
 * - Custom accent color theming
 * - Navigation to specialized rights views
 * - Support for airline-specific commitments
 */

import SwiftUI

struct DetailedRightsView: View {
    let airline: String
    let problem: FlightProblem
    
    // Using asset catalog accent color for better memory efficiency
    
    var body: some View {
        ScrollView {
            VStack(spacing: 20) {
                switch problem {
                case .delay:
                    DelayRightsView(airline: airline, accentColor: Color.accent)
                case .cancellation:
                    CancellationRightsView(airline: airline, accentColor: Color.accent)
                case .baggageProblems:
                    BeautifiedBaggageRightsView()
                case .overbooking:
                    BeautifiedOverbookingRightsView()
                }
            }
            .padding()
        }
        .navigationTitle("Your Rights")
    }
}

/**
 * DelayRightsView - Displays rights for flight delays
 * 
 * Shows airline-specific commitments and general legal rights for delayed flights.
 * Includes information about domestic vs international flight regulations
 * and DOT source links for reference.
 */
struct DelayRightsView: View {
    let airline: String
    let accentColor: Color
    
    var body: some View {
        VStack(alignment: .leading, spacing: 20) {
            
            if let airlineData = airlines[airline] {
                Text("What \(airline) Commits To")
                    .font(.title3)
                    .fontWeight(.bold)
                    .padding(.top)
                
                CommitmentsCard(commitments: airlineData.delays, accentColor: accentColor)
            }

            Text("Flight Delay Rights")
                .font(.title2)
                .fontWeight(.bold)
            
            VStack(alignment: .leading, spacing: 10) {
                Text("Domestic Flights 🇺🇸")
                    .font(.title3)
                    .fontWeight(.bold)
                    .foregroundStyle(Color.accent)
                
                Text("Airlines **do not** have to compensate passengers for delays or cancellations — only if you’re bumped from an oversold flight.")
                    .font(.body)
                
            }
            .padding()
            .background(Color(.systemGray6))
            .cornerRadius(10)
            
            VStack(alignment: .leading, spacing: 10) {
                Text("International Flights 🌎")
                    .font(.title3)
                    .fontWeight(.bold)
                    .foregroundStyle(Color.accent)
                
                Text("You may be entitled to a reimbursement under Article 19 of the Montreal Convention for costs caused by delays. You’ll need to **file a claim** with the airline first.")
                    .font(.body)

            }
            .padding()
            .background(Color(.systemGray6))
            .cornerRadius(10)

        }
        
        Link("Department of Transportation Source 🔗", destination: URL(string: "https://www.transportation.gov/airconsumer/fly-rights#Delayed-and-Cancelled-Flights")!)
            .font(.caption)
    }
}

/**
 * CancellationRightsView - Displays rights for flight cancellations
 * 
 * Shows airline-specific commitments and general legal rights for cancelled flights.
 * Includes information about domestic vs international flight regulations
 * and DOT source links for reference.
 */
struct CancellationRightsView: View {
    let airline: String
    let accentColor: Color
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                Text("Flight Cancellation Rights")
                    .font(.title2)
                    .fontWeight(.bold)
                
                if let airlineData = airlines[airline] {
                    Text("What \(airline) Commits To")
                        .font(.title3)
                        .fontWeight(.bold)
                    
                    CommitmentsCard(commitments: airlineData.cancellations, accentColor: accentColor)
                }
                
                VStack(alignment: .leading, spacing: 10) {
                    Text("Domestic Flights 🇺🇸")
                        .font(.title3)
                        .fontWeight(.bold)
                        .foregroundStyle(Color.accent)
                    
                    Text("Airlines **do not** have to compensate passengers for cancellations — only if you’re bumped from an oversold flight.")
                        .font(.body)
                }
                .padding()
                .background(Color(.systemGray6))
                .cornerRadius(10)
                
                VStack(alignment: .leading, spacing: 10) {
                    Text("International Flights 🌎")
                        .font(.title3)
                        .fontWeight(.bold)
                        .foregroundStyle(Color.accent)
                    
                    Text("You may be entitled to a reimbursement under Article 19 of the Montreal Convention for costs caused by a cancellation. You’ll need to **file a claim** with the airline first.")
                        .font(.body)
                    
                }
                .padding()
                .background(Color(.systemGray6))
                .cornerRadius(10)
                
                Link("Department of Transportation Source 🔗", destination: URL(string: "https://www.transportation.gov/airconsumer/fly-rights#Delayed-and-Cancelled-Flights")!)
                    .font(.caption)
            }
        }
    }
}



#Preview {
    NavigationStack {
        DetailedRightsView(airline: "American Airlines", problem: .cancellation)
    }
}


