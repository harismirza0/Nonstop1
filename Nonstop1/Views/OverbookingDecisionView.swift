//
//  OverbookingDecisionView.swift
//  Nonstop1
//
//  Created by Haris Mirza on 10/24/25.
//

import SwiftUI

struct OverbookingDecisionView: View {
    let airline: String
    
    @State private var bumpType: BumpType?
    @State private var showingResults = false
    @State private var delayTime: OverbookingDelay?
    
    enum BumpType: String, CaseIterable {
        case voluntary = "Voluntary"
        case involuntary = "Involuntary"
        
        var title: String {
            switch self {
            case .voluntary:
                return "Voluntary Bump"
            case .involuntary:
                return "Involuntary Bump"
            }
        }
        
        var description: String {
            switch self {
            case .voluntary:
                return "You willingly gave up your seat"
            case .involuntary:
                return "You were involuntarily removed"
            }
        }
    }
    
    enum OverbookingDelay: String, CaseIterable {
        case under1 = "Under 1 hour"
        case oneToTwo = "1-2 hours (domestic) / 1-4 hours (international)"
        case over2 = "Over 2 hours (domestic) / Over 4 hours (international)"
        
        var compensation: String {
            switch self {
            case .under1:
                return "No compensation required"
            case .oneToTwo:
                return "200% of one-way fare (max $1,075)"
            case .over2:
                return "400% of one-way fare (max $2,150)"
            }
        }
    }
    
    var body: some View {
        VStack(spacing: 20) {
            Text("Overbooking Information")
                .font(.title2)
                .fontWeight(.bold)
            
            Text("Were you bumped voluntarily or involuntarily?")
                .font(.headline)
                .multilineTextAlignment(.center)
            
            ScrollView {
                LazyVStack(spacing: 12) {
                    ForEach(BumpType.allCases, id: \.self) { type in
                        BumpTypeCard(
                            type: type,
                            isSelected: bumpType == type
                        ) {
                            bumpType = type
                        }
                    }
                }
            }
            
            if bumpType == .involuntary {
                Text("How much later did you arrive?")
                    .font(.headline)
                
                ScrollView {
                    LazyVStack(spacing: 12) {
                        ForEach(OverbookingDelay.allCases, id: \.self) { delay in
                            DelayCard(
                                delay: delay,
                                isSelected: delayTime == delay
                            ) {
                                delayTime = delay
                            }
                        }
                    }
                }
            }
            
            if bumpType == .voluntary {
                Button("Continue") {
                    showingResults = true
                }
                .frame(maxWidth: .infinity)
                .padding()
                .background(Color.accent)
                .foregroundColor(.white)
                .cornerRadius(10)
            }
            
            if bumpType == .involuntary {
                Button("Continue") {
                    showingResults = true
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
        .navigationDestination(isPresented: $showingResults) {
            OverbookingRightsResultView(
                airline: airline,
                bumpType: bumpType ?? .voluntary,
                delayTime: delayTime
            )
        }
    }
}

struct BumpTypeCard: View {
    let type: OverbookingDecisionView.BumpType
    let isSelected: Bool
    let onTap: () -> Void
    
    var body: some View {
        Button(action: onTap) {
            HStack {
                VStack(alignment: .leading, spacing: 4) {
                    Text(type.title)
                        .font(.headline)
                        .foregroundColor(.primary)
                    
                    Text(type.description)
                        .font(.caption)
                        .foregroundColor(.secondary)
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

struct DelayCard: View {
    let delay: OverbookingDecisionView.OverbookingDelay
    let isSelected: Bool
    let onTap: () -> Void
    
    var body: some View {
        Button(action: onTap) {
            VStack(alignment: .leading, spacing: 8) {
                HStack {
                    Text(delay.rawValue)
                        .font(.headline)
                        .foregroundColor(.primary)
                    
                    Spacer()
                    
                    if isSelected {
                        Image(systemName: "checkmark.circle.fill")
                            .foregroundColor(.accent)
                    } else {
                        Image(systemName: "circle")
                            .foregroundColor(.gray)
                    }
                }
                
                Text(delay.compensation)
                    .font(.caption)
                    .foregroundColor(.secondary)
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

struct OverbookingRightsResultView: View {
    let airline: String
    let bumpType: OverbookingDecisionView.BumpType
    let delayTime: OverbookingDecisionView.OverbookingDelay?
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                Text("Your Rights")
                    .font(.title2)
                    .fontWeight(.bold)
                
                if bumpType == .voluntary {
                    VoluntaryBumpView(airline: airline)
                } else if let delay = delayTime {
                    InvoluntaryBumpView(delay: delay)
                }
            }
            .padding()
        }
        .navigationTitle("Compensation")
    }
}

struct VoluntaryBumpView: View {
    let airline: String
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Voluntary Bump")
                .font(.headline)
            
            Text("You volunteered to give up your seat. You may not be entitled to further compensation. We encourage you to check with \(airline) for any benefits they may offer.")
                .font(.body)
        }
        .padding()
        .background(Color(.systemGray6))
        .cornerRadius(10)
    }
}

struct InvoluntaryBumpView: View {
    let delay: OverbookingDecisionView.OverbookingDelay
    
    var body: some View {
        VStack(alignment: .leading, spacing: 15) {
            Text("Compensation")
                .font(.headline)
            
            Text(delay.compensation)
                .font(.body)
                .fontWeight(.semibold)
            
            Divider()
            
            Text("Additional Rights")
                .font(.headline)
            
            Text("If you paid for optional services on your original flight (e.g., seat selection, checked baggage) and you did not receive those services on your substitute flight or were required to pay a second time, the airline that bumped you must refund those payments to you.")
                .font(.body)
        }
        .padding()
        .background(Color(.systemGray6))
        .cornerRadius(10)
    }
}

#Preview {
    NavigationStack {
        OverbookingDecisionView(airline: "American Airlines")
    }
}

