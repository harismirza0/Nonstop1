//
//  AirlineData.swift
//  Nonstop1
//
//  Created by Haris Mirza on 10/04/25.
//

import Foundation

struct AirlineCommitments {
    let rebookSameAirline: Bool
    let rebookPartnerAirline: Bool
    let mealVoucher: Bool
    let hotel: Bool
    let groundTransport: Bool
    let cashCompensation: Bool
    let travelVoucher: Bool
    let frequentFlyerMiles: Bool
}

struct AirlineCommitmentData {
    let name: String
    let cancellations: AirlineCommitments
    let delays: AirlineCommitments
}

let airlines: [String: AirlineCommitmentData] = [
    "Alaska Airlines": AirlineCommitmentData(
        name: "Alaska Airlines",
        cancellations: AirlineCommitments(
            rebookSameAirline: true,
            rebookPartnerAirline: true,
            mealVoucher: true,
            hotel: true,
            groundTransport: true,
            cashCompensation: false,
            travelVoucher: true,
            frequentFlyerMiles: true
        ),
        delays: AirlineCommitments(
            rebookSameAirline: true,
            rebookPartnerAirline: true,
            mealVoucher: true,
            hotel: true,
            groundTransport: true,
            cashCompensation: false,
            travelVoucher: true,
            frequentFlyerMiles: true
        )
    ),
    "American Airlines": AirlineCommitmentData(
        name: "American Airlines",
        cancellations: AirlineCommitments(
            rebookSameAirline: true,
            rebookPartnerAirline: true,
            mealVoucher: true,
            hotel: true,
            groundTransport: true,
            cashCompensation: false,
            travelVoucher: false,
            frequentFlyerMiles: false
        ),
        delays: AirlineCommitments(
            rebookSameAirline: true,
            rebookPartnerAirline: true,
            mealVoucher: true,
            hotel: true,
            groundTransport: true,
            cashCompensation: false,
            travelVoucher: false,
            frequentFlyerMiles: false
        )
    ),
    "Allegiant Air": AirlineCommitmentData(
        name: "Allegiant Air",
        cancellations: AirlineCommitments(
            rebookSameAirline: true,
            rebookPartnerAirline: false,
            mealVoucher: true,
            hotel: true,
            groundTransport: true,
            cashCompensation: false,
            travelVoucher: false,
            frequentFlyerMiles: false
        ),
        delays: AirlineCommitments(
            rebookSameAirline: true,
            rebookPartnerAirline: false,
            mealVoucher: true,
            hotel: true,
            groundTransport: true,
            cashCompensation: false,
            travelVoucher: false,
            frequentFlyerMiles: false
        )
    ),
    "Delta Air Lines": AirlineCommitmentData(
        name: "Delta Air Lines",
        cancellations: AirlineCommitments(
            rebookSameAirline: true,
            rebookPartnerAirline: true,
            mealVoucher: true,
            hotel: true,
            groundTransport: true,
            cashCompensation: false,
            travelVoucher: false,
            frequentFlyerMiles: false
        ),
        delays: AirlineCommitments(
            rebookSameAirline: true,
            rebookPartnerAirline: true,
            mealVoucher: true,
            hotel: true,
            groundTransport: true,
            cashCompensation: false,
            travelVoucher: false,
            frequentFlyerMiles: false
        )
    ),
    "Frontier Airlines": AirlineCommitmentData(
        name: "Frontier Airlines",
        cancellations: AirlineCommitments(
            rebookSameAirline: true,
            rebookPartnerAirline: false,
            mealVoucher: true,
            hotel: false,
            groundTransport: false,
            cashCompensation: false,
            travelVoucher: false,
            frequentFlyerMiles: false
        ),
        delays: AirlineCommitments(
            rebookSameAirline: true,
            rebookPartnerAirline: false,
            mealVoucher: true,
            hotel: false,
            groundTransport: false,
            cashCompensation: false,
            travelVoucher: false,
            frequentFlyerMiles: false
        )
    ),
    "Hawaiian Airlines": AirlineCommitmentData(
        name: "Hawaiian Airlines",
        cancellations: AirlineCommitments(
            rebookSameAirline: true,
            rebookPartnerAirline: true,
            mealVoucher: true,
            hotel: true,
            groundTransport: true,
            cashCompensation: false,
            travelVoucher: true,
            frequentFlyerMiles: true
        ),
        delays: AirlineCommitments(
            rebookSameAirline: true,
            rebookPartnerAirline: true,
            mealVoucher: true,
            hotel: true,
            groundTransport: true,
            cashCompensation: false,
            travelVoucher: true,
            frequentFlyerMiles: true
        )
    ),
    "JetBlue Airways": AirlineCommitmentData(
        name: "JetBlue Airways",
        cancellations: AirlineCommitments(
            rebookSameAirline: true,
            rebookPartnerAirline: true,
            mealVoucher: true,
            hotel: true,
            groundTransport: true,
            cashCompensation: false,
            travelVoucher: true,
            frequentFlyerMiles: false
        ),
        delays: AirlineCommitments(
            rebookSameAirline: true,
            rebookPartnerAirline: true,
            mealVoucher: true,
            hotel: true,
            groundTransport: true,
            cashCompensation: false,
            travelVoucher: true,
            frequentFlyerMiles: false
        )
    ),
    "Southwest Airlines": AirlineCommitmentData(
        name: "Southwest Airlines",
        cancellations: AirlineCommitments(
            rebookSameAirline: true,
            rebookPartnerAirline: false,
            mealVoucher: true,
            hotel: true,
            groundTransport: true,
            cashCompensation: false,
            travelVoucher: true,
            frequentFlyerMiles: false
        ),
        delays: AirlineCommitments(
            rebookSameAirline: true,
            rebookPartnerAirline: false,
            mealVoucher: true,
            hotel: true,
            groundTransport: true,
            cashCompensation: false,
            travelVoucher: true,
            frequentFlyerMiles: false
        )
    ),
    "Spirit Airlines": AirlineCommitmentData(
        name: "Spirit Airlines",
        cancellations: AirlineCommitments(
            rebookSameAirline: true,
            rebookPartnerAirline: false,
            mealVoucher: true,
            hotel: true,
            groundTransport: true,
            cashCompensation: false,
            travelVoucher: false,
            frequentFlyerMiles: false
        ),
        delays: AirlineCommitments(
            rebookSameAirline: true,
            rebookPartnerAirline: false,
            mealVoucher: true,
            hotel: true,
            groundTransport: true,
            cashCompensation: false,
            travelVoucher: false,
            frequentFlyerMiles: false
        )
    ),
    "United Airlines": AirlineCommitmentData(
        name: "United Airlines",
        cancellations: AirlineCommitments(
            rebookSameAirline: true,
            rebookPartnerAirline: true,
            mealVoucher: true,
            hotel: true,
            groundTransport: true,
            cashCompensation: false,
            travelVoucher: false,
            frequentFlyerMiles: false
        ),
        delays: AirlineCommitments(
            rebookSameAirline: true,
            rebookPartnerAirline: true,
            mealVoucher: true,
            hotel: true,
            groundTransport: true,
            cashCompensation: false,
            travelVoucher: false,
            frequentFlyerMiles: false
        )
    )
]
