//
//  TipView.swift
//  Paletto
//
//  Created by Gina Mahaz on 12/8/25.
//

import SwiftUI
import TipKit


struct MenuPopoverTipView: Tip {
    var title: Text {
        Text("Need more inspiration?")
    }
    
    var message: Text? {
        Text("Challenge yourself to make a visual and audial match to the words you see with Prompt Mode")
        
    }
    
    //var image: Image? {
        //Image("Info.tip.image")
}

struct MenuPopoverTip: View {
     let popoverTipView = MenuPopoverTipView()
    
    var body: some View {
        HStack {
            Text(/*@START_MENU_TOKEN@*/"Hello, World!"/*@END_MENU_TOKEN@*/)
                
            
            Spacer()
        }
            
        Spacer()
        Button("You go here") {
            
        }
        .popoverTip(popoverTipView, arrowEdge: .top)
        Spacer()
    }
}



#Preview {
    MenuPopoverTip()
        .task {
            try? Tips.resetDatastore()
            
            try? Tips.configure([
                .displayFrequency(.immediate),
                .datastoreLocation(.applicationDefault)
                
            ])
        }
}
