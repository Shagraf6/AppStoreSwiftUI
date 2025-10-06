//
//  GetAppView.swift
//  AppStoreUIClone
//
//  Created by MACBOOK on 04/10/2025.
//

import SwiftUI

struct GetAppView: View {
    let isBgVisible:Bool
    var body: some View {
        VStack{
            Spacer()
            VStack{
                
                HStack{
                    Image(.img2)
                        .resizable()
                       // .scaledToFit()
                        .frame(width: 50, height: 50)
                        .cornerRadius(12)
                    
                    VStack(spacing: 4){
                        Text("eFootBalltm")
                            .font(.system(size: 13,weight: .semibold))
                            .frame(maxWidth: .infinity,alignment: .leading)
                            .foregroundColor(Color.white)
                        
                        Text("Authentic football game!")
                            .font(.system(size: 12,weight: .regular))
                            .frame(maxWidth: .infinity,alignment: .leading)
                            .foregroundColor(Color.white.opacity(0.6))
                    }
                    
                    VStack(spacing: 4){
                        Button {
                            
                        } label: {
                            Text("Get")
                                .font(.system(size: 18,weight: .semibold))
                                .foregroundColor(Color.white)
                                .padding(.horizontal,18)
                                .padding(.vertical,6)
                                .background(Color.white.opacity(0.4))
                                .clipShape(.capsule)
                            
                        }
                        Text("In-App Purchases")
                            .font(.system(size: 8,weight: .light))
                            .foregroundColor(Color.white.opacity(0.7))
                    }
                    .padding(.top,4)
                 
                }
            }
            .frame(height:40)
            .padding(20)
            .background(isBgVisible ?  Color.black.opacity(0.3) : .clear)
        }
        .frame(maxWidth:.infinity,maxHeight: .infinity)
    }
}

#Preview {
    GetAppView(isBgVisible: true)
}
