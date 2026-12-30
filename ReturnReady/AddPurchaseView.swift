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
    @State private var returnDeadline = Date()
    
    var onSave : (Purchase) -> Void // accepts a purchse and returns nothing
    
    var body: some View {
        Form {
            Section ("Product Details"){
                TextField("Name", text: $productName)
                
                TextField("Store", text: $productStore)
                
                TextField("Price", text: $productPrice)
                    .keyboardType(.decimalPad)
                
                DatePicker("Return Deadline", selection: $returnDeadline, displayedComponents: .date)
            }
            Button("Save Purchase") { // closure
                guard let numericPrice = Double(productPrice) else{ // if price is double succeeds, else conversion fails
                    return
                }
                
                let purchase = Purchase(productName: productName, productStore: productStore, productPrice: numericPrice, returnDeadline: returnDeadline)
                
                onSave(purchase)
            }
        }
    }
}

#Preview {
    AddPurchaseView{ _ in}
}
