//
//  AppItemView.swift
//  AppStoreUIClone
//
//  Created by MACBOOK on 03/10/2025.
//

import SwiftUI

struct AppItemView: View {
    
    
    //let title:String
    //let description:String
  
    let app:AppInfo
    let buttonText:String
    
    var body: some View {
        HStack(spacing: 0){
            Image(.whatsApp)
                .resizable()
                .frame(width: 50,height: 50)
                .scaledToFit()
                .cornerRadius(12)
                .padding(.vertical)
            
            VStack{
                Text(app.name)
                    .font(.subheadline)
                    .fontWeight(.semibold)
                    .frame(maxWidth: .infinity,alignment: .leading)
                    .lineLimit(2)
                
                Text("Category:\(app.category), Rating: \(app.rating), pricr: \(app.price)")
                    .font(.subheadline)
                    .foregroundColor(Color.white.opacity(0.6))
                    .frame(maxWidth: .infinity,alignment: .leading)
                    .lineLimit(2)
               
            }
            .frame(maxWidth: .infinity,maxHeight: .infinity,alignment: .center)
            .padding(.horizontal,10)
             
            VStack(spacing: 6){
               // Spacer()
                Button {
                    
                } label: {
                    Text(buttonText)
                        .font(.system(size: 12,weight: .black))
                        .padding(8)
                        .frame(maxWidth: .infinity)
                        .background{
                            Color.white.opacity(0.1)
                        }
                        .clipShape(.capsule)
                    
                    
                }
                
                if buttonText == "Get"{
                    
                    Text("In-App Purchases")
                        .font(.system(size: 8,weight: .light))
                        .foregroundColor(Color.white.opacity(0.7))
                       
                }
                    
            }
            .frame(maxHeight: .infinity,alignment: .bottom)
            .frame(maxWidth: 90)
            .padding(.leading)
            .padding(.vertical)
              
            
        }
        .frame(maxWidth: .infinity)
        .frame(height: 60)
    }
}
//
//#Preview {
//    AppItemView(title: "WhatsApp", description: "Chat to multiple people and share things", buttonText: "Get")
//}
