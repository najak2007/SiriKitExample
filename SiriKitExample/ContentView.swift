//
//  ContentView.swift
//  SiriKitExample
//
//  Created by tigi KIM on 2021/07/07.
//

import SwiftUI

struct ContentView: View {
    
    @State var showRedView: Bool = false
    @State var showBlueView: Bool = false
    @State var showIntentView: Bool = false
    @State var intentViewText: String? = nil
    
    @State private var showLoanView: Bool = false
    @State private var loanName: String? = nil
    
    var body: some View {
        VStack(spacing: 100) {
            Button(action: {
                showLoanView.toggle()
            }, label: {
                Label("대출 상품 등록", systemImage: "eye.circle.fill")
            })
            .foregroundColor(.red)
            
            Button(action: {
                loanName = "신용 대출"
                showLoanView.toggle()
            }, label: {
                Label("신용 대출", systemImage: "eye.circle.fill")
            })
            .foregroundColor(.blue)
            
            Button(action: {
                loanName = "주택 담보 대출"
                showLoanView.toggle()
            }, label: {
                Label("주택 담보 대출", systemImage: "eye.circle.fill")
            })
            .foregroundColor(.red)
            
            Button(action: {
                loanName = "전월세 대출"
                showLoanView.toggle()
            }, label: {
                Label("전월세 대출", systemImage: "eye.circle.fill")
            })
            .foregroundColor(.black)
            
        }
        .sheet(isPresented: $showLoanView, content: {
            LoanView(loanName: $loanName)
        })
        .onContinueUserActivity(UserActivityShortcutsManager.Shortcut.redview.type, perform: { userActivity in
            showRedView.toggle()
        })
        .onContinueUserActivity(UserActivityShortcutsManager.Shortcut.blueview.type, perform: { userActivity in
            showBlueView.toggle()
        })
        .onContinueUserActivity("ShowIntentViewIntent", perform: { userActivity in
            
            if let intent = userActivity.interaction?.intent
                as? ShowIntentViewIntent {
                intentViewText = intent.text
            }
            
            showIntentView.toggle()
        })
        .onContinueUserActivity("ShowLoanViewIntent", perform: { userActivity in
            if let intent = userActivity.interaction?.intent as? ShowLoanViewIntent {
                loanName = intent.loan
            }
            showLoanView.toggle()
        })
        .onContinueUserActivity("ReverseTextIntent", perform: { userActivity in
            
            if let intent = userActivity.interaction?.intent as? ReverseTextIntent,
               let intentResponse = userActivity.interaction?.intentResponse as? ReverseTextIntentResponse {
                
                if let text = intent.text,
                   let reversedText = intentResponse.reversedText {
                    intentViewText = "\(text), reversed text : \(reversedText)"
                } else {
                    intentViewText = nil
                }
            }
            
            showIntentView.toggle()
        })
        .onContinueUserActivity("ShowTextUIIntent", perform: { userActivity in
            
            if let intent = userActivity.interaction?.intent as? ShowTextUIIntent,
               let intentResponse = userActivity.interaction?.intentResponse as? ShowTextUIIntentResponse {
                
                if let text = intent.text,
                   let reversedText = intentResponse.reversedText,
                   let uppercaseText = intentResponse.uppercaseText {
                    intentViewText = "\(text), reversed text : \(reversedText), uppercase text : \(uppercaseText)"
                } else {
                    intentViewText = nil
                }
            }
            
            showIntentView.toggle()
        })
    }
}

//struct ContentView_Previews: PreviewProvider {
//    static var previews: some View {
//        ContentView()
//    }
//}
