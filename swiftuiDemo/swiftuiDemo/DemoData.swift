//
//  DemoData.swift
//  swiftuiDemo
//
//  Created by Kirit on 04/06/26.
//


import Foundation

enum DemoData {
    
    static let profiles: [DatingProfile] = [
        
        DatingProfile(
            id: UUID().uuidString,
            name: "Alena Siphron",
            age: 22,
            city: "New York",
            distance: "10km away",
            imageURL: "https://images.unsplash.com/photo-1494790108377-be9c29b29330?w=1200",
            interests: [
                "Travel",
                "Cinema",
                "Foodie"
            ],
            isOnline: true
        ),
        
        DatingProfile(
            id: UUID().uuidString,
            name: "Emma Watson",
            age: 24,
            city: "London",
            distance: "5km away",
            imageURL: "https://images.unsplash.com/photo-1517841905240-472988babdf9?w=1200",
            interests: [
                "Books",
                "Music",
                "Coffee"
            ],
            isOnline: true
        ),
        
        DatingProfile(
            id: UUID().uuidString,
            name: "Sophia Lee",
            age: 23,
            city: "Los Angeles",
            distance: "8km away",
            imageURL: "https://images.unsplash.com/photo-1488426862026-3ee34a7d66df?w=1200",
            interests: [
                "Fashion",
                "Photography",
                "Travel"
            ],
            isOnline: false
        ),
        
        DatingProfile(
            id: UUID().uuidString,
            name: "Olivia Brown",
            age: 21,
            city: "Miami",
            distance: "12km away",
            imageURL: "https://images.unsplash.com/photo-1544005313-94ddf0286df2?w=1200",
            interests: [
                "Beach",
                "Fitness",
                "Movies"
            ],
            isOnline: true
        )
    ]
}
