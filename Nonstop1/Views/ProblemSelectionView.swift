//
//  ProblemSelectionView.swift
//  Nonstop1
//
//  Created by Haris Mirza on 10/24/25.
//

import SwiftUI

struct ProblemSelectionView: View {
    let airline: String
    
    @State private var selectedProblem: FlightProblem?
    @State private var showingRightsGuidance = false
    @State private var showingOverbooking = false
    @State private var showingDelayCancellation = false
    
    var body: some View {
        VStack(spacing: 20) {
            Text("What happened with your flight?")
                .font(.title2)
                .fontWeight(.bold)
                .multilineTextAlignment(.center)

            
            ScrollView {
                LazyVStack(spacing: 12) {
                    ForEach(FlightProblem.allCases, id: \.self) { problem in
                        ProblemCard(
                            problem: problem,
                            isSelected: selectedProblem == problem
                        ) {
                            selectedProblem = problem
                        }
                    }
                }
            }
            
            if selectedProblem != nil {
                Button("Get Your Rights & Next Steps") {
                    // Navigate to appropriate decision tree or rights view
                    if selectedProblem == .overbooking {
                        showingOverbooking = true
                    } else if selectedProblem == .delay || selectedProblem == .cancellation {
                        showingDelayCancellation = true
                    } else {
                        showingRightsGuidance = true
                    }
                }
                .frame(maxWidth: .infinity)
                .padding()
                .background(Color.accent)
                .foregroundColor(.white)
                .cornerRadius(10)
            }
            
            Spacer()
        }
        .padding()
        .navigationDestination(isPresented: $showingRightsGuidance) {
            if let problem = selectedProblem {
                DetailedRightsView(
                    airline: airline,
                    problem: problem
                )
            }
        }
        .navigationDestination(isPresented: $showingOverbooking) {
            OverbookingDecisionView(airline: airline)
        }
        .navigationDestination(isPresented: $showingDelayCancellation) {
            if let problem = selectedProblem {
                UnifiedDelayCancellationView(
                    airline: airline,
                    isDelay: problem == .delay
                )
            }
        }
    }
}

struct ProblemCard: View {
    let problem: FlightProblem
    let isSelected: Bool
    let onTap: () -> Void
    
    var body: some View {
        Button(action: onTap) {
            HStack {
                VStack(alignment: .leading, spacing: 4) {
                    Text(problem.title)
                        .font(.headline)
                        .foregroundColor(.primary)
                    
                    Text(problem.description)
                        .font(.caption)
                        .foregroundColor(.secondary)
                        .multilineTextAlignment(.leading)
                }
                
                Spacer()
                
                if isSelected {
                    Image(systemName: "checkmark.circle.fill")
                        .foregroundColor(.accent)
                } else {
                    Image(systemName: "circle")
                        .foregroundColor(.gray)
                }
            }
            .padding()
            .background(isSelected ? Color.accent.opacity(0.1) : Color(.systemGray6))
            .cornerRadius(10)
            .overlay(
                RoundedRectangle(cornerRadius: 10)
                    .stroke(isSelected ? Color.accent : Color.clear, lineWidth: 2)
            )
        }
        .buttonStyle(PlainButtonStyle())
    }
}

enum FlightProblem: CaseIterable {
    case delay
    case cancellation
    case baggageProblems
    case overbooking
    
    var title: String {
        switch self {
        case .delay:
            return "Flight Delayed"
        case .cancellation:
            return "Flight Cancelled"
        case .baggageProblems:
            return "Baggage Issues"
        case .overbooking:
            return "Overbooking/Bumping"
        }
    }
    
    var description: String {
        switch self {
        case .delay:
            return "Your flight was delayed"
        case .cancellation:
            return "Your flight was cancelled"
        case .baggageProblems:
            return "Lost, damaged, or delayed baggage"
        case .overbooking:
            return "You were bumped from your flight"
        }
    }
}

#Preview {
    NavigationStack {
        ProblemSelectionView(
            airline: "American Airlines"
        )
    }
}
