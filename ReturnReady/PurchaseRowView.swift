//
//  PurchaseRowView.swift
//  ReturnReady
//
//  Created by Dharmesh Kumar Tambisetty on 12/29/26.
//  Content: How a purchase looks

import SwiftUI

struct PurchaseRowView: View {
    var purchase: Purchase // Stored Property
    var body: some View {
        
        HStack{ // Horizontal Stack
            Image(systemName: "iphone") // SF Symbol
                .font(.title)
                .foregroundStyle(.blue)
            
            VStack(alignment: .leading){ // VStack in HStack creates the side by side with leading paired with.
                Text(purchase.productName)
                    .font(.headline)
                
                Text(purchase.productStore)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                
                Text(purchase.returnStatus)
                    .font(.caption)
                    .foregroundStyle(
                        purchase.isReturnAvailable ? .green : .red
                    )
                
            }
            Spacer()
            
            Text(purchase.formattedPrice).font(.headline)
            

        }
        .background(.gray.opacity(0.1))
        .padding()
        .clipShape(.rect(cornerRadius: 20))
        
    }
}

#Preview {
    // Taking inputs
    PurchaseRowView(
        purchase: Purchase(
            productName: "iPhone 18 Pro",
            productStore: "Apple",
            productPrice: 1199.00,
            returnDeadline: Date()
        )
    )
}
