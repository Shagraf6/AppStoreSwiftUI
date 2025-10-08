//
//  HomeViewModel.swift
//  AppStoreUIClone
//
//  Created by MACBOOK on 08/10/2025.
//

import Foundation

class HomeViewModel:ObservableObject{
    
    let url = "https://mocki.io/v1/57e36e88-98e6-459c-b2b4-29c92dab222d"
    
    @Published var appData:AppStoreData?
    
    func fetchData(completionHandler: @escaping (String?, AppStoreData?) -> ()){
        
        guard let url = URL(string: url) else {
            completionHandler(
                "invalid url", nil
            )
            return
        }
        
        URLSession.shared.dataTask(with:URLRequest(url: url)) { data, response, error in
            
            if error != nil{
                completionHandler(
                    "\(error?.localizedDescription)", nil
                )
                return
            }
            else{
                
                guard let httpResponse = response as? HTTPURLResponse,
                      (200...299).contains(httpResponse.statusCode) else {
                    completionHandler(
                        "invaalid response", nil
                    )
                    return
                }
                
                guard let data = data else{
                    completionHandler(
                        "invalid data", nil
                    )
                    return
                }
                
                
                do {
                    let decodedData =  try JSONDecoder().decode(AppStoreData.self,from: data)
                    completionHandler(
                        nil, decodedData
                    )
                }
                catch{
                    completionHandler(
                        "faileed to decode", nil
                    )
                }
                
            }
        }.resume()
    }
    
    func fetchDataUsingAsync() async throws -> AppStoreData {
        
        let (data, response) = try await URLSession.shared.data(from: URL(string: url)!)
        
       
        guard let httpResponse = response as? HTTPURLResponse,
                  (200...299).contains(httpResponse.statusCode) else {
                throw URLError(.badServerResponse)
            }
        
        let decodedData = try JSONDecoder().decode(AppStoreData.self, from: data)
        return decodedData
        
    }
    
}
