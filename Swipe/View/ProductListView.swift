//
//  ProductListView.swift
//  Swipe
//
//  Created by Karthik Rashinkar on 19/12/25.
//

import SwiftUI

struct ProductListView: View {
    @State private var productVM = ProductViewModel()
    @State private var selectedProduct: Product?

    var body: some View {
        NavigationStack {
            ScrollView {
                LazyVStack(spacing: 12) {
                    ForEach(productVM.products) { product in
                        ProductDetailView(product: product)
                            .padding(.horizontal)
                            .onTapGesture {
                                selectedProduct = product
                            }
                    }
                }
            }
            .navigationTitle("Products")
            .task {
                await productVM.getAllProducts()
            }
            .sheet(item: $selectedProduct) { product in
                ReviewsSheetView(reviews: product.reviews)
            }
        }
    }
}

#Preview {
    ProductListView()
}

struct ProductDetailView: View {
    var product: Product
    var body: some View {
        HStack {
            if let url = URL(string: product.thumbnail) {
                AsyncImage(url: url) { image in
                    
                    image
                        .resizable()
                        .scaledToFit()
                        .frame(width: 100, height: 100)
                    
                } placeholder: {
                    ProgressView()
                }
            }
            
            productList()
        }
        .contentShape(Rectangle())
    }
    
    @ViewBuilder
    func productList() -> some View {
        VStack(alignment: .leading) {
            Text(product.title)
                .font(.title)
            
            Text(product.description)
                .font(.headline)
            
            Text("\(product.minimumOrderQuantity)")
                .font(.default)
            
            Text("Avg rating: ")
        }
    }
}
