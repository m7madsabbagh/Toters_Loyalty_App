import SwiftUI
import TotersUICore

struct QuestionsView: View {
    let questions: [QuestionItem]
    let onExpand: (UUID) -> Void  
    
    @State private var expandedIDs: Set<UUID> = []
    
    var body: some View {
        VStack(alignment: .leading, spacing: Spacing.small) {
            ForEach(questions) { question in
                let isExpanded = expandedIDs.contains(question.id)
                
                ExpandableView(
                    isExpanded: Binding(
                        get:  { isExpanded },
                        set: { newValue in
                            withAnimation(.easeInOut(duration: 0.2)) {
                                if newValue {
                                    expandedIDs.insert(question.id)
                                    
                                } else {
                                    expandedIDs.remove(question.id)
                                }
                            }
                            if newValue {
                                onExpand(question.id)
                            }
                        }
                    ),
                    header: { expanded in
                        HStack {
                            Text(question.question)
                                .font(.body2(.regular))
                                .foregroundColor(Color.Text.Default.primary)
                            Spacer()
                            Image(systemName: "chevron.down")
                                .frame(width: 12, height: 8, alignment: .top)
                                .rotationEffect(.degrees(expanded ? 180 : 0))
                                
                        }
                        .frame(height: 40)
                    },
                    content: {
                        Text(question.answer)
                            .font(.body3(.regular))
                            .foregroundColor(Color.Text.Neutrals.primary)
                            .fixedSize(horizontal: false, vertical: true)
                    }
                )
                .id(question.id)
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        
    }
}


