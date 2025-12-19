//
//  ProductViewModel.swift
//  Swipe
//
//  Created by Karthik Rashinkar on 19/12/25.
//

import Foundation

@Observable
class ProductViewModel {
    var products: [Product] = []
    var productModel: ProductsModel?
    var apiClient = NWService()
    func getAllProducts() async {
        do {
            productModel = try await apiClient.getRequest(url: "https://dummyjson.com/products")
            products = productModel?.products ?? []
            print(products)
        } catch  {
            print("Error: ", error)
        }
    }
    
}
