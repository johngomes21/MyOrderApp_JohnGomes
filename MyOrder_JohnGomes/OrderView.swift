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
                // MARK: - Coffee Selection Section
                Section(header: Text("Select Coffee Details")) {
                    Picker("Type", selection: $selectedType) {
                        ForEach(coffeeTypes, id: \.self) { Text($0) }
                    }

                    Picker("Size", selection: $selectedSize) {
                        ForEach(coffeeSizes, id: \.self) { Text($0) }
                    }

                    Stepper("Quantity: \(quantity)", value: $quantity, in: 1...10)
                }

                // MARK: - Place Order Button
                Section {
                    Button("Place Order") {
                        viewModel.addOrder(
                            type: selectedType,
                            size: selectedSize,
                            quantity: Int16(quantity)
                        )
                    }
                    .frame(maxWidth: .infinity, alignment: .center)
                }

                // MARK: - Delete All Orders Button
                Section {
                    Button(role: .destructive) {
                        viewModel.deleteAllOrders()
                    } label: {
                        Text("Delete All Orders")
                            .frame(maxWidth: .infinity, alignment: .center)
                    }
                }
            }
            .navigationTitle("MyOrder")
            .toolbar {
                NavigationLink("Orders") {
                    OrdersListView()
                }
            }
        }
    }
}
