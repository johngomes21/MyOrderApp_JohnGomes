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
                    VStack(alignment: .leading, spacing: 4) {
                        Text(order.coffeeType ?? "Unknown")
                            .font(.headline)
                        Text("Size: \(order.size ?? "N/A") | Qty: \(order.quantity)")
                            .font(.subheadline)
                        if let date = order.date {
                            Text(date.formatted(date: .abbreviated, time: .shortened))
                                .font(.caption)
                                .foregroundColor(.gray)
                        }
                    }

                    Spacer()

                    HStack {
                        Button("+") {
                            viewModel.updateQuantity(order: order, newQuantity: order.quantity + 1)
                        }
                        .buttonStyle(BorderlessButtonStyle())

                        Button("-") {
                            if order.quantity > 1 {
                                viewModel.updateQuantity(order: order, newQuantity: order.quantity - 1)
                            }
                        }
                        .buttonStyle(BorderlessButtonStyle())
                    }
                }
            }
            .onDelete { indexSet in
                indexSet.map { viewModel.orders[$0] }.forEach(viewModel.deleteOrder)
            }
        }
        .navigationTitle("Orders")
        .onAppear {
            viewModel.fetchOrders()
        }
    }
}
