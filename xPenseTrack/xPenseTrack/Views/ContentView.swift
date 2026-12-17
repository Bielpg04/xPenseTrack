import SwiftUI

struct ContentView: View {
    @State private var count = 0
    
    var body: some View {
        VStack(spacing: 16) {
            Text(verbatim: "xPenseTrack")
                .font(.largeTitle)
                .bold()
            
            Text("Expenses: \(count)")
                .padding()
            Button("Add") {
                count += 1
            }
            ForEach(Expense.samples) { expense in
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
}

