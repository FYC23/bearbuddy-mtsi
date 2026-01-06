//
//  ReadStoryView.swift
//  MTSI
//
//  Created by Frank Yang on 7/22/24.
//

import SwiftUI

struct ReadStoryView: View {
    @ObservedObject var story: Story
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                Text(story.name)
                    .font(.largeTitle)
                    .fontWeight(.bold)
                    .padding(.top, 30)
                
                Text(story.content)
                    .font(.body)
                    .foregroundColor(.gray)
                    .padding(.top, 5)
                
                Spacer()
            }
            .padding(.horizontal, 20)
        }
        .navigationTitle("Full Story")
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview("ReadStoryView_Preview") {
    let tmp = Story(name: "Sample Story", desc: "This is a sample story description.", content: "Sample content", purchased: true, cover: "sample")
    return ReadStoryView(story: tmp)
}
