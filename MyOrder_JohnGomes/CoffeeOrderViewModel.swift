//
//  CoffeeOrderViewModel.swift
//  MyOrder_JohnGomes
//
//  Created by John Gomes on 2025-10-17.
//

import Foundation
import CoreData

class CoffeeOrderViewModel: ObservableObject {
    @Published var orders: [CoffeeOrder] = []
    private let context = PersistenceController.shared.container.viewContext

    func fetchOrders() {
        let request: NSFetchRequest<CoffeeOrder> = CoffeeOrder.fetchRequest()
        request.sortDescriptors = [NSSortDescriptor(keyPath: \CoffeeOrder.date, ascending: false)]
        do {
            orders = try context.fetch(request)
        } catch {
            print("Error fetching orders: \(error)")
        }
    }

    func addOrder(type: String, size: String, quantity: Int16) {
        let newOrder = CoffeeOrder(context: context)
        newOrder.id = UUID()
        newOrder.coffeeType = type
        newOrder.size = size
        newOrder.quantity = quantity
        newOrder.date = Date()
        save()
    }

    func updateQuantity(order: CoffeeOrder, newQuantity: Int16) {
        order.quantity = newQuantity
        save()
    }

    func deleteOrder(order: CoffeeOrder) {
        context.delete(order)
        save()
    }

    private func save() {
        do {
            try context.save()
            fetchOrders()
        } catch {
            print("Error saving order: \(error)")
        }
    }
}
