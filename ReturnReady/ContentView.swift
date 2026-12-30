//
//  ContentView.swift
//  ReturnReady
//
//  Created by Mahesh Kumar Tambisetty on 12/29/26.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        VStack (alignment: .leading, spacing: 16) { // Vertical Stack
            Text("ReturnReady")
                .font(.largeTitle)
                .fontWeight(.bold)
            
            Text("Keep Track of what you buy.")
                .foregroundStyle(.secondary)
            
            Text("My Purchases")
                .font(.title2)
                .fontWeight(.semibold)
        }
        .frame(
            maxWidth: .infinity,
            maxHeight: .infinity,
            alignment: .topLeading
        )
        
        .padding()
        
        PurchaseRowView(
            purchase: Purchase(
                productName: "iPhone 18 Pro",
                productStore: "Apple",
                productPrice: 1199.00
            )
        )
    
        PurchaseRowView(
            purchase: Purchase(
                productName: "iPhone Duo",
                productStore: "Apple",
                productPrice: 1999.00
            )
        )
        
    }
}

#Preview {
    ContentView()
}
