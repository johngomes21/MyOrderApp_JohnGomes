//
//  CoffeeOrder.swift
//  MyOrder_JohnGomes
//
//  Created by John Gomes on 2025-10-17.
//

import Foundation
import CoreData

@objc(CoffeeOrder)
public class CoffeeOrder: NSManagedObject, Identifiable {

    @nonobjc public class func fetchRequest() -> NSFetchRequest<CoffeeOrder> {
        return NSFetchRequest<CoffeeOrder>(entityName: "CoffeeOrder")
    }

    @NSManaged public var id: UUID?
    @NSManaged public var coffeeType: String?
    @NSManaged public var size: String?
    @NSManaged public var quantity: Int16
    @NSManaged public var date: Date?
}

extension CoffeeOrder {
    static var preview: CoffeeOrder {
        let context = PersistenceController.shared.container.viewContext
        let order = CoffeeOrder(context: context)
        order.id = UUID()
        order.coffeeType = "Latte"
        order.size = "Medium"
        order.quantity = 2
        order.date = Date()
        return order
    }
}
