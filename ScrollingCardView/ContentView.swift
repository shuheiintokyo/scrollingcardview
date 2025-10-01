import SwiftUI

struct ContentView: View {
    @State private var bars: [SimpleBar] = SimpleBar.sampleBars
    @State private var selectedBar: SimpleBar?
    
    var body: some View {
        NavigationStack {
            ZStack {
                // Background
                LinearGradient(
                    gradient: Gradient(colors: [
                        Color.blue.opacity(0.3),
                        Color.purple.opacity(0.3)
                    ]),
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
                .ignoresSafeArea()
                
                VStack(spacing: 0) {
                    // Title
                    let isIPad = UIDevice.current.userInterfaceIdiom == .pad
                    Text("Card Playground")
                        .font(.system(size: isIPad ? 64 : 46, weight: .black))
                        .foregroundColor(.white)
                        .shadow(radius: 5)
                        .padding(.top, isIPad ? 80 : 60)
                        .padding(.bottom, isIPad ? 30 : 20)
                    
                    // Scrolling cards with PEEK effect
                    GeometryReader { geometry in
                        let isIPad = UIDevice.current.userInterfaceIdiom == .pad
                        let cardWidth = isIPad ?
                            min(geometry.size.width * 0.45, 400) :
                            geometry.size.width * 0.78
                        let cardHeight: CGFloat = isIPad ? 550 : 450
                        let horizontalPadding: CGFloat = isIPad ? 40 : 20
                        let cardSpacing: CGFloat = isIPad ? 25 : 15
                        
                        ScrollView(.horizontal, showsIndicators: false) {
                            LazyHStack(spacing: cardSpacing) {
                                ForEach(bars) { bar in
                                    SimpleBarCardView(bar: bar, isIPad: isIPad)
                                        .frame(width: cardWidth)
                                        .frame(height: cardHeight)
                                        .onTapGesture {
                                            selectedBar = bar
                                        }
                                        .scrollTransition { content, phase in
                                            content
                                                .opacity(phase.isIdentity ? 1.0 : 0.6)
                                                .scaleEffect(phase.isIdentity ? 1.0 : 0.9)
                                                .offset(y: phase.isIdentity ? 0 : 15)
                                                .blur(radius: phase.isIdentity ? 0 : 1)
                                        }
                                }
                            }
                            .scrollTargetLayout()
                            .padding(.horizontal, horizontalPadding)
                        }
                        .scrollTargetBehavior(.viewAligned)
                        .scrollIndicators(.hidden)
                    }
                    
                    Spacer()
                }
            }
        }
        .sheet(item: $selectedBar) { bar in
            NavigationStack {
                VStack(spacing: 20) {
                    Text(bar.name)
                        .font(.largeTitle)
                        .fontWeight(.bold)
                    
                    Text("You tapped on this card!")
                        .font(.title3)
                        .foregroundColor(.secondary)
                    
                    Button("Close") {
                        selectedBar = nil
                    }
                    .buttonStyle(.borderedProminent)
                }
                .padding()
            }
        }
    }
}

#Preview {
    ContentView()
}
