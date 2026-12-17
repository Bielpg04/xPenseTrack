import SwiftUI

struct ContentView: View {
    @State private var count = 0
    
    var body: some View {
        VStack(spacing: 16) {
            Text("xPenseTrack")
                .font(.largeTitle)
                .bold()
            
            Text("Despeses: \(count)")
                .padding()
            Button("Afegir") {
               count += 1
        }
        
        }
    }
}

#Preview {
    ContentView()
}

