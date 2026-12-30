//
//  Purchase.swift
//  ReturnReady
//
//  Created by Dharmesh Kumar Tambisetty on 12/29/26.
//  Content: What a purchase is

import Foundation

struct Purchase: Identifiable, Codable {
    let id: UUID // Creates unique id for each purchase
    var productName: String
    var productStore: String
    var productPrice: Double
    var returnDeadline: Date // date value
    
    init( // intializing property for each unique id
            id: UUID = UUID(),
            productName: String,
            productStore: String,
            productPrice: Double,
            returnDeadline: Date
        ) {
            self.id = id
            self.productName = productName
            self.productStore = productStore
            self.productPrice = productPrice
            self.returnDeadline = returnDeadline
        }
    
    // Computated properties
    var formattedPrice: String{
        String(format: "$%.2f", productPrice)
    }
    
    var isReturnAvailable: Bool {
        returnDeadline >= Date() // compares dates' values
    }
    
    var returnStatus: String{
        if isReturnAvailable {
            return "Return Available"
        } else {
            return "Return Expired"
        }
    }
    
}
