//
//  FlightInputView.swift
//  Nonstop1
//
//  Created by Haris Mirza on 10/24/25.
//
// This is the page for choosing an airline which will help to determine your problem

import SwiftUI

struct FlightInputView: View {
    @State private var selectedAirline: Airline?
    @State private var showingProblemSelection = false
    
    // Using asset catalog accent color for better memory efficiency
    
    // List of supported airlines
    let airlines = [
        Airline(name: "American Airlines", code: "AA"),
        Airline(name: "Delta Air Lines", code: "DL"),
        Airline(name: "United Airlines", code: "UA"),
        Airline(name: "Alaska Airlines", code: "AS"),
        Airline(name: "Hawaiian Airlines", code: "HA"),
        Airline(name: "Southwest Airlines", code: "WN"),
        Airline(name: "JetBlue Airways", code: "B6"),
        Airline(name: "Spirit Airlines", code: "NK"),
        Airline(name: "Frontier Airlines", code: "F9"),
        Airline(name: "Allegiant Air", code: "G4"),
    ]
    
    var body: some View {
        ScrollView {
            VStack(spacing: 30) {
                // Header
                VStack(spacing: 15) {
                    Image(systemName: "airplane.departure")
                        .font(.system(size: 60))
                        .foregroundColor(Color.accent)
                    
                    Text("Flight Information")
                        .font(.largeTitle)
                        .fontWeight(.bold)
                    
                    Text("Enter your flight details to get started")
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                        .multilineTextAlignment(.center)
                }
                .padding(.top, 20)
                
                // Form
                VStack(spacing: 25) {
                    // Airline Selection
                    VStack(alignment: .leading, spacing: 12) {
                        Text("Select Airline")
                            .font(.headline)
                            .foregroundColor(.primary)
                        
                        Picker("Airline", selection: $selectedAirline) {
                            Text("Choose your airline").tag(Airline?.none)
                            ForEach(airlines, id: \.code) { airline in
                                Text("\(airline.name) (\(airline.code))").tag(Optional(airline))
                            }
                        }
                        .pickerStyle(MenuPickerStyle())
                        .padding(16)
                        .background(Color(.systemGray6))
                        .cornerRadius(12)
                        .overlay(
                            RoundedRectangle(cornerRadius: 12)
                                .stroke(selectedAirline != nil ? Color.accent : Color.clear, lineWidth: 2)
                        )
                    }
                    
                    // Flight Number
                    /*VStack(alignment: .leading, spacing: 12) {
                     Text("Flight Number")
                     .font(.headline)
                     .foregroundColor(.primary)
                     
                     TextField("Enter flight number (e.g., 255)", text: $flightNumber)
                     .keyboardType(.numberPad)
                     .padding(16)
                     .background(Color(.systemGray6))
                     .cornerRadius(12)
                     .overlay(
                     RoundedRectangle(cornerRadius: 12)
                     .stroke(!flightNumber.isEmpty ? accentColor : Color.clear, lineWidth: 2)
                     )
                     .onChange(of: flightNumber) { newValue in
                     // Only allow digits
                     flightNumber = newValue.filter { $0.isNumber }
                     }
                     } */
                    
                    // Continue Button
                    Button(action: {
                        showingProblemSelection = true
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
                            isFormValid ? 
                            LinearGradient(colors: [Color.accent, Color.accent.opacity(0.8)], startPoint: .leading, endPoint: .trailing) :
                            LinearGradient(colors: [Color.gray], startPoint: .leading, endPoint: .trailing)
                        )
                        .cornerRadius(12)
                        .shadow(color: isFormValid ? Color.accent.opacity(0.3) : Color.clear, radius: 8, x: 0, y: 4)
                    }
                    .disabled(!isFormValid)
                    
                    // Preview
                    /* if let airline = selectedAirline {
                     VStack(spacing: 8) {
                     Text("Flight Summary")
                     .font(.headline)
                     .foregroundColor(.secondary)
                     
                     Text("\(airline.code)\(flightNumber)")
                     .font(.title2)
                     .fontWeight(.semibold)
                     .foregroundColor(accentColor)
                     }
                     .padding()
                     .background(accentColor.opacity(0.1))
                     .cornerRadius(12)*/
                }
            }
            .padding(.horizontal, 20)
            
            Spacer(minLength: 20)
        }
        .navigationDestination(isPresented: $showingProblemSelection) {
            if let airline = selectedAirline {
                ProblemSelectionView(
                    airline: airline.name
                )
            }
        }
    }
    
    private var isFormValid: Bool {
        selectedAirline != nil
    }
}

struct Airline: Hashable {
    let name: String
    let code: String
}

#Preview {
    NavigationStack {
        FlightInputView()
    }
}
