//
//  ProductModel.swift
//  Swipe
//
//  Created by Karthik Rashinkar on 19/12/25.
//

/*
 Show a list of products with each item having theses details:
 * title
 * description
 * minimumOrderQuantity
 * thumbnail
 * Show average rating of product

 Once any product is clicked, show the list of all reviews with comment, rating and reviewerName
 */

import Foundation

struct ProductsModel: Decodable {
    let products: [Product]
}

struct Product: Decodable, Identifiable {
    let id: Int
    let title: String
    let description: String
    let minimumOrderQuantity: Int
    let thumbnail: String
    let reviews: [Review]
}

struct Review: Identifiable, Codable {
    let id: Int?
    let rating: Int
    let comment: String
    let reviewerName: String
}


