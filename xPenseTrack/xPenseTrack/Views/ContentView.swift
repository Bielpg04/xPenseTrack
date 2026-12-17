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
            
        }
    }
}

#Preview {
    ContentView()
}

