//
//  Constant.swift
//  swiftuiDemo
//
//  Created by Kirit on 04/06/26.
//

import SwiftUI

enum AppColors {
    
    // MARK: - Main Theme
    
    static let backgroundTop = Color(
        red: 0.98,
        green: 0.95,
        blue: 0.96
    )
    
    static let backgroundBottom = Color(
        red: 0.96,
        green: 0.88,
        blue: 0.91
    )
    
    // MARK: - Accent
    
    static let primaryPink = Color(
        red: 1.00,
        green: 0.40,
        blue: 0.65
    )
    
    static let primaryPinkDark = Color(
        red: 0.93,
        green: 0.22,
        blue: 0.55
    )
    
    // MARK: - Text
    
    static let title = Color.white
    
    static let subtitle = Color.white.opacity(0.75)
    
    static let darkText = Color(
        red: 0.15,
        green: 0.15,
        blue: 0.18
    )
    
    // MARK: - Glass
    
    static let glassWhite = Color.white.opacity(0.22)
    
    static let glassBorder = Color.white.opacity(0.45)
    
    static let glassShadow = Color.black.opacity(0.08)
    
    // MARK: - Bottom Bar
    
    static let tabInactive = Color.gray.opacity(0.7)
    
    static let tabActive = primaryPink
}
