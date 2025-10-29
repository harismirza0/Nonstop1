//
//  UnifiedDelayCancellationView.swift
//  Nonstop1
//
//  Created by Haris Mirza on 10/24/25.
//

import SwiftUI

struct UnifiedDelayCancellationView: View {
    let airline: String
    let isDelay: Bool
    
    // Using asset catalog accent color for better memory efficiency
    
    @State private var causeType: CauseType?
    @State private var showingResults = false
    
    enum CauseType: String, CaseIterable {
        case controllable = "Controllable"
        case uncontrollable = "Uncontrollable"
        
        var title: String {
            switch self {
            case .controllable:
                return "Airline's Fault"
            case .uncontrollable:
                return "Not Airline's Fault"
            }
        }
        
        var examples: String {
            switch self {
            case .controllable:
                return "Mechanical issues, crew problems, airline scheduling"
            case .uncontrollable:
                return "Weather, airport issues, security issues"
            }
        }
        
        var icon: String {
            switch self {
            case .controllable:
                return "wrench.and.screwdriver.fill"
            case .uncontrollable:
                return "cloud.bolt.fill"
            }
        }
    }
    
    var body: some View {
        ScrollView {
            VStack(spacing: 30) {
                // Header
                VStack(spacing: 15) {
                    Image(systemName: isDelay ? "clock.badge.exclamationmark" : "xmark.circle")
                        .font(.system(size: 60))
                        .foregroundColor(Color.accent)
                    
                    Text(isDelay ? "Why was your flight delayed?" : "Why was your flight cancelled?")
                        .font(.largeTitle)
                        .fontWeight(.bold)
                        .multilineTextAlignment(.center)
                    
                    Text("Was this caused by something within the airline's control?")
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                        .multilineTextAlignment(.center)
                        .padding(.horizontal)
                }
                .padding(.top, 20)
                
                // Decision Cards
                VStack(spacing: 15) {
                    ForEach(CauseType.allCases, id: \.self) { type in
                        CauseTypeCard(
                            type: type,
                            isSelected: causeType == type,
                            accentColor: Color.accent
                        ) {
                            causeType = type
                        }
                    }
                }
                .padding(.horizontal, 20)
                
                // Continue Button
                if causeType != nil {
                    Button(action: {
                        showingResults = true
                    }) {
                        HStack {
                            Image(systemName: "arrow.right.circle.fill")
                            Text("Continue")
                                .font(.headline)
                        }
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .padding(16)
                        .background(
                            LinearGradient(colors: [Color.accent, Color.accent.opacity(0.8)], startPoint: .leading, endPoint: .trailing)
                        )
                        .cornerRadius(12)
                        .shadow(color: Color.accent.opacity(0.3), radius: 8, x: 0, y: 4)
                    }
                    .padding(.horizontal, 20)
                }
                
                Spacer(minLength: 20)
            }
        }
        .navigationDestination(isPresented: $showingResults) {
            if let cause = causeType {
                UnifiedRightsResultView(
                    airline: airline,
                    isDelay: isDelay,
                    isControllable: cause == .controllable,
                    accentColor: Color.accent
                )
            }
        }
    }
}

struct CauseTypeCard: View {
    let type: UnifiedDelayCancellationView.CauseType
    let isSelected: Bool
    let accentColor: Color
    let onTap: () -> Void
    
    var body: some View {
        Button(action: onTap) {
            VStack(spacing: 12) {
                HStack {
                    Image(systemName: type.icon)
                        .font(.title2)
                        .foregroundColor(isSelected ? accentColor : .secondary)
                    
                    VStack(alignment: .leading, spacing: 4) {
                        Text(type.title)
                            .font(.headline)
                            .foregroundColor(.primary)
                        
                        Text(type.examples)
                            .font(.caption)
                            .foregroundColor(.secondary)
                            .multilineTextAlignment(.leading)
                    }
                    
                    Spacer()
                    
                    if isSelected {
                        Image(systemName: "checkmark.circle.fill")
                            .foregroundColor(accentColor)
                            .font(.title2)
                    } else {
                        Image(systemName: "circle")
                            .foregroundColor(.gray)
                            .font(.title2)
                    }
                }
            }
            .padding(20)
            .background(isSelected ? accentColor.opacity(0.1) : Color(.systemGray6))
            .cornerRadius(15)
            .overlay(
                RoundedRectangle(cornerRadius: 15)
                    .stroke(isSelected ? accentColor : Color.clear, lineWidth: 2)
            )
        }
        .buttonStyle(PlainButtonStyle())
    }
}

