//
//  RootModel.swift
//  AppStoreUIClone
//
//  Created by MACBOOK on 08/10/2025.
//

import Foundation

import Foundation

// MARK: - Root Model
struct AppStoreData: Codable {
    let storeSections: [StoreSection]
}

// MARK: - Store Section
struct StoreSection: Codable, Identifiable {
    var id: String { sectionId }
    let sectionId: String
    let title: String
    let subtitle: String?
    let layout: LayoutType
    let apps: [AppInfo]
    
    enum LayoutType: String, Codable {
        case carousel
        case list
        case grid
    }
}

// MARK: - App Info
struct AppInfo: Codable, Identifiable {
    let id: String
    let name: String
    let subtitle: String?
    let iconURL: URL
    let category: String
    let rating: Double?
    let reviewCount: Int?
    let description: String?
    let price: String
    let inAppPurchases: Bool?
    let screenshots: [URL]?
    let downloadURL: URL?
    let rank: Int?
}
