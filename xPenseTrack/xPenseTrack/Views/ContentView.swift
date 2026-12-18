import SwiftUI
import SwiftData
struct ContentView: View {
    @Environment(\.modelContext) private var context
    @Query(sort: \Expense.date, order: .reverse) private var expenses: [Expense]
    
    var body: some View {
        VStack(spacing: 16) {
            Text(verbatim: "xPenseTrack")
                .font(.largeTitle)
                .bold()
            
            Text("Expenses: \(expenses.count)")
                .padding()
            Button("Add") {
                let expense = Expense(amount: Decimal(Int.random(in: 1...100)), currency: Currency.allCases.randomElement()!, category: Category.allCases.randomElement()!, exchangeRate: Decimal(Int.random(in: 1...2)))
                context.insert(expense)
            }
            ForEach(expenses) { expense in
                HStack {
                    Image(systemName: expense.category.iconName)
                    Text(expense.category.name)
                    Spacer()
                    VStack(alignment: .trailing) {
                        Text(expense.amount, format: .currency(code: expense.currency.rawValue))
                        Text(expense.amountInEUR, format: .currency(code: "EUR")).font(.caption)
                            .foregroundStyle(.secondary)
                        
                    }
                }
            }
        }
        
    }
}

#Preview {
    ContentView()
    .modelContainer(for: Expense.self, inMemory: true)
}

