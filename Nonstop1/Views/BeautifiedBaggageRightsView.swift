//
//  BeautifiedBaggageRightsView.swift
//  Nonstop1
//
//  Created by Haris Mirza on 10/24/25.
//

import SwiftUI

/**
 * BeautifiedBaggageRightsView - Enhanced UI for baggage rights information
 * 
 * This view displays comprehensive baggage rights information with a modern,
 * card-based design that matches the delay/cancellation decision view styling.
 * It includes liability limits for domestic and international flights,
 * exclusion information, and DOT source links.
 */
struct BeautifiedBaggageRightsView: View {
    // Using asset catalog accent color for better memory efficiency
    
    var body: some View {
        ScrollView {
            VStack(spacing: 25) {
                // Header Section
                VStack(spacing: 15) {
                    Image(systemName: "suitcase.fill")
                        .font(.system(size: 60))
                        .foregroundColor(Color.accent)
                    
                    Text("Baggage Rights")
                        .font(.largeTitle)
                        .fontWeight(.bold)
                    
                    Text("Know your rights when baggage issues occur")
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                        .multilineTextAlignment(.center)
                        .padding(.horizontal)
                }
                .padding(.top, 20)
                
                // Liability Information Card
                VStack(alignment: .leading, spacing: 15) {
                    Text("Liability Limits")
                        .font(.title2)
                        .fontWeight(.bold)
                        .foregroundColor(Color.accent)
                    
                    VStack(alignment: .leading, spacing: 15) {
                        Text("Domestic Flights 🇺🇸")
                            .font(.title3)
                            .fontWeight(.bold)
                            .foregroundColor(Color.accent)
                        
                        Text("The domestic air travel liability ceiling is currently **$4,700 USD** per passenger.\n\nFor **DOMESTIC travel**, airlines are **not required** to compensate passengers for items they have excluded in their contracts of carriage.")
                            .font(.body)
                    }
                    .padding()
                    .background(Color(.systemGray6))
                    .cornerRadius(12)
                    
                    VStack(alignment: .leading, spacing: 15) {
                        Text("International Flights 🌎")
                            .font(.title3)
                            .fontWeight(.bold)
                            .foregroundColor(Color.accent)
                        
                        Text("On international round trips that originate in the United States, the liability limit is set by a treaty called the Montreal Convention.\n\nThat limit is currently 1,288 SDR, which varies with exchange rates but is typically around **$1,800 USD**. You should check the current SDR-to-USD exchange rate to confirm the exact amount.\n\nFor **INTERNATIONAL travel** (including the domestic portions of an international trip), airlines **are responsible** for items they have accepted for transportation. This responsibility applies even if passengers didn't declare that those items were in their baggage when checking in.")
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
                
                // Exclusions Information Card
                VStack(alignment: .leading, spacing: 15) {
                    Text("Important Exclusions")
                        .font(.title2)
                        .fontWeight(.bold)
                        .foregroundColor(Color.accent)
                    
                    Text("Airlines often **exclude liability** for certain categories of items (for example: fragile items, electronics, cash, perishable items, other valuables, etc.).\n\nThese exclusions are typically listed in the airlines' contracts of carriage.")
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
                Link("Department of Transportation Source 🔗", destination: URL(string: "https://www.transportation.gov/airconsumer/fly-rights#Baggage")!)
                    .font(.caption)
                    .foregroundColor(Color.accent)
                    .frame(maxWidth: .infinity, alignment: .center)
                
                Spacer(minLength: 20)
            }
            .padding()
        }
        .navigationTitle("Baggage Rights")
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    NavigationStack {
        BeautifiedBaggageRightsView()
    }
}
