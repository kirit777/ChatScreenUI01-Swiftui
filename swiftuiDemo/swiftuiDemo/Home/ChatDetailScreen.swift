//
//  ChatDetailScreen.swift
//  swiftuiDemo
//
//  Created by Kirit on 04/06/26.
//


import SwiftUI

struct ChatDetailScreen: View {
    
    @Environment(\.dismiss) private var dismiss
    
    @State private var messageText = ""
    
    @State private var messages = DemoChatData.messages
    
    let profile = DemoData.profiles[0]
    
    var body: some View {
        
        ZStack {
            
            backgroundView
            
            VStack(spacing: 0) {
                
                headerView
                
                messagesView
                
                inputView
            }
        }
        .navigationBarBackButtonHidden()
        .navigationBarHidden(true)
    }
}

// MARK: - Header

extension ChatDetailScreen {
    
    var headerView: some View {
        
        HStack(spacing: 14) {
            
            Button {
                dismiss()
            } label: {
                
                Image(systemName: "chevron.left")
                    .font(.title3.bold())
                    .foregroundStyle(.white)
            }
            
            AsyncImage(
                url: URL(string: profile.imageURL)
            ) { image in
                
                image
                    .resizable()
                    .scaledToFill()
                
            } placeholder: {
                
                Circle()
                    .fill(.gray.opacity(0.3))
            }
            .frame(width: 50, height: 50)
            .clipShape(Circle())
            
            VStack(
                alignment: .leading,
                spacing: 4
            ) {
                
                Text(profile.name)
                    .font(.headline)
                    .foregroundStyle(.white)
                
                HStack(spacing: 6) {
                    
                    Circle()
                        .fill(.green)
                        .frame(width: 8)
                    
                    Text("Online")
                        .font(.caption)
                        .foregroundStyle(
                            .white.opacity(0.7)
                        )
                }
            }
            
            Spacer()
            
            Button {
                
            } label: {
                
                Image(systemName: "phone.fill")
                    .foregroundStyle(.white)
                    .frame(width: 42, height: 42)
                    .background(
                        Circle()
                            .fill(
                                Color.white.opacity(0.15)
                            )
                    )
            }
        }
        .padding(.horizontal, 20)
        .padding(.top, 00)
        .padding(.bottom, 16)
    }
}

// MARK: - Messages

extension ChatDetailScreen {
    
    var messagesView: some View {
        
        ScrollViewReader { proxy in
            
            ScrollView(
                showsIndicators: false
            ) {
                
                LazyVStack(
                    spacing: 16
                ) {
                    
                    ForEach(messages) { message in
                        
                        ChatBubble(
                            message: message
                        )
                        .id(message.id)
                    }
                }
                .padding(.horizontal, 20)
                .padding(.bottom, 20)
            }
            .onAppear {
                
                if let last = messages.last {
                    
                    proxy.scrollTo(
                        last.id,
                        anchor: .bottom
                    )
                }
            }
        }
    }
}

// MARK: - Input

extension ChatDetailScreen {
    
    var inputView: some View {
        
        HStack(spacing: 12) {
            
            Button {
                
            } label: {
                
                Image(systemName: "plus")
                    .font(.title3.bold())
                    .foregroundStyle(.white)
            }
            
            TextField(
                "Message...",
                text: $messageText
            )
            .foregroundStyle(.white)
            
            Button {
                
                guard !messageText.isEmpty else {
                    return
                }
                
                messages.append(
                    ChatMessage(
                        id: UUID().uuidString,
                        text: messageText,
                        isCurrentUser: true,
                        imageURL: nil
                    )
                )
                
                messageText = ""
                
            } label: {
                
                Image(systemName: "paperplane.fill")
                    .foregroundStyle(.white)
            }
        }
        .padding(.horizontal, 18)
        .frame(height: 60)
        .background(
            RoundedRectangle(
                cornerRadius: 30
            )
            .fill(
                AppColors.primaryPink.opacity(0.3)
            )
        )
        .padding(.horizontal, 20)
        .padding(.bottom, 24)
    }
}

// MARK: - Background

extension ChatDetailScreen {
    
    var backgroundView: some View {
        
        LinearGradient(
            colors: [
                AppColors.backgroundTop,
                AppColors.backgroundBottom
            ],
            startPoint: .topLeading,
            endPoint: .bottomTrailing
        )
        .overlay {
            
            Circle()
                .fill(
                    AppColors.primaryPink.opacity(0.3)
                )
                .frame(
                    width: 280,
                    height: 280
                )
                .blur(radius: 90)
                .offset(
                    x: -100,
                    y: -250
                )
        }
        .ignoresSafeArea()
    }
}

// MARK: - Bubble

struct ChatBubble: View {
    
    let message: ChatMessage
    
    var body: some View {
        
        HStack {
            
            if message.isCurrentUser {
                Spacer()
            }
            
            VStack(
                alignment: message.isCurrentUser
                ? .trailing
                : .leading,
                spacing: 8
            ) {
                
                if let imageURL = message.imageURL {
                    
                    AsyncImage(
                        url: URL(string: imageURL)
                    ) { image in
                        
                        image
                            .resizable()
                            .scaledToFill()
                        
                    } placeholder: {
                        
                        Rectangle()
                            .fill(.gray.opacity(0.2))
                    }
                    .frame(
                        width: 180,
                        height: 220
                    )
                    .clipShape(
                        RoundedRectangle(
                            cornerRadius: 20
                        )
                    )
                }
                
                if !message.text.isEmpty {
                    
                    Text(message.text)
                        .foregroundStyle(.white)
                        .padding()
                        .background(
                            RoundedRectangle(
                                cornerRadius: 20
                            )
                            .fill(
                                message.isCurrentUser
                                ? AppColors.primaryPink
                                : Color.white.opacity(0.15)
                            )
                        )
                }
            }
            
            if !message.isCurrentUser {
                Spacer()
            }
        }
    }
}

// MARK: - Model

struct ChatMessage: Identifiable {
    
    let id: String
    let text: String
    let isCurrentUser: Bool
    let imageURL: String?
}

// MARK: - Demo Data

enum DemoChatData {
    
    static let messages: [ChatMessage] = [
        
        ChatMessage(
            id: UUID().uuidString,
            text: "Hey 👋",
            isCurrentUser: false,
            imageURL: nil
        ),
        
        ChatMessage(
            id: UUID().uuidString,
            text: "How are you today?",
            isCurrentUser: false,
            imageURL: nil
        ),
        
        ChatMessage(
            id: UUID().uuidString,
            text: "",
            isCurrentUser: false,
            imageURL: "https://images.unsplash.com/photo-1494790108377-be9c29b29330?w=1200"
        ),
        
        ChatMessage(
            id: UUID().uuidString,
            text: "You look amazing 😊",
            isCurrentUser: true,
            imageURL: nil
        )
    ]
}

#Preview {
    
    NavigationStack {
        ChatDetailScreen()
    }
}
