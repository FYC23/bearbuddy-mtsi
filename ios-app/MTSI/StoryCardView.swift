//
//  StoryCardView.swift
//  MTSI
//
//  Created by Frank Yang on 7/22/24.
//

import SwiftUI

struct StoryCardView: View {
    @ObservedObject var story: Story
    
    var body: some View {
        VStack(alignment: .leading) {
            Image(story.cover)
                .resizable()
                .aspectRatio(contentMode: .fill)
                .frame(height: 150)
                .clipped()
                .cornerRadius(10)
            
            Text(story.name)
                .font(.headline)
                .foregroundColor(.black)
                .padding(.top, 5)
            
            Text(story.description)
                .font(.subheadline)
                .foregroundColor(.gray)
                .lineLimit(2)
            
            HStack {
//                Text("$\(String(story.starRequirement))")
//                    .font(.headline)
//                    .foregroundColor(.red)
                HStack(spacing: 4) {
                    Image(systemName: "star.circle.fill")
                        .foregroundColor(Color(UIColor(red: 0.6, green: 0.3, blue: 0.2, alpha: 1.0)))
                        .font(.headline)
                    Text("× \(story.starRequirement)") // Display star requirement
                        .font(.headline)
                        .fontWeight(.bold)
                        .foregroundColor(Color(UIColor(red: 0.6, green: 0.3, blue: 0.2, alpha: 1.0)))
                }
                
                Spacer()
                
                if (story.purchased) {
                    Image(systemName: "checkmark")
                        .foregroundColor(.white)
                        .padding(8)
                        .background(Color.green)
                        .clipShape(Circle())
                } else {
                    Image(systemName: "cart.fill")
                        .foregroundColor(.white)
                        .padding(8)
//                        .background(Color.blue)
                        .background(Color(UIColor(red: 0.6, green: 0.3, blue: 0.2, alpha: 1.0)))
                        .clipShape(Circle())
                }
                
            }
            .padding(.top, 5)
        }
        .padding()
        .background(Color.white)
        .cornerRadius(15)
        .shadow(color: .gray.opacity(0.5), radius: 10, x: 0, y: 5)
    }
}
