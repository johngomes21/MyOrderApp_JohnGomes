//
//  MyOrder_JohnGomesApp.swift
//  MyOrder_JohnGomes
//
//  Created by John Gomes on 2025-10-17.
//

import SwiftUI
import CoreData

import SwiftUI

@main
struct MyOrder_JohnGomesApp: App {
    @StateObject private var viewModel = CoffeeOrderViewModel()

    var body: some Scene {
        WindowGroup {
            OrderView()
                .environmentObject(viewModel)
        }
    }
}
