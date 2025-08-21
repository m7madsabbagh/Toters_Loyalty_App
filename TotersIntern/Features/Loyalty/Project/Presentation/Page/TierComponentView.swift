import SwiftUI
import TotersUICore

struct TierComponentView: View {
    @StateObject private var viewModel = TierComponentViewModel()
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        NavigationView {
            ScrollViewReader{ proxy in 
                ScrollView {
                    VStack(alignment: .leading, spacing: Spacing.small) {
                        Text("Tiers benefits")
                            .font(.h3(.semiBold))
                            .frame(maxWidth: .infinity, alignment: .leading)
                        
                        TierBenefits(
                            tiers: [
                                Tier(name: "Green", level: 0, maxLevel: viewModel.pointsInfo.ordersRequired),
                                Tier(name: "Gold",  level: 0, maxLevel: viewModel.pointsInfo.ordersRequired)
                            ],
                            currentTierName: viewModel.pointsInfo.tier.name,
                            ordersCompleted: viewModel.pointsInfo.ordersCompleted,
                            ordersRequired:  viewModel.pointsInfo.ordersRequired
                        )
                        
                        
                        Text("How it works")
                            .font(.h3(.semiBold))
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .padding(.vertical, Spacing.large)
                        HowItWorksView()
                        
                        Text("Have questions? ")
                            .font(.h3(.semiBold))
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .padding(.vertical, Spacing.large)
                        
                        QuestionsView(questions: [
                            QuestionItem(question: "How can I use my credits?", answer: "You can apply credits during checkout."),
                            QuestionItem(question: "What’s the difference between credits and Toters Cash?", answer: "Credits are rewards, Toters Cash is your balance."),
                            QuestionItem(question: "What are store-specific credits?", answer: "They can only be used at certain stores.")
                        ],
                                      onExpand: { id in
                                        withAnimation {
                                            proxy.scrollTo(id, anchor: .bottom)
                            }
                        }
                        )
                
                    }
                    .padding(.horizontal, Spacing.medium)
                    .padding(.top, Spacing.large)
                }
               
                .background(Color.Background.Neutrals.primary)
                .navigationTitle("Tiers")
                .navigationBarTitleDisplayMode(.inline)
                .navigationBarBackButtonHidden(true)
                .toolbarBackground(Color.white, for: .navigationBar)
                .toolbarBackground(.visible,  for: .navigationBar)
                .toolbar {
                    ToolbarItem(placement: .navigationBarLeading) {
                        Button {
                            dismiss()
                           
                        } label: {
                            Image(systemName: "arrow.backward")
                                .font(.h4(.bold))
                                .foregroundColor(Color.Icon.Default.primary)
                        }
                    }
                }
            }
        }
    }
}

struct TierComponentView_Previews: PreviewProvider {
    static var previews: some View {
        TierComponentView()
    }
}
