//
//  AddPurchaseView.swift
//  ReturnReady
//
//  Created by Dharmesh Kumar Tambisetty on 12/29/26.
//  Content: Collects Purchase information

import SwiftUI

struct AddPurchaseView: View {
    @State private var productName = ""
    @State private var productStore = ""
    @State private var productPrice = ""
    
    var onSave : (Purchase) -> Void
    
    var body: some View {
        Form {
            Section ("Product Details"){
                TextField("Name", text: $productName)
                
                TextField("Store", text: $productStore)
                
                TextField("Price", text: $productPrice)
                    .keyboardType(.decimalPad)
            }
            Button("Save Purchase") {
                guard let numericPrice = Double(productPrice) else{ // if price is double succeeds, else conversion fails
                    return
                }
                
                let purchase = Purchase(productName: productName, productStore: productStore, productPrice: numericPrice)
                
                onSave(purchase)
            }
        }
    }
}

#Preview {
    AddPurchaseView{ _ in}
}
