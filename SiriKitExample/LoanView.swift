//
//  LoanView.swift
//  SiriKitExample
//
//  Created by najak on 8/23/25.
//

import SwiftUI
import Intents

struct LoanView: View {
    @Binding var loanName: String?
    
    var body: some View {
        VStack(spacing: 50) {
            Text("대출 상품 목록")
            
            if let loanName = loanName {
                Text("대출 상품명 : \(loanName)")
                SiriButton(shortcut: makeShortcut(loanName: loanName)).frame(height: 34)
            } else {
                SiriButton(shortcut: makeShortcut()).frame(height: 34)
            }
        }
    }
    
    private func makeShortcut(loanName: String? = nil) -> INShortcut? {
        let intent = ShowLoanViewIntent()
        
        if loanName == nil {
            intent.suggestedInvocationPhrase = "대출 상품 보여줘"
        } else {
            intent.suggestedInvocationPhrase = "\(loanName!) 보여줘"
        }
        return INShortcut(intent: intent)
    }
}
