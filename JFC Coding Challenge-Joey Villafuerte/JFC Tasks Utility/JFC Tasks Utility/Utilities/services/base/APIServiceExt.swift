//
//  APIServiceExt.swift
//  JFC Tasks Utility
//
//  Created by Joey Villafuerte on 1/10/26.
//

class APIServiceExt<T: APIEndpoint> {
    
    var service: APIService<T>
    
    init(service: APIService<T>? = nil) {
        self.service = service ?? APIService<T>()
    }
}
