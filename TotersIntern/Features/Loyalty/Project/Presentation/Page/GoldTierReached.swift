
import SwiftUI
import TotersUICore

struct GoldTierReachedView: View {
    let userName: String
    let tierName: String
    let onDismiss: () -> Void

    var body: some View {
        VStack(spacing: Spacing.xLarge) {
                Button(action: onDismiss) {
                    Image(systemName: "xmark")
                        .font(.h4(.bold))
                        .foregroundColor(Color.Icon.Default.secondary)
                }
                .padding()
            

            Image("gold crown")
                .resizable()
                .scaledToFit()
                .frame(width: 225, height: 225)
                

            VStack(spacing: Spacing.xSmall) {
                Text("Congrats, \(userName)! You just upgraded to \(tierName).")
                    .font(.h1(.bold))
                    .foregroundColor(Color.Text.Default.secondary)
            }

            Text("Enjoy more points and exclusive benefits unlocked now with \(tierName)!" )
                .font(.body1(.regular))
                .foregroundColor(Color.Text.Default.secondary)
                .multilineTextAlignment(.center)
                .padding(.horizontal, Spacing.large)

            Spacer()

            Button(action: onDismiss) {
                Text("Got it")
                    .font(.h4(.semiBold))
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.Background.Loyalty.tertiary)
                    .foregroundColor(Color.Text.Default.primary)
                    .cornerRadius(CornerRadius.medium)
                    .padding(.horizontal, Spacing.medium)
            }
        }
        .background(
            Color(red: 29/255, green: 29/255, blue: 59/255)
                .edgesIgnoringSafeArea(.all)
        )
    }
}

#if DEBUG
struct GoldTierReachedView_Previews: PreviewProvider {
    static var previews: some View {
        GoldTierReachedView(
            userName: "Nour",
            tierName: "Gold",
            onDismiss: {}
        )
    }
}
#endif
