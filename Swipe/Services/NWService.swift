//
//  NWService.swift
//  Swipe
//
//  Created by Karthik Rashinkar on 19/12/25.
//

import Foundation

enum NWErrors: Error {
    case invalidURL
    case invalidResponse
}

class NWService {
    func getRequest<Response: Decodable>(url: String) async throws -> Response {
        guard let url = URL(string: url) else {
            throw NWErrors.invalidURL
        }
        
        let(data, response) = try await URLSession.shared.data(from: url)
        
        guard(response as? HTTPURLResponse)?.statusCode == 200 else {
            throw NWErrors.invalidResponse
        }
        
        return try JSONDecoder().decode(Response.self, from: data)
    }
}
