//
//  ClaimsView.swift
//  Nonstop1
//
//  Created by Haris Mirza on 10/24/25.
//
// Page for finding where to file complaints, etc.

import SwiftUI

struct ClaimsView: View {
    var body: some View {
        ScrollView {
            VStack(spacing: 25) {
                // Header
                VStack(spacing: 10) {
                    Image(systemName: "doc.text.magnifyingglass")
                        .font(.system(size: 60))
                        .foregroundColor(.blue)
                    
                    Text("File Claims & Complaints")
                        .font(.largeTitle)
                        .fontWeight(.bold)
                    
                    Text("Get help resolving your flight issues")
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                        .multilineTextAlignment(.center)
                        .padding(.horizontal)
                }
                .padding(.top, 30)
                
                // DOT Section
                VStack(alignment: .leading, spacing: 15) {
                    HStack {
                        Image(systemName: "building.columns.fill")
                            .font(.title2)
                            .foregroundColor(.red)
                        
                        Text("Department of Transportation")
                            .font(.title2)
                            .fontWeight(.bold)
                    }
                    
                    VStack(alignment: .leading, spacing: 10) {
                        InfoText(
                            icon: "info.circle.fill",
                            title: "File a DOT Complaint",
                            description: "Submit complaints about airline service issues to the Department of Transportation",
                            color: .red
                        )
                        
                        Link(destination: URL(string: "https://airconsumer.dot.gov/consumer/s/oacp-form")!) {
                            HStack {
                                Text("File Complaint Online")
                                    .font(.headline)
                                Spacer()
                                Image(systemName: "arrow.up.right.square")
                            }
                            .foregroundColor(.white)
                            .padding()
                            .background(Color.red)
                            .cornerRadius(10)
                        }
                    }
                }
                .padding()
                .background(Color(.systemGray6))
                .cornerRadius(15)
                
                // Airlines Section
                VStack(alignment: .leading, spacing: 15) {
                    HStack {
                        Image(systemName: "airplane")
                            .font(.title2)
                            .foregroundColor(.blue)
                        
                        Text("Airline Customer Service")
                            .font(.title2)
                            .fontWeight(.bold)
                    }
                    
                    Text("Contact your airline directly")
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                    
                    VStack(spacing: 12) {
                        ForEach(getAirlines(), id: \.name) { airline in
                            AirlineContactCard(airline: airline)
                        }
                    }
                }
                .padding()
                
                Spacer()
            }
            .padding()
        }
    }
    
    func getAirlines() -> [(name: String, website: String, phone: String)] {
        return [
            (name: "Alaska Airlines", website: "https://www.alaskaair.com/content/about-us/help-contact", phone: "1-800-252-7522"),
            (name: "American Airlines", website: "https://www.aa.com/i18n/customer-service/contact-american/american-customer-service.jsp", phone: "1-800-433-7300"),
            (name: "Delta Air Lines", website: "https://www.delta.com/us/en/need-help/overview", phone: "1-800-221-1212"),
            (name: "Frontier Airlines", website: "https://www.flyfrontier.com/customer-service/?mobile=true", phone: "1-801-401-9000"),
            (name: "Hawaiian Airlines", website: "https://hawaiianair.custhelp.com", phone: "1-800-367-5320"),
            (name: "JetBlue Airways", website: "https://www.jetblue.com/contact-us", phone: "1-800-538-2583"),
            (name: "Southwest Airlines", website: "https://support.southwest.com/helpcenter/", phone: "1-800-435-9792"),
            (name: "Spirit Airlines", website: "https://www.spirit.com/s/contact-us", phone: "1-855-728-3555"),
            (name: "United Airlines", website: "https://www.united.com/en/us/fly/help-center.html", phone: "1-800-864-8331"),
            (name: "Allegiant Air", website: "https://www.allegiantair.com/contactus", phone: "1-702-505-8888")
        ]
    }
}

struct InfoText: View {
    let icon: String
    let title: String
    let description: String
    let color: Color
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack(spacing: 10) {
                Image(systemName: icon)
                    .foregroundColor(color)
                
                Text(title)
                    .font(.headline)
            }
            
            Text(description)
                .font(.subheadline)
                .foregroundColor(.secondary)
        }
        .padding()
        .background(Color(.systemBackground))
        .cornerRadius(10)
    }
}

struct AirlineContactCard: View {
    let airline: (name: String, website: String, phone: String)
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text(airline.name)
                .font(.headline)
            
            HStack(spacing: 15) {
                Link(destination: URL(string: airline.website)!) {
                    HStack {
                        Image(systemName: "safari")
                        Text("Website")
                            .font(.subheadline)
                    }
                    .foregroundColor(.blue)
                    .padding(.horizontal, 15)
                    .padding(.vertical, 8)
                    .background(Color.blue.opacity(0.1))
                    .cornerRadius(8)
                }
                
                Link(destination: URL(string: "tel://\(airline.phone.replacingOccurrences(of: "-", with: ""))")!) {
                    HStack {
                        Image(systemName: "phone.fill")
                        Text(airline.phone)
                            .font(.subheadline)
                            .lineLimit(1)
                            .minimumScaleFactor(0.5)
                    }
                    .foregroundColor(.green)
                    .padding(.horizontal, 15)
                    .padding(.vertical, 8)
                    .background(Color.green.opacity(0.1))
                    .cornerRadius(8)
                }
            }
        }
        .padding()
        .background(Color(.systemGray6))
        .cornerRadius(12)
    }
}

#Preview {
    NavigationStack {
        ClaimsView()
    }
}

