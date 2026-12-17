//
//  Category.swift
//  xPenseTrack
//
//  Created by Biel Palomar Gonzàlez on 17/12/2026.
//
import Foundation

enum Category: String, CaseIterable, Codable, Identifiable {
    case food, transport, shopping, leisure, bills, other

    var id: Self { self }

    var name: LocalizedStringResource {
        switch self {
        case .food: "Food"
        case .transport: "Transport"
        case .shopping: "Shopping"
        case .leisure: "Leisure"
        case .bills: "Bills"
        case .other: "Other"
        }
    }

    var iconName: String {
        switch self {
        case .food: "fork.knife"
        case .transport: "car.fill"
        case .shopping: "bag.fill"
        case .leisure: "gamecontroller.fill"
        case .bills: "doc.text.fill"
        case .other: "ellipsis.circle.fill"
        }
    }
}