struct UnifiedRightsResultView: View {
    let airline: String
    let isDelay: Bool
    let isControllable: Bool
    let accentColor: Color
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 25) {
                // Header
                VStack(spacing: 10) {
                    Text("Your Rights")
                        .font(.largeTitle)
                        .fontWeight(.bold)
                    
                    Text("Based on your situation")
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                }
                .frame(maxWidth: .infinity, alignment: .center)
                .padding(.top, 20)
                
                // Legal Information Card
                VStack(alignment: .leading, spacing: 15) {
                    Text("Legal Rights")
                        .font(.title2)
                        .fontWeight(.bold)
                        .foregroundColor(accentColor)
                    
                    VStack(alignment: .leading, spacing: 15) {
                        Text("Domestic Flights 🇺🇸")
                            .font(.title3)
                            .fontWeight(.bold)
                            .foregroundColor(accentColor)
                        
                        Text("Airlines **do not** have to compensate passengers for delays or cancellations — only if you're bumped from an oversold flight.")
                            .font(.body)
                    }
                    .padding()
                    .background(Color(.systemGray6))
                    .cornerRadius(12)
                    
                    VStack(alignment: .leading, spacing: 15) {
                        Text("International Flights 🌎")
                            .font(.title3)
                            .fontWeight(.bold)
                            .foregroundColor(accentColor)
                        
                        Text("You may be entitled to a reimbursement under Article 19 of the Montreal Convention for costs caused by delays/cancellations. You'll need to **file a claim** with the airline first.")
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
                
                // Airline Commitments (only if controllable)
                if isControllable {
                    if let airlineData = airlines[airline] {
                        let commitments = isDelay ? airlineData.delays : airlineData.cancellations
                        
                        VStack(alignment: .leading, spacing: 15) {
                            Text("What \(airline) Commits To")
                                .font(.title2)
                                .fontWeight(.bold)
                                .foregroundColor(accentColor)
                            
                            CommitmentsCard(commitments: commitments, accentColor: accentColor)
                        }
                        .padding()
                        .background(Color(.systemBackground))
                        .cornerRadius(15)
                        .shadow(color: Color.black.opacity(0.05), radius: 8, x: 0, y: 4)
                    }
                } else {
                    VStack(alignment: .leading, spacing: 15) {
                        Text("Additional Information")
                            .font(.title2)
                            .fontWeight(.bold)
                            .foregroundColor(accentColor)
                        
                        Text("Because this was outside the airline's control, they are not legally required to provide additional compensation. However, many airlines offer rebooking and assistance regardless of the cause.")
                            .font(.body)
                    }
                    .padding()
                    .background(Color(.systemBackground))
                    .cornerRadius(15)
                    .shadow(color: Color.black.opacity(0.05), radius: 8, x: 0, y: 4)
                }
                
                // Source Link
                Link("Department of Transportation Source 🔗", destination: URL(string: "https://www.transportation.gov/airconsumer/fly-rights#Delayed-and-Cancelled-Flights")!)
                    .font(.caption)
                    .foregroundColor(accentColor)
                    .frame(maxWidth: .infinity, alignment: .center)
                
                Spacer(minLength: 20)
            }
            .padding()
        }
        .navigationTitle("Your Rights")
        .navigationBarTitleDisplayMode(.inline)
    }
}

struct CommitmentsCard: View {
    let commitments: AirlineCommitments
    let accentColor: Color
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            if commitments.rebookSameAirline {
                CommitmentRow(icon: "arrow.triangle.2.circlepath", text: "Rebook on same airline at no additional cost", color: .green)
            }
            
            if commitments.rebookPartnerAirline {
                CommitmentRow(icon: "network", text: "Rebook on partner airlines at no additional cost", color: .green)
            }
            
            if commitments.mealVoucher {
                CommitmentRow(icon: "fork.knife", text: "Meal vouchers (3+ hour waits)", color: .green)
            }
            
            if commitments.hotel {
                CommitmentRow(icon: "bed.double.fill", text: "Hotel accommodations (overnight)", color: .green)
            }
            
            if commitments.groundTransport {
                CommitmentRow(icon: "car.fill", text: "Ground transportation to hotel", color: .green)
            }
            
            if commitments.travelVoucher {
                CommitmentRow(icon: "dollarsign.circle.fill", text: "Travel voucher credit", color: .green)
            }
            
            if commitments.frequentFlyerMiles {
                CommitmentRow(icon: "star.fill", text: "Frequent flyer miles", color: .green)
            }
            
            CommitmentRow(icon: "exclamationmark.circle", text: "Cash compensation not required by law", color: accentColor)
        }
        .padding()
        .background(Color(.systemGray6))
        .cornerRadius(12)
    }
}

struct CommitmentRow: View {
    let icon: String
    let text: String
    let color: Color
    
    var body: some View {
        HStack(spacing: 12) {
            Image(systemName: icon)
                .foregroundColor(color)
                .frame(width: 24)
            
            Text(text)
                .font(.subheadline)
        }
    }
}

#Preview {
    NavigationStack {
        UnifiedDelayCancellationView(airline: "American Airlines", isDelay: true)
    }
}
