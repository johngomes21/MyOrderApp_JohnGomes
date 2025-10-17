//
//  CoffeeOrderViewModel.swift
//  MyOrder_JohnGomes
//
//  Created by John Gomes on 2025-10-17.
//

import Foundation
import CoreData
import Combine

class CoffeeOrderViewModel: ObservableObject {
    // MARK: - Published Orders Array
    @Published var orders: [CoffeeOrder] = []
    private let context: NSManagedObjectContext

    // MARK: - Init
    init() {
        context = PersistenceController.shared.container.viewContext
        fetchOrders()
    }

    // MARK: - Fetch Orders
    func fetchOrders() {
        let request: NSFetchRequest<CoffeeOrder> = CoffeeOrder.fetchRequest()
        request.sortDescriptors = [NSSortDescriptor(keyPath: \CoffeeOrder.date, ascending: false)]
        do {
            let result = try context.fetch(request)
            DispatchQueue.main.async {
                self.orders = result
            }
        } catch {
            print("❌ Error fetching orders: \(error)")
        }
    }

    // MARK: - Add New Order
    func addOrder(type: String, size: String, quantity: Int16) {
        let newOrder = CoffeeOrder(context: context)
        newOrder.id = UUID()
        newOrder.coffeeType = type
        newOrder.size = size
        newOrder.quantity = quantity
        newOrder.date = Date()

        saveContextAndRefresh()
    }

    // MARK: - Update Quantity
    func updateQuantity(order: CoffeeOrder, newQuantity: Int16) {
        order.quantity = newQuantity
        saveContextAndRefresh()
    }

    // MARK: - Delete Single Order
    func deleteOrder(order: CoffeeOrder) {
        context.delete(order)
        saveContextAndRefresh()
    }

    // MARK: - Delete All Orders
    func deleteAllOrders() {
        let fetchRequest: NSFetchRequest<NSFetchRequestResult> = CoffeeOrder.fetchRequest()
        let deleteRequest = NSBatchDeleteRequest(fetchRequest: fetchRequest)

        do {
            try context.execute(deleteRequest)
            try context.save()
            fetchOrders()
            print("✅ All orders deleted successfully")
        } catch {
            print("❌ Error deleting all orders: \(error)")
        }
    }

    // MARK: - Save Context and Refresh
    private func saveContextAndRefresh() {
        do {
            try context.save()
            fetchOrders()
        } catch {
            print("❌ Error saving context: \(error)")
        }
    }
}
