//
//  ReviewsSheetView.swift
//  Swipe
//
//  Created by Karthik Rashinkar on 19/12/25.
//

import SwiftUI

struct ReviewsSheetView: View {
    let reviews: [Review]

    var body: some View {
        NavigationStack {
            List(reviews) { review in
                VStack(alignment: .leading, spacing: 8) {
                    HStack {
                        Text(review.reviewerName)
                            .font(.headline)

                        Spacer()

                        Text("\(review.rating)")
                            .font(.subheadline)
                    }

                    Text(review.comment)
                        .font(.body)
                        .foregroundStyle(.secondary)
                }
                .padding(.vertical, 6)
            }
            .navigationTitle("Reviews")
        }
    }
}
