import SwiftUI

@main
struct MusicLiquidGlassApp: App {
    var body: some Scene {
        WindowGroup {
            MusicTestView()
                .preferredColorScheme(.dark)
        }
    }
}

struct MusicTestView: View {
    @State private var dragOffset: CGSize = .zero
    @State private var isPlaying: Bool = false
    @State private var progress: Double = 0.42
    @State private var selectedSongIndex: Int = 0
    
    let playlist = [
        Song(title: "Neon Horizon", artist: "Kidi Wheels", colorTop: Color.purple, colorBottom: Color.blue),
        Song(title: "Cybernetic Pulse", artist: "Synth & Bass", colorTop: Color.orange, colorBottom: Color.pink),
        Song(title: "Midnight Drive", artist: "Velocity Code", colorTop: Color.cyan, colorBottom: Color.indigo)
    ]

    var body: some View {
        ZStack {
            LinearGradient(
                colors: [playlist[selectedSongIndex].colorTop, playlist[selectedSongIndex].colorBottom],
                startAngle: .topLeading,
                endAngle: .bottomTrailing
            )
            .ignoresSafeArea()
            .animation(.easeInOut(duration: 0.8), value: selectedSongIndex)

            VStack(alignment: .leading, spacing: 16) {
                HStack {
                    Text("NATIVE AUDIO LAB")
                        .font(.system(size: 12, weight: .black, design: .monospaced))
                        .tracking(4)
                        .foregroundColor(.white.opacity(0.6))
                    Spacer()
                    Image(systemName: "waveform.and.mic")
                        .font(.system(size: 18, weight: .bold))
                        .foregroundColor(.white)
                }
                .padding(.horizontal, 24)
                .padding(.top, 20)

                Text("Immersive\nLiquid Glass.")
                    .font(.system(size: 38, weight: .bold, design: .rounded))
                    .foregroundColor(.white)
                    .padding(.horizontal, 24)

                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: 12) {
                        ForEach(0..<playlist.count, id: \.self) { index in
                            Button(action: { selectedSongIndex = index }) {
                                Text("Track 0\(index + 1)")
                                    .font(.system(size: 13, weight: .semibold))
                                    .padding(.horizontal, 16)
                                    .padding(.vertical, 8)
                                    .background(selectedSongIndex == index ? Color.white.opacity(0.3) : Color.white.opacity(0.1))
                                    .cornerRadius(20)
                                    .foregroundColor(.white)
                            }
                        }
                    }
                    .padding(.horizontal, 24)
                }
                Spacer()
            }

            VStack {
                Spacer()
                ZStack {
                    RoundedRectangle(cornerRadius: 36, style: .continuous)
                        .fill(.ultraThinMaterial)
                        .overlay(
                            RoundedRectangle(cornerRadius: 36, style: .continuous)
                                .fill(
                                    LinearGradient(
                                        colors: [Color.white.opacity(0.25), Color.white.opacity(0.02)],
                                        startAngle: .topLeading,
                                        endAngle: .bottomTrailing
                                    )
                                )
                        )
                        .overlay(
                            RoundedRectangle(cornerRadius: 36, style: .continuous)
                                .stroke(
                                    LinearGradient(
                                        colors: [Color.cyan.opacity(0.8), Color.pink.opacity(0.4), Color.white.opacity(0.9)],
                                        startAngle: .topLeading,
                                        endAngle: .bottomTrailing
                                    ),
                                    lineWidth: 1.5
                                )
                        )
                        .shadow(color: Color.black.opacity(0.35), radius: 30, x: 0, y: 15)

                    VStack(spacing: 16) {
                        Capsule()
                            .fill(Color.white.opacity(0.4))
                            .frame(width: 36, height: 4)
                            .padding(.top, 4)

                        HStack(spacing: 16) {
                            ZStack {
                                RoundedRectangle(cornerRadius: 16, style: .continuous)
                                    .fill(playlist[selectedSongIndex].colorTop)
                                    .frame(width: 56, height: 56)
                                Image(systemName: "music.note")
                                    .font(.system(size: 22, weight: .bold))
                                    .foregroundColor(.white)
                            }

                            VStack(alignment: .leading, spacing: 4) {
                                Text(playlist[selectedSongIndex].title)
                                    .font(.system(size: 16, weight: .bold, design: .rounded))
                                    .foregroundColor(.white)
                                Text(playlist[selectedSongIndex].artist)
                                    .font(.system(size: 13, weight: .medium))
                                    .foregroundColor(.white.opacity(0.6))
                            }

                            Spacer()

                            Button(action: { isPlaying.toggle() }) {
                                ZStack {
                                    Circle()
                                        .fill(Color.white)
                                        .frame(width: 48, height: 48)
                                    Image(systemName: isPlaying ? "pause.fill" : "play.fill")
                                        .font(.system(size: 18, weight: .bold))
                                        .foregroundColor(.black)
                                }
                            }
                        }

                        VStack(spacing: 6) {
                            Slider(value: , in: 0...1)
                                .accentColor(.white)
                            
                            HStack {
                                Text("01:24")
                                Spacer()
                                Text("03:45")
                            }
                            .font(.system(size: 10, weight: .medium, design: .monospaced))
                            .foregroundColor(.white.opacity(0.5))
                        }
                    }
                    .padding(.horizontal, 24)
                    .padding(.bottom, 24)
                    .padding(.top, 12)
                }
                .frame(height: 200)
                .padding(.horizontal, 16)
                .padding(.bottom, 16)
                .offset(x: dragOffset.width, y: dragOffset.height)
                .gesture(
                    DragGesture()
                        .onChanged { value in
                            dragOffset = CGSize(width: value.translation.width * 0.3, height: value.translation.height * 0.4)
                        }
                        .onEnded { _ in
                            withAnimation(.spring(response: 0.4, dampingFraction: 0.6, blendDuration: 0.5)) {
                                dragOffset = .zero
                            }
                        }
                )
            }
        }
    }
}

struct Song {
    let title: String
    let artist: String
    let colorTop: Color
    let colorBottom: Color
}
