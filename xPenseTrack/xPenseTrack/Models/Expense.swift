//
//  Expense.swift
//  xPenseTrack
//
//  Created by Biel Palomar Gonzàlez on 17/12/2026.
//

import Foundation
import SwiftData
@Model final class Expense{
    var amount: Decimal
    var currency: Currency
    var category: Category
    var note: String?
    var date = Date()
    var exchangeRate: Decimal
    var id: UUID
    
    var amountInEUR: Decimal {
        amount * exchangeRate
    }
    
    init(amount: Decimal, currency: Currency, category: Category, note: String? = nil,date: Date = .now, exchangeRate: Decimal) {
        self.amount = amount
        self.currency = currency
        self.category = category
        self.note = note
        self.date = date
        self.exchangeRate = exchangeRate
        self.id = UUID()
    }
}

