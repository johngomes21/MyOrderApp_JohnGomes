//
//  OrdersListView.swift
//  MyOrder_JohnGomes
//
//  Created by John Gomes on 2025-10-17.
//

import SwiftUI

struct OrdersListView: View {
    @EnvironmentObject var viewModel: CoffeeOrderViewModel

    var body: some View {
        List {
            ForEach(viewModel.orders) { order in
                HStack {
                    VStack(alignment: .leading) {
                        Text(order.coffeeType ?? "")
                            .font(.headline)
                        Text("Size: \(order.size ?? "") | Qty: \(order.quantity)")
                            .font(.subheadline)
                    }
                    Spacer()
                    Button("+") {
                        viewModel.updateQuantity(order: order, newQuantity: order.quantity + 1)
                    }
                    Button("-") {
                        if order.quantity > 1 {
                            viewModel.updateQuantity(order: order, newQuantity: order.quantity - 1)
                        }
                    }
                }
            }
            .onDelete { indexSet in
                indexSet.map { viewModel.orders[$0] }.forEach(viewModel.deleteOrder)
            }
        }
        .navigationTitle("Orders")
        .onAppear { viewModel.fetchOrders() }
    }
}
