//
//  Service.swift
//  EmptyUIKit
//
//  Created by localadmin on 02/06/2026.
//

import Foundation
protocol ServiceProtocol {
    func fetchData() async throws -> [String]
}

final class Service: ServiceProtocol {
    
    enum ServiceError: Error {
        case unknown
    }
    
    func fetchData() async throws -> [String] {
        
        //We can simulate a delay in fetching remote data
        //try await Task.sleep(nanoseconds: 1000000000)
    
        //or throw an error
        //throw ServiceError.unknown
        
        //or return the expected fake data
        return ["Hello", "World"]
    }
    
}
