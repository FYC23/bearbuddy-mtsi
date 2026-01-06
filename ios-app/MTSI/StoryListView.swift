//
//  StoryListView.swift
//  MTSI
//
//  Created by Frank Yang on 7/21/24.
//

import SwiftUI

struct StoryListView: View {
    
    @EnvironmentObject var stuffedAnimal: StuffedAnimal

    private let buttonSize: CGFloat = 150
    
    @State private var showDetailedStory: Bool = false
    @State private var selectedIndex: Int = 0
    
    var body: some View {
        NavigationView {
            ZStack { // Use ZStack to layer the background
                Color(UIColor(red: 0.95, green: 0.85, blue: 0.75, alpha: 1.0)) // Light brown background
                    .edgesIgnoringSafeArea(.all) // Extend the color to the edges of the screen
                
                ScrollView {
                    VStack(alignment: .leading) {
                        Text("Explore")
                            .font(.largeTitle)
                            .fontWeight(.bold)
                            .padding(.leading)
                            .foregroundColor(Color(UIColor(red: 0.5, green: 0.25, blue: 0.15, alpha: 1.0))) // Change text color for contrast
                        
                        ForEach(0..<stuffedAnimal.STORIES.count, id: \.self) { index in
                            let story = stuffedAnimal.STORIES[index]
                            Button(action: {
                                selectedIndex = index
                                DispatchQueue.main.async {
                                    showDetailedStory = true
                                }
                            }) {
                                StoryCardView(story: story)
                                    .padding(.horizontal)
                                    .padding(.top, 10)
                            }
                            .buttonStyle(PlainButtonStyle())
                        }
                    }
                    .padding(.top)
                    .padding(.horizontal, 5)
                }
            }
        }
        .sheet(isPresented: $showDetailedStory) {
            StoryDetailView(selectedIndex: selectedIndex)
                .environmentObject(stuffedAnimal)
        }
    }
}

struct StoryListView_Previews: PreviewProvider {
    static var previews: some View {
        let stuffedAnimal = StuffedAnimal()
//         stuffedAnimal.printStoriesDesc() // If needed for debug
        return StoryListView()
            .environmentObject(stuffedAnimal)
    }
}
