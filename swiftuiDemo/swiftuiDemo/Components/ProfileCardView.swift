//
//  ProfileCardView.swift
//  swiftuiDemo
//
//  Created by Kirit on 04/06/26.
//


import SwiftUI

struct ProfileCardView: View {
    
    let profile: DatingProfile
    
    var onMessageTap: (() -> Void)? = nil
    
    var body: some View {
        
        ZStack {
            
            // MARK: - Image
            
            AsyncImage(
                url: URL(string: profile.imageURL)
            ) { image in
                
                image
                    .resizable()
                    .scaledToFill()
                
            } placeholder: {
                
                Rectangle()
                    .fill(Color.gray.opacity(0.2))
                    .overlay {
                        
                        ProgressView()
                    }
            }
            
            // MARK: - Dark Gradient
            
            LinearGradient(
                colors: [
                    .clear,
                    Color.black.opacity(0.15),
                    Color.black.opacity(0.65)
                ],
                startPoint: .top,
                endPoint: .bottom
            )
            
            // MARK: - Content
            
            VStack {
                
                Spacer()
                
                VStack(spacing: 16) {
                    
                    // MARK: - Name
                    
                    VStack(spacing: 6) {
                        
                        Text("\(profile.name), \(profile.age)")
                            .font(
                                .system(
                                    size: 34,
                                    weight: .bold
                                )
                            )
                            .foregroundStyle(.white)
                        
                        Text("\(profile.city) • \(profile.distance)")
                            .font(.system(size: 16))
                            .foregroundStyle(
                                .white.opacity(0.85)
                            )
                    }
                    
                    // MARK: - Interests
                    
                    HStack(spacing: 10) {
                        
                        ForEach(profile.interests, id: \.self) { item in
                            
                            Text(item)
                                .font(
                                    .system(
                                        size: 13,
                                        weight: .medium
                                    )
                                )
                                .foregroundStyle(.white)
                            
                            if item != profile.interests.last {
                                
                                Circle()
                                    .fill(
                                        Color.white.opacity(0.6)
                                    )
                                    .frame(width: 4)
                            }
                        }
                    }
                    
                    // MARK: - Actions
                    
                    HStack(spacing: 24) {
                        
                        ActionButton(
                            icon: "xmark",
                            size: 52,
                            backgroundColor: .white.opacity(0.15)
                        )
                        
                        ActionButton(
                            icon: "heart.fill",
                            size: 62,
                            backgroundColor: AppColors.primaryPink
                        )
                        
                        ActionButton(
                            icon: "message",
                            size: 52,
                            backgroundColor: .white.opacity(0.15), onMessageTap: {
                                onMessageTap?()
                            }
                        )
                    }
                }
                .padding(.bottom, 34)
            }
        }
        .clipShape(
            RoundedRectangle(
                cornerRadius: 42,
                style: .continuous
            )
        )
        .overlay {
            
            RoundedRectangle(
                cornerRadius: 42
            )
            .stroke(
                Color.white.opacity(0.15),
                lineWidth: 1
            )
        }
        .shadow(
            color: AppColors.primaryPink.opacity(0.18),
            radius: 35,
            x: 0,
            y: 20
        )
    }
}

// MARK: - Action Button

private struct ActionButton: View {
    
    let icon: String
    let size: CGFloat
    let backgroundColor: Color
    var onMessageTap: (() -> Void)? = nil
    
    var body: some View {
        
        Button {
            onMessageTap?()
        } label: {
            
            Image(systemName: icon)
                .font(
                    .system(
                        size: 20,
                        weight: .bold
                    )
                )
                .foregroundStyle(.white)
                .frame(
                    width: size,
                    height: size
                )
                .background(
                    Circle()
                        .fill(backgroundColor)
                )
                .overlay {
                    
                    Circle()
                        .stroke(
                            Color.white.opacity(0.15),
                            lineWidth: 1
                        )
                }
        }
    }
}

#Preview {
    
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
        
        ProfileCardView(
            profile: DemoData.profiles[0]
        )
        .frame(
            width: 320,
            height: 520
        )
    }
}
