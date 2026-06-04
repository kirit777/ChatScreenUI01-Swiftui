//
//  Models.swift
//  swiftuiDemo
//
//  Created by Kirit on 04/06/26.
//

import Foundation

struct DatingProfile: Identifiable, Hashable {
    
    let id: String
    
    let name: String
    
    let age: Int
    
    let city: String
    
    let distance: String
    
    let imageURL: String
    
    let interests: [String]
    
    let isOnline: Bool
}
