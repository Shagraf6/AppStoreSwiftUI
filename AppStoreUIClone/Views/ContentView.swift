//
//  ContentView.swift
//  AppStoreUIClone
//
//  Created by MACBOOK on 03/10/2025.
//

import SwiftUI

struct ContentView: View {
   
    @ObservedObject var viewModel = HomeViewModel()
    
    var body: some View {
        ScrollView(showsIndicators: false){
            VStack(spacing: 16) {
                header
                    .padding(.horizontal)
//                FeaturedCardView(status: "Happening Now", color: Color.indigo, image: Image(.player))
//                    .padding(.horizontal)
              
                FeaturedCardView(sectionData: viewModel.appData?.storeSections[0], app: viewModel.appData?.storeSections[0].apps[0], color: Color.indigo, image: Image(.player))
                    .padding(.horizontal)
              
                topTrendingView
                    .padding(.horizontal)
                BuildYourWorldView
                 .padding(.horizontal)
                gameListView
                
                Spacer()
            }
           
        }
        .frame(maxWidth: .infinity,maxHeight: .infinity)
        .onAppear{
//            DispatchQueue.global(qos: .userInitiated).async {
//                viewModel.fetchData { error, data in
//                    
//                    if let data {
//                        print(data)
//                    }
//                    else{
//                        print("error: \(error ?? "couldn't fetch data")")
//                    }
//                }
//                
//            }
            
            
            Task(priority: .userInitiated) {
                do{
                    viewModel.appData = try  await viewModel.fetchDataUsingAsync()
                    print(viewModel.appData)
                }
                catch{
                    print(error.localizedDescription)
                }
            }
        }
    }
    
    var header:some View{
        HStack{
            Text("Today")
                .font(.largeTitle)
                .fontWeight(.heavy)
            
            Spacer()
            
            Image(.img)
                .resizable()
                .frame(width: 40,height: 40)
                .scaledToFit()
                .clipShape(.circle)
        }
    }
    
    var topTrendingView:some View{
        VStack(spacing: 8){
            Text(viewModel.appData?.storeSections[1].title.uppercased() ?? "Now Trending".uppercased())
                .font(.caption)
                .foregroundColor(.white.opacity(0.6))
                .frame(maxWidth: .infinity,alignment: .leading)
            
            
            Text(viewModel.appData?.storeSections[1].subtitle ?? "Hot this week")
                .font(.title)
                .fontWeight(.heavy)
                .frame(maxWidth: .infinity,alignment: .leading)
                .padding(.bottom)
            
//            VStack(spacing: 25){
//                AppItemView(title: "WhatsApp", description: "Chat to multiple people and share things", buttonText: "Get")
//                AppItemView(title: "WhatsApp", description: "Chat to multiple people and share things", buttonText: "Update")
//                AppItemView(title: "WhatsApp", description: "Chat to multiple people and share things", buttonText: "Update")
//                AppItemView(title: "WhatsApp", description: "Chat to multiple people and share things", buttonText: "Get")
//                AppItemView(title: "WhatsApp", description: "Chat to multiple people and share things", buttonText: "Get")
//            }
            
            if let apps = viewModel.appData?.storeSections[1].apps{
                VStack(spacing: 25){
                    ForEach(apps){ app in
                        AppItemView(app: app, buttonText: "Get")
                    }
                }
            }
        }
        .frame(maxWidth: .infinity)
        .frame(maxHeight: .infinity,alignment: .leading)
        .padding(20)
        .background(Color.gray.opacity(0.2))
        .cornerRadius(20)
    }
    
    var BuildYourWorldView:some View{
        VStack(spacing: 8){
            Text("Build your world")
                .font(.title2)
                .fontWeight(.heavy)
                .frame(maxWidth: .infinity,alignment: .leading)
                .padding(.top)
            
            
            FeaturedCardView(sectionData: viewModel.appData?.storeSections[1], app: viewModel.appData?.storeSections[1].apps[1],  color: .green, image: Image(.images))
            
        }
        .frame(maxWidth: .infinity)
        .frame(maxHeight: .infinity,alignment: .leading)
        
        //.frame(height: 350)
    }
    
    var gameListView:some View{
        
        VStack{
            ScrollView(.horizontal,showsIndicators: false) {
                HStack(spacing: 25) {
                    ForEach(0..<5, id: \.self) { index in
                        GameItemView(title: "Solitaire", description: "Play new challenges")
                            .shadow(radius: 5, x: 5, y: 5)
                            .frame(width: UIScreen.main.bounds.width - 50, height: 300)
                          
                    }
                }
                .scrollTargetLayout() // Align content to the view
            }
            .contentMargins(16, for: .scrollContent) // Add padding
            .scrollTargetBehavior(.viewAligned) // Align content behavior
        }
        .frame(maxWidth: .infinity)
        .frame(maxHeight: .infinity,alignment: .leading)
        
    }
}

#Preview {
    ContentView()
}
