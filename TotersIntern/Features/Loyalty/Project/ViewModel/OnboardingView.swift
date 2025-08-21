import SwiftUI
import NukeUI
import TotersUICore

public struct OnboardingView: View {
    let pointsInfo: PointsInfo
    @Binding var currentIndex: Int
    @Binding var isPresented: Bool
    private let duration: Double = 5
    @State var progress: Double = 0
    @State var isPaused: Bool = false
    @State var touchStartDate: Date? = nil
    var items: [Benefit] { pointsInfo.benefits }
    @Environment(\.dismiss) var dismiss
    private let tick = Timer.publish(every: 0.01, on: .main, in: .common).autoconnect()
    
    public var body: some View {
        VStack {
            header
            progressBar
            
            if !items.isEmpty {
                content
            } else {
                emptyState
            }
            
            Spacer()
            footer
        }
        .background(Color(red: 33/255, green: 27/255, blue: 63/255))
        .ignoresSafeArea()
        .onAppear { hardResetProgress() }
        .onReceive(tick) { _ in
            guard !items.isEmpty, !isPaused else { return }
            progress += (0.01) / duration
            if progress >= 1.0 { goNextAuto() }
        }
        .onChange(of: currentIndex) { _ in
            hardResetProgress()
        }
    }
}

// MARK: - Subviews
private extension OnboardingView {
    var header: some View {
        HStack {
            Button { dismiss() } label: {
                Image(systemName: "xmark")
                    .resizable()
                    .frame(width: Spacing.medium, height: Spacing.medium)
                    .foregroundColor(Color.Icon.Default.secondary)
            }
            .padding(.top, 54)
            .padding(.horizontal, Spacing.medium)
            Spacer()
        }
    }
    
    var progressBar: some View {
        HStack(spacing: 4) {
            ForEach(items.indices, id: \.self) { idx in
                GeometryReader { geo in
                    ZStack(alignment: .leading) {
                        Capsule().fill(Color.gray.opacity(0.3))
                        Capsule()
                            .fill(Color.Background.Default.secondary)
                            .frame(width: fillWidth(for: idx, total: geo.size.width))
                    }
                }
                .frame(height: BorderWidth.small)
                .frame(maxWidth: .infinity)
            }
        }
        .padding(.top, Spacing.large)
        .padding(.horizontal, Spacing.medium)
    }
    
    var content: some View {
        ZStack {
            VStack(alignment: .leading, spacing: 0) {
                Text(items[currentIndex].onboardingTitle)
                    .font(.h1(.black))
                    .foregroundColor(Color.Text.Default.secondary)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(.top, Spacing.xLarge)
                    .padding(.horizontal, Spacing.medium)
                
                Text(items[currentIndex].onboardingDescription)
                    .font(.body2(.regular))
                    .foregroundColor(Color.Text.Default.secondary)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(.top, Spacing.small)
                    .padding(.horizontal, Spacing.medium)
                
                if let url = items[currentIndex].onboardingImageURL {
                    LazyImage(url: url) { state in
                        if let image = state.image {
                            image.resizable().scaledToFit()
                        } else if state.error != nil {
                            Color.white.opacity(0.12)
                                .overlay(Image(systemName: "photo")
                                    .font(.title3)
                                    .foregroundColor(.white.opacity(0.7)))
                        } else {
                            ProgressView()
                        }
                    }
                    .frame(maxWidth: .infinity)
                    .frame(height: 340)
                    .padding(.top, 72)
                    .padding(.horizontal, 16)
                    .clipShape(RoundedRectangle(cornerRadius: CornerRadius.medium))
                    .transition(.opacity)
                }
            }
            
            GeometryReader { geo in
                Color.clear
                    .contentShape(Rectangle())
                    .gesture(
                        DragGesture(minimumDistance: 0)
                            .onChanged { _ in
                                if touchStartDate == nil {
                                    touchStartDate = Date()
                                    isPaused = true
                                }
                            }
                            .onEnded { value in
                                let tapThreshold: TimeInterval = 0.20
                                let held = touchStartDate.map { Date().timeIntervalSince($0) } ?? 0
                                isPaused = false
                                touchStartDate = nil
                                if held < tapThreshold {
                                    let mid = geo.size.width / 2
                                    if value.location.x >= mid {
                                        goNextFromTap()
                                    } else {
                                        goPrevFromTap()
                                    }
                                }
                            }
                    )
            }
        }
    }
    
    var emptyState: some View {
        Text("No onboarding available.")
            .font(.body1(.semiBold))
            .foregroundColor(Color.Text.Default.secondary.opacity(0.8))
            .padding(.top, Spacing.xLarge)
    }
    
    var footer: some View {
        HStack(spacing: Spacing.medium) {
            if currentIndex > 0 {
                Button(action: prev) {
                    Text("Back")
                        .font(.body2(.semiBold))
                        .frame(maxWidth: .infinity)
                        .frame(height: 44)
                }
                .background(Color.white.opacity(0.2))
                .foregroundColor(Color.Text.Default.secondary)
                .cornerRadius(CornerRadius.small)
            }
            
            OnboardingButton(
                currentIndex < max(items.count - 1, 0) ? "Next" : "Done",
                style: .auto(from: pointsInfo),
                action: next
            )
        }
        .padding(.horizontal, Spacing.medium)
        .padding(.bottom, 44)
    }
}



