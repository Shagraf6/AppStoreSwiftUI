//
//  FeaturedCardView2.swift
//  AppStoreUIClone
//
//  Created by MACBOOK on 03/10/2025.
//

import SwiftUI

struct FeaturedCardView: View {
    let sectionData:StoreSection?
    let app: AppInfo?
    let color:Color
    let image : Image

    var body: some View {
        ZStack{
         image
                .resizable()
            //.frame(maxWidth: .infinity)
            //.scaledToFit()
            //  .padding(.bottom,150)
            
               contentView
                    .overlay{
                        GetAppView(isBgVisible: true)
                    }
            
        }
        .frame(maxWidth:.infinity)
        .frame(height:430)
        //.frame(maxWidth:.infinity,maxHeight: .infinity)
        .cornerRadius(20)
      //  .padding()
    }
    
    var contentView:some View{
        VStack{
           contentStatusView
           Spacer()
            contentDetailsView
        }
        .frame(maxWidth:.infinity,maxHeight: .infinity)
        .overlay(
            RoundedRectangle(cornerRadius: 20)
                .stroke(color, lineWidth: 8)
        )
        .cornerRadius(20)
    }
    
    var contentStatusView:some View{
        HStack{
            VStack{
                Text(sectionData?.title.uppercased() ?? "Happening Now".uppercased())
                    .font(.caption)
                    .fontWeight(.semibold)
                    .padding()
                    .offset(x: 7,y:11)
                
                
            }
            .padding(4)
            .background(color)
            .cornerRadius(20)
            .offset(x: -10,y:-10)
            
            Spacer()
        }
         .foregroundColor(.white)
         .frame(height: 35)
         .frame(maxWidth: .infinity)
    }
    
    var contentDetailsView:some View{
        VStack{
            HStack{
                VStack(alignment: .leading,spacing: 4){
                    Text(app?.category.uppercased() ?? "Limited-TimeEvent".uppercased())
                        .font(.system(size: 12))
                        .frame(maxWidth: .infinity,alignment: .leading)
                        .foregroundColor(Color.white.opacity(0.8))
                    Text(app?.name ?? "Liwandouski joins F")
                        .font(.system(size: 20,weight: .heavy))
                        .frame(maxWidth: .infinity,alignment: .leading)
                        .foregroundColor(Color.white)
                    Text(app?.subtitle ?? "The 900M downloads and the campaign is on.")
                        .font(.caption)
                        .frame(maxWidth: .infinity,alignment: .leading)
                        .foregroundColor(Color.white.opacity(0.8))
                    
                }
                .containerRelativeFrame(.horizontal, count: 3, span: 2, spacing: 20) // 1/3 height
                .padding(20)
                .offset(y:-35)
                
                
                Text("")
                    .frame(maxWidth: .infinity,alignment: .leading)
                    .background(
                        Color.clear
                    )
            }
//            .frame(minH:100)
            .padding(.top,80)
            .padding(.bottom)
            .background{
                gradient
                   }
           
            Spacer()
        }
        .frame(maxWidth: .infinity)
        .frame(height:250)
        .background{
            gradient
               }
               
      }
    
    var gradient:some View{
        LinearGradient(
            gradient: Gradient(colors: [Color.clear,color.opacity(0.0),color.opacity(0.4),color,color,color]),
            startPoint: .top,
            endPoint: .bottom
        )
    }
}

//#Preview {
//    FeaturedCardView(status: "live", color: .red, image: Image(.img))
//}
