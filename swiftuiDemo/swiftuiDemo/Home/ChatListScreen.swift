//
//  ChatListScreen.swift
//  swiftuiDemo
//
//  Created by Kirit on 04/06/26.
//


import SwiftUI

struct ChatListScreen: View {
    
    var body: some View {
        
        NavigationStack {
            
            List(DemoData.profiles) { profile in
                
                NavigationLink {
                    
                    ChatDetailScreen()
                    
                } label: {
                    
                    HStack(spacing: 14) {
                        
                        AsyncImage(
                            url: URL(string: profile.imageURL)
                        ) { image in
                            
                            image
                                .resizable()
                                .scaledToFill()
                            
                        } placeholder: {
                            
                            Circle()
                                .fill(.gray.opacity(0.2))
                        }
                        .frame(width: 56, height: 56)
                        .clipShape(Circle())
                        
                        VStack(
                            alignment: .leading,
                            spacing: 4
                        ) {
                            
                            Text(profile.name)
                                .font(.headline)
                            
                            Text("Tap to open chat")
                                .font(.caption)
                                .foregroundStyle(.secondary)
                        }
                    }
                }
            }
            .navigationTitle("Chats")
        }
    }
}

#Preview {
    ChatListScreen()
}
