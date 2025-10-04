//
//  FeaturedCardView.swift
//  AppStoreUIClone
//
//  Created by MACBOOK on 03/10/2025.
//

import SwiftUI

struct FeaturedCardView: View {
    var body: some View {
        //ZStack(alignment: .top){
        
        VStack(spacing: 0){
            Image(.img)
                .resizable()
                .frame(maxWidth: .infinity)
               // .containerRelativeFrame(.vertical, count: 3, span: 2, spacing: 0) // 1/3 height
            
            // .scaledToFit()
                .overlay{
                    VStack{
                        Spacer()
                        LinearGradient(
                            colors: [Color.indigo.opacity(0.1),Color.indigo
                                    ],
                            startPoint: .top,
                            endPoint: .bottom
                        )
                        .frame(height:60,alignment: .bottom)
                       
                    }
                }
//            
            
            
            VStack{
                
                HStack{
                    VStack(alignment: .leading,spacing: 8){
                        Text("Limited Time Event".uppercased())
                            .font(.system(size: 12))
                            .frame(maxWidth: .infinity,alignment: .leading)
                            .foregroundColor(Color.white.opacity(0.6))
                        Text("Liwandouski joins efootball")
                            .font(.system(size: 22,weight: .heavy))
                            .frame(maxWidth: .infinity,alignment: .leading)
                            .foregroundColor(Color.white)
                        
                        Text("The 900M downloads and the campaign is on.")
                            .font(.caption)
                            .frame(maxWidth: .infinity,alignment: .leading)
                            .foregroundColor(Color.white.opacity(0.6))
                        Spacer()
                       
                    }
                    .containerRelativeFrame(.horizontal, count: 3, span: 2, spacing: 0) // 1/3 height
                    .padding()
                    .offset(y:-40)
                    
                    
                    Text("")
                        .frame(maxWidth: .infinity,alignment: .leading)
                        .background(
                            Color.clear
                        )
                }
           
            }
            .background{
                Color.indigo
               
            }
          
            .frame(maxWidth: .infinity)
            .frame(maxHeight: .infinity)
        }
        
        .frame(maxWidth: .infinity)
        .frame(maxHeight: .infinity)
    //    .frame(height: 750)
       
        
        .overlay(
            RoundedRectangle(cornerRadius: 20)
                .stroke(Color.indigo, lineWidth: 8)
        )
      
        .overlay {
            VStack{
                Spacer()
                VStack(alignment: .listRowSeparatorTrailing){
                    HStack{
                        
                       
                            Image(.img2)
                                .frame(width: 60, height: 60)
                                .cornerRadius(20)
                            
                            VStack(spacing: 8){
                                Text("eFootBalltm")
                                    .font(.system(size: 13,weight: .semibold))
                                    .frame(maxWidth: .infinity,alignment: .leading)
                                    .foregroundColor(Color.white)
                                
                                Text("Authentic football game!")
                                    .font(.system(size: 12,weight: .regular))
                                    .frame(maxWidth: .infinity,alignment: .leading)
                                    .foregroundColor(Color.white.opacity(0.6))
                            }
                     
                        VStack(spacing: 8){
                            Button {
                                
                            } label: {
                                Text("Get")
                                    .font(.system(size: 22,weight: .semibold))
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
                        .padding([.top,.bottom])
                       
                    }
                    .padding()
                    .padding(.vertical,20)
                    .padding(.horizontal,8)
                    
                }
                .frame(maxWidth: .infinity)
                .frame(height: 80)
                .background(
                    Color.black.opacity(0.2)
                )
               }
        }
        .cornerRadius(20)
        .padding()
        
    }
}

#Preview {
    FeaturedCardView()
}
