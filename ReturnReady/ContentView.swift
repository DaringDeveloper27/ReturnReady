//
//  ContentView.swift
//  ReturnReady
//
//  Created by Dharmesh Kumar Tambisetty on 12/29/26.
//  Content: Displays and manages purchases

import SwiftUI

struct ContentView: View {
    @State private var purchases = [
        Purchase(
            productName: "iPhone 18 Pro",
            productStore: "Apple",
            productPrice: 1199.00,
            returnDeadline: Date()
        ),
        Purchase(
            productName: "iPhone Duo",
            productStore: "Apple",
            productPrice: 1999.00,
            returnDeadline: Date()
        ),
        Purchase(
            productName: "Apple Watch Series 12",
            productStore: "Apple",
            productPrice: 399.00,
            returnDeadline: Date()
        )
    ]
    func savePurchases(){
        if let encoded = try? JSONEncoder().encode(purchases){ // create JSON coneverter and converts purchases into data
            UserDefaults.standard.set(encoded, forKey: "purchases")
        }
    }
    @State private var showingAddPurchase = false
    @State private var selectedFilter: PurchaseFilter = .all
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
            
            // Filter Style
            Picker("Filter", selection: $selectedFilter) {
                ForEach(PurchaseFilter.allCases, id: \.self) { filter in
                    Text(filter.rawValue)
                        .tag(filter)
                }
            }
            .pickerStyle(.segmented)
            
            List{
                ForEach(filteredPurchases) { purchase in
                    PurchaseRowView(purchase: purchase)
                }
                .onDelete(perform: deletePurchases(at:))
            }
            .listStyle(.plain)
            .frame(maxHeight: .infinity)
            
            Button("Add Purchase"){
                showingAddPurchase = true
            }
            .buttonStyle(.borderedProminent)
            
            
        }.sheet(isPresented: $showingAddPurchase) // opens another section of the page, like a smaller screen
        {
            AddPurchaseView { // implementation of onSave
                purchase in purchases.append(purchase)
                savePurchases()
                showingAddPurchase = false
            }
        }
        .onAppear{
            loadPurchases()
        }
        .frame(
            maxWidth: .infinity,
            maxHeight: .infinity,
            alignment: .topLeading
        ).padding()
        
        
    }
    
    var filteredPurchases: [Purchase] {
        switch selectedFilter {
        case .all:
            return purchases

        case .active:
            return purchases.filter { // creates array of only available elements
                $0.isReturnAvailable // if return is available
            }

        case .expired:
            return purchases.filter {
                !$0.isReturnAvailable // if return not available
            }
        }
    }
    
    func loadPurchases(){
        if let data = UserDefaults.standard.data(forKey: "purchases"){
            if let decoded = try? JSONDecoder().decode(
                [Purchase].self, from:data
            ){
                purchases = decoded
            }
            
        }
    }
    func deletePurchases(at offsets: IndexSet){ // uses UUIDs to delete than array positions
        let purchasesToDelete = offsets.map{
            filteredPurchases[$0].id
        }
        
        purchases.removeAll{
            purchasesToDelete.contains($0.id)
        }
        savePurchases()
    }
    
}

#Preview {
    ContentView()
}
