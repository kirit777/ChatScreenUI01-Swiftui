//
//  DiscoveryScreen.swift
//  swiftuiDemo
//
//  Created by Kirit on 04/06/26.
//


import SwiftUI

struct DiscoveryScreen: View {
    
    @State private var selectedProfile =
    DemoData.profiles[0]
    
    @State private var selectedTab: BottomTab = .likes
    
    @State private var showChatScreen = false

    @State private var showChatList = false
    
    @State private var showNotification = false
    
    var body: some View {
        
        ZStack {
            
            // MARK: - Background
            
            backgroundView
            
            VStack(spacing: 0) {
                
                // MARK: - Header
                
                headerView
                
                // MARK: - Profile Card
                
                ProfileCardView(
                    profile: selectedProfile,
                    onMessageTap: {
                        
                        showChatScreen = true
                    }
                )
                .padding(.horizontal, 24)
                .padding(.top, 10)
                .frame(maxHeight: .infinity)
                .transition(
                    .opacity.combined(
                        with: .scale
                    )
                )
                .id(selectedProfile.id)
                
                // MARK: - Avatars
                
                AvatarStripView(
                    profiles: DemoData.profiles,
                    selectedProfile: $selectedProfile
                )
                .padding(.top, 20)
                
                // MARK: - Bottom Bar
                
                CustomBottomBar(
                    selectedTab: $selectedTab
                )
                .padding(.bottom, 20)
                .padding(.top, 10)
            }
        }
        .animation(
            .spring(
                response: 0.4,
                dampingFraction: 0.85
            ),
            value: selectedProfile
        )
        .navigationDestination(
            isPresented: $showChatScreen
        ) {
            
            ChatDetailScreen()
        }

        .navigationDestination(
            isPresented: $showChatList
        ) {
            
            ChatListScreen()
        }
        .onChange(of: selectedTab) { newValue in
            
            if newValue == .chats {
                
                showChatList = true
                
                DispatchQueue.main.asyncAfter(
                    deadline: .now() + 0.2
                ) {
                    
                    selectedTab = .likes
                }
            }
        }
    }
}

// MARK: - Header

extension DiscoveryScreen {
    
    var headerView: some View {
        
        HStack {
            
            Button {
                
            } label: {
                
                Image(systemName: "line.3.horizontal")
                    .font(.title2)
                    .foregroundStyle(.white)
                    .frame(
                        width: 46,
                        height: 46
                    )
                    .background(
                        Circle()
                            .fill(
                                Color.white.opacity(0.15)
                            )
                    )
            }
            
            Spacer()
            
            VStack(spacing: 2) {
                
                Text("Discover")
                    .font(
                        .system(
                            size: 22,
                            weight: .bold
                        )
                    )
                    .foregroundStyle(.white)
                
                Text("Find your match")
                    .font(.caption)
                    .foregroundStyle(
                        .white.opacity(0.7)
                    )
            }
            
            Spacer()
            
            Button {
                
                showNotification.toggle()
                
            } label: {
                
                ZStack {
                    
                    Image(systemName: "bell.fill")
                        .font(.title3)
                        .foregroundStyle(.white)
                    
                    Circle()
                        .fill(.red)
                        .frame(
                            width: 10,
                            height: 10
                        )
                        .offset(
                            x: 10,
                            y: -10
                        )
                }
                .frame(
                    width: 46,
                    height: 46
                )
                .background(
                    Circle()
                        .fill(
                            Color.white.opacity(0.15)
                        )
                )
            }
        }
        .padding(.horizontal, 24)
        .padding(.top, 60)
    }
}

// MARK: - Background

extension DiscoveryScreen {
    
    var backgroundView: some View {
        
        ZStack {
            
            LinearGradient(
                colors: [
                    AppColors.backgroundTop,
                    AppColors.backgroundBottom
                ],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()
            
            Circle()
                .fill(
                    AppColors.primaryPink.opacity(0.25)
                )
                .frame(
                    width: 280,
                    height: 280
                )
                .blur(radius: 80)
                .offset(
                    x: -120,
                    y: -280
                )
            
            Circle()
                .fill(
                    Color.purple.opacity(0.18)
                )
                .frame(
                    width: 250,
                    height: 250
                )
                .blur(radius: 80)
                .offset(
                    x: 140,
                    y: -150
                )
            
            Circle()
                .fill(
                    Color.white.opacity(0.15)
                )
                .frame(
                    width: 200,
                    height: 200
                )
                .blur(radius: 70)
                .offset(
                    x: 120,
                    y: 300
                )
        }
    }
}

#Preview {
    
    NavigationStack {
        
        DiscoveryScreen()
    }
}

