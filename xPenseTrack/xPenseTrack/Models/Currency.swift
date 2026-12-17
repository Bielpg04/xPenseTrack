//
//  Currency.swift
//  xPenseTrack
//
//  Created by Biel Palomar Gonzàlez on 17/12/2026.
//
enum Currency: String, CaseIterable, Codable, Identifiable {
    case eur = "EUR"
    case gbp = "GBP"
    case usd = "USD"
    case jpy = "JPY"
    case chf = "CHF"
    var id: Self { self }
}
