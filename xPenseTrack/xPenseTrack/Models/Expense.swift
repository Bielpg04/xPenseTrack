//
//  Expense.swift
//  xPenseTrack
//
//  Created by Biel Palomar Gonzàlez on 17/12/2026.
//

import Foundation

struct Expense: Identifiable {
    var amount: Decimal
    var currency: Currency
    var category: Category
    var note: String?
    var date = Date()
    var exchangeRate: Decimal
    let id: UUID
    
    var amountInEUR: Decimal {
        amount * exchangeRate
    }
}

extension Expense {
    static let samples: [Expense] = [
        Expense(amount: Decimal(string: "12.50")!, currency: .eur, category: .food, note: "Dinar", exchangeRate: 1, id: UUID()),
        Expense(amount: Decimal(string: "20.50")!, currency: .eur, category: .leisure, note: "Joc", exchangeRate: 1, id: UUID()),
        Expense(amount: 30, currency: .gbp, category: .shopping, note: "Pantalons", exchangeRate: Decimal(string: "1.25")!, id: UUID())
    ]
}

