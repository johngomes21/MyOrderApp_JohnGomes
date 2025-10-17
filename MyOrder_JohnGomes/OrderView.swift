//
//  OrderView.swift
//  MyOrder_JohnGomes
//
//  Created by John Gomes on 2025-10-17.
//

import SwiftUI

struct OrderView: View {
    @State private var selectedType = "Latte"
    @State private var selectedSize = "Medium"
    @State private var quantity: Int = 1
    @EnvironmentObject var viewModel: CoffeeOrderViewModel

    let coffeeTypes = ["Latte", "Espresso", "Cappuccino", "Americano"]
    let coffeeSizes = ["Small", "Medium", "Large"]

    var body: some View {
        NavigationView {
            Form {
                Section(header: Text("Select Coffee")) {
                    Picker("Type", selection: $selectedType) {
                        ForEach(coffeeTypes, id: \.self) { Text($0) }
                    }
                    Picker("Size", selection: $selectedSize) {
                        ForEach(coffeeSizes, id: \.self) { Text($0) }
                    }
                    Stepper("Quantity: \(quantity)", value: $quantity, in: 1...10)
                }

                Button("Place Order") {
                    viewModel.addOrder(type: selectedType, size: selectedSize, quantity: Int16(quantity))
                }
            }
            .navigationTitle("MyOrder")
            .toolbar {
                NavigationLink("View Orders") {
                    OrdersListView()
                }
            }
        }
    }
}
