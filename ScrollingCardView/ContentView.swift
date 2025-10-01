import SwiftUI

struct ContentView: View {
    @State private var bars: [SimpleBar] = SimpleBar.sampleBars
    @State private var selectedBar: SimpleBar?
    @State private var isShuffling = false
    @State private var scrollOffset: CGFloat = 0
    @State private var shuffleTimer: Timer?
    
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
                        .padding(.bottom, isIPad ? 10 : 8)
                    
                    // Shuffle Button
                    Button(action: startShuffle) {
                        HStack(spacing: 12) {
                            Image(systemName: isShuffling ? "stop.circle.fill" : "shuffle.circle.fill")
                                .font(.system(size: 24))
                            Text(isShuffling ? "Shuffling..." : "Shuffle Cards")
                                .font(.system(size: 18, weight: .semibold))
                        }
                        .foregroundColor(.white)
                        .padding(.horizontal, 30)
                        .padding(.vertical, 15)
                        .background(
                            RoundedRectangle(cornerRadius: 25)
                                .fill(isShuffling ? Color.orange : Color.blue)
                                .shadow(color: .black.opacity(0.2), radius: 5, y: 3)
                        )
                    }
                    .disabled(isShuffling)
                    .padding(.bottom, isIPad ? 20 : 15)
                    
                    // Scrolling cards with PEEK effect
                    GeometryReader { geometry in
                        let isIPad = UIDevice.current.userInterfaceIdiom == .pad
                        let cardWidth = isIPad ?
                            min(geometry.size.width * 0.45, 400) :
                            geometry.size.width * 0.78
                        let cardHeight: CGFloat = isIPad ? 550 : 450
                        let horizontalPadding: CGFloat = isIPad ? 40 : 20
                        let cardSpacing: CGFloat = isIPad ? 25 : 15
                        
                        ScrollViewReader { proxy in
                            ScrollView(.horizontal, showsIndicators: false) {
                                LazyHStack(spacing: cardSpacing) {
                                    ForEach(Array(bars.enumerated()), id: \.element.id) { index, bar in
                                        SimpleBarCardView(bar: bar, isIPad: isIPad)
                                            .frame(width: cardWidth)
                                            .frame(height: cardHeight)
                                            .id(index)
                                            .onTapGesture {
                                                if !isShuffling {
                                                    selectedBar = bar
                                                }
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
                            .scrollDisabled(isShuffling)
                            .onChange(of: scrollOffset) { oldValue, newValue in
                                // Scroll to different positions during shuffle
                                let targetIndex = Int(newValue) % bars.count
                                withAnimation(.linear(duration: 0.05)) {
                                    proxy.scrollTo(targetIndex, anchor: .center)
                                }
                            }
                        }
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
    
    private func startShuffle() {
        guard !isShuffling else { return }
        
        isShuffling = true
        var elapsedTime: TimeInterval = 0
        
        // 🐌 SUPER SLOW: 50 seconds total duration (was 8)
        let totalDuration: TimeInterval = 50.0
        var scrollSpeed: CGFloat = 0.3 // Very slow initial speed
        
        // Update every 0.2 seconds for smoother slow motion
        shuffleTimer = Timer.scheduledTimer(withTimeInterval: 0.2, repeats: true) { timer in
            elapsedTime += 0.2
            
            // Calculate progress (0 to 1)
            let progress = min(elapsedTime / totalDuration, 1.0)
            
            // Ease-out function for gradual slowdown
            let easeOut = 1.0 - pow(progress, 3.0) // Cubic ease-out
            
            // 🐢 VERY SLOW SPEED: Max 0.35, Min 0.05 (about 1/6 of original)
            scrollSpeed = 0.05 + (0.3 * easeOut)
            
            // Update scroll offset to create spinning effect
            scrollOffset += scrollSpeed
            
            // Shuffle the array multiple times during animation for better randomness
            if Int(elapsedTime * 10) % 15 == 0 {
                bars = bars.shuffled()
            }
            
            // Stop when time is up
            if elapsedTime >= totalDuration {
                timer.invalidate()
                
                // Shuffle one final time to ensure randomness
                bars = bars.shuffled()
                
                // Scroll to a random card position instead of always position 0
                let randomIndex = Int.random(in: 0..<bars.count)
                
                // Final snap animation to random position
                withAnimation(.spring(response: 0.8, dampingFraction: 0.85)) {
                    scrollOffset = CGFloat(randomIndex)
                }
                
                // Small delay before re-enabling
                DispatchQueue.main.asyncAfter(deadline: .now() + 0.8) {
                    isShuffling = false
                }
            }
        }
    }
}

#Preview {
    ContentView()
}
