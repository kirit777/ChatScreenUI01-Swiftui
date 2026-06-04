//
//  AvatarStripView.swift
//  swiftuiDemo
//
//  Created by Kirit on 04/06/26.
//


import SwiftUI

struct AvatarStripView: View {
    
    let profiles: [DatingProfile]
    
    @Binding var selectedProfile: DatingProfile
    
    var body: some View {
        
        ScrollView(
            .horizontal,
            showsIndicators: false
        ) {
            
            HStack(spacing: 18) {
                
                ForEach(profiles) { profile in
                    
                    AvatarItem(
                        profile: profile,
                        isSelected: selectedProfile.id == profile.id
                    )
                    .onTapGesture {
                        
                        withAnimation(
                            .spring(
                                response: 0.35,
                                dampingFraction: 0.8
                            )
                        ) {
                            
                            selectedProfile = profile
                        }
                    }
                }
            }
            .padding(.horizontal, 24)
            .padding(.vertical, 10)
        }
    }
}

// MARK: - Avatar Item

private struct AvatarItem: View {
    
    let profile: DatingProfile
    let isSelected: Bool
    
    var body: some View {
        
        ZStack(alignment: .bottomTrailing) {
            
            AsyncImage(
                url: URL(string: profile.imageURL)
            ) { image in
                
                image
                    .resizable()
                    .scaledToFill()
                
            } placeholder: {
                
                Circle()
                    .fill(
                        Color.gray.opacity(0.2)
                    )
                    .overlay {
                        
                        ProgressView()
                    }
            }
            .frame(
                width: isSelected ? 72 : 62,
                height: isSelected ? 72 : 62
            )
            .clipShape(Circle())
            .overlay {
                
                Circle()
                    .stroke(
                        isSelected
                        ? AppColors.primaryPink
                        : Color.white.opacity(0.4),
                        lineWidth: isSelected ? 4 : 1.5
                    )
            }
            .shadow(
                color: isSelected
                ? AppColors.primaryPink.opacity(0.35)
                : .clear,
                radius: 10
            )
            
            // MARK: - Online Indicator
            
            if profile.isOnline {
                
                Circle()
                    .fill(.green)
                    .frame(width: 14, height: 14)
                    .overlay {
                        
                        Circle()
                            .stroke(
                                Color.white,
                                lineWidth: 2
                            )
                    }
            }
        }
        .animation(
            .spring(
                response: 0.35,
                dampingFraction: 0.8
            ),
            value: isSelected
        )
    }
}

#Preview {
    
    struct PreviewWrapper: View {
        
        @State private var profile =
        DemoData.profiles[0]
        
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
                    
                    AvatarStripView(
                        profiles: DemoData.profiles,
                        selectedProfile: $profile
                    )
                }
            }
        }
    }
    
    return PreviewWrapper()
}