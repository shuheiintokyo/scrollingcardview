import SwiftUI

struct SimpleBarCardView: View {
    let bar: SimpleBar
    var isIPad: Bool = UIDevice.current.userInterfaceIdiom == .pad
    
    // Generate unique gradient color based on bar name
    private var uniqueColor: LinearGradient {
        let nameHash = bar.name.hash
        let baseColor = Color(
            red: 0.5 + Double((nameHash & 0xFF0000) >> 16) / 512.0,
            green: 0.5 + Double((nameHash & 0x00FF00) >> 8) / 512.0,
            blue: 0.5 + Double(nameHash & 0x0000FF) / 512.0
        )
        
        return LinearGradient(
            gradient: Gradient(colors: [
                bar.isVisited ? Color.green.opacity(0.6) : baseColor.opacity(0.7),
                bar.isVisited ? Color.green.opacity(0.4) : baseColor.opacity(0.4)
            ]),
            startPoint: .topLeading,
            endPoint: .bottomTrailing
        )
    }
    
    // Adaptive dimensions
    private var topBottomSpacing: CGFloat {
        isIPad ? 35 : 25
    }
    
    private var horizontalPadding: CGFloat {
        isIPad ? 35 : 25
    }
    
    private var imageHeight: CGFloat {
        isIPad ? 380 : 290
    }
    
    private var imageSectionSpacing: CGFloat {
        isIPad ? 30 : 20
    }
    
    private var titleFontSize: CGFloat {
        isIPad ? 28 : 22
    }
    
    private var subtitleFontSize: CGFloat {
        isIPad ? 18 : 15
    }
    
    private var badgeFontSize: CGFloat {
        isIPad ? 14 : 12
    }
    
    private var badgeIconSize: CGFloat {
        isIPad ? 18 : 16
    }
    
    var body: some View {
        ZStack {
            // Clean card background with properly rendered border
            RoundedRectangle(cornerRadius: isIPad ? 24 : 20)
                .fill(uniqueColor)
                .overlay(
                    RoundedRectangle(cornerRadius: isIPad ? 24 : 20)
                        .stroke(Color.white.opacity(0.2), lineWidth: isIPad ? 1.5 : 1)
                )
            
            // Main content layout
            VStack(spacing: 0) {
                // Top spacing
                Spacer()
                    .frame(height: topBottomSpacing)
                
                // Image section - placeholder with decorative content
                ZStack {
                    RoundedRectangle(cornerRadius: 16)
                        .fill(uniqueColor.opacity(0.3))
                        .overlay(
                            RoundedRectangle(cornerRadius: 16)
                                .stroke(Color.white.opacity(0.1), lineWidth: 0.5)
                        )
                    
                    // Decorative placeholder content
                    VStack(spacing: 12) {
                        Image(systemName: bar.icon)
                            .font(.system(size: isIPad ? 80 : 60))
                            .foregroundColor(.white.opacity(0.3))
                        
                        Text("Image Area")
                            .font(.system(size: isIPad ? 18 : 14, weight: .medium))
                            .foregroundColor(.white.opacity(0.3))
                    }
                }
                .frame(height: imageHeight)
                .padding(.horizontal, horizontalPadding)
                
                // Spacing between image and text
                Spacer()
                    .frame(height: imageSectionSpacing)
                
                // Text section
                VStack(spacing: isIPad ? 14 : 12) {
                    // Main bar name
                    Text(bar.name)
                        .font(.system(size: titleFontSize, weight: .bold))
                        .foregroundColor(.white)
                        .multilineTextAlignment(.center)
                        .lineLimit(isIPad ? 2 : 1)
                    
                    // English translation
                    Text(bar.englishName)
                        .font(.system(size: subtitleFontSize, weight: .medium))
                        .foregroundColor(.white.opacity(0.9))
                        .multilineTextAlignment(.center)
                        .lineLimit(1)
                    
                    // Location info
                    Text("Row \(bar.row), Col \(bar.column)")
                        .font(.system(size: subtitleFontSize - 2, weight: .regular))
                        .foregroundColor(.white.opacity(0.7))
                    
                    // Visited status badge
                    if bar.isVisited {
                        HStack(spacing: isIPad ? 10 : 8) {
                            Image(systemName: "checkmark.circle.fill")
                                .font(.system(size: badgeIconSize))
                                .foregroundColor(.white)
                            
                            Text("VISITED")
                                .font(.system(size: badgeFontSize, weight: .bold))
                                .foregroundColor(.white)
                        }
                        .padding(.vertical, isIPad ? 6 : 5)
                        .padding(.horizontal, isIPad ? 18 : 14)
                        .background(
                            Capsule()
                                .fill(Color.black.opacity(0.25))
                        )
                        .padding(.top, isIPad ? 8 : 6)
                    }
                }
                .padding(.horizontal, horizontalPadding)
                
                // Bottom spacing
                Spacer()
                    .frame(height: topBottomSpacing)
            }
        }
        .clipShape(RoundedRectangle(cornerRadius: isIPad ? 24 : 20))
    }
}

#Preview {
    SimpleBarCardView(bar: SimpleBar.sampleBars[0])
        .frame(width: 300, height: 450)
}
