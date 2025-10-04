//
//  GameItemView.swift
//  AppStoreUIClone
//
//  Created by MACBOOK on 04/10/2025.
//

import SwiftUI

struct GameItemView: View {
    let title:String
    let description:String
  
    var body: some View {
        VStack{
           
            firstText
            titleText
            descripitonText
            
            Image(.images)
                .resizable()
               // .scaledToFill()
                .cornerRadius(20)
                .overlay{
                    GetAppView(isBgVisible: false)
                        //.padding(2)
                }
            
        }
    }
    
    var firstText:some View{
        Text("what we're playing".uppercased())
            .font(.caption2)
        .fontWeight(.regular)
        .foregroundColor(.blue)
        .frame(maxWidth: .infinity,alignment: .leading)
      
    }
    
    var titleText:some View{
        Text(title)
            .font(.title)
            .fontWeight(.light)
        .frame(maxWidth: .infinity,alignment: .leading)
      
    }
    
    var descripitonText:some View{
        Text(description)
            .font(.headline)
        .fontWeight(.regular)
        .foregroundColor(.white.opacity(0.6))
        .frame(maxWidth: .infinity,alignment: .leading)
      
    }
}

#Preview {
    GameItemView(title: "Solitaire", description: "Play new challenges")
}
