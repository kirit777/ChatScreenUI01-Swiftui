//
//  CustomBottomBar.swift
//  swiftuiDemo
//
//  Created by Kirit on 04/06/26.
//


import SwiftUI

struct CustomBottomBar: View {
    
    @Binding var selectedTab: BottomTab
    
    var body: some View {
        
        HStack(spacing: 0) {
            
            ForEach(BottomTab.allCases, id: \.self) { tab in
                
                tabButton(tab)
            }
        }
        .padding(.horizontal, 10)
        .padding(.vertical, 10)
        .background {
            
            RoundedRectangle(
                cornerRadius: 30,
                style: .continuous
            )
            .fill(
                .ultraThinMaterial
            )
            .overlay {
                
                RoundedRectangle(
                    cornerRadius: 30
                )
                .stroke(
                    Color.white.opacity(0.25),
                    lineWidth: 1
                )
            }
        }
        .shadow(
            color: .black.opacity(0.08),
            radius: 20,
            x: 0,
            y: 10
        )
        .padding(.horizontal, 24)
    }
    
    // MARK: - Tab Button
    
    @ViewBuilder
    private func tabButton(
        _ tab: BottomTab
    ) -> some View {
        
        Button {
            
            withAnimation(
                .spring(
                    response: 0.35,
                    dampingFraction: 0.8
                )
            ) {
                
                selectedTab = tab
            }
            
        } label: {
            
            VStack(spacing: 6) {
                
                ZStack {
                    
                    if selectedTab == tab {
                        
                        Circle()
                            .fill(
                                AppColors.primaryPink
                            )
                            .frame(
                                width: 42,
                                height: 42
                            )
                    }
                    
                    Image(systemName: tab.icon)
                        .font(
                            .system(
                                size: 18,
                                weight: .semibold
                            )
                        )
                        .foregroundStyle(
                            selectedTab == tab
                            ? .white
                            : .gray
                        )
                }
                
                if selectedTab == tab {
                    
                    Capsule()
                        .fill(
                            AppColors.primaryPink
                        )
                        .frame(
                            width: 18,
                            height: 4
                        )
                        .transition(.opacity)
                } else {
                    
                    Color.clear
                        .frame(
                            width: 18,
                            height: 4
                        )
                }
            }
            .frame(maxWidth: .infinity)
        }
        .buttonStyle(.plain)
    }
}

// MARK: - Bottom Tabs

enum BottomTab: CaseIterable {
    
    case home
    case discover
    case likes
    case chats
    case profile
    
    var icon: String {
        
        switch self {
            
        case .home:
            return "house.fill"
            
        case .discover:
            return "safari.fill"
            
        case .likes:
            return "heart.fill"
            
        case .chats:
            return "message.fill"
            
        case .profile:
            return "person.fill"
        }
    }
}

#Preview {
    
    struct PreviewWrapper: View {
        
        @State private var tab: BottomTab = .likes
        
        var body: some View {
            
            ZStack {
                
                LinearGradient(
                    colors: [
                        AppColors.backgroundTop,
                        AppColors.backgroundBottom
                    ],
                    startPoint: .top,
                    endPoint: .bottom
                )
                .ignoresSafeArea()
                
                VStack {
                    
                    Spacer()
                    
                    CustomBottomBar(
                        selectedTab: $tab
                    )
                }
            }
        }
    }
    
    return PreviewWrapper()
}