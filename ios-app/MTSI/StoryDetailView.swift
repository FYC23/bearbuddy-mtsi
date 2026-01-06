import SwiftUI

struct StoryDetailView: View {
    @EnvironmentObject var stuffedAnimal: StuffedAnimal
    let selectedIndex: Int
    
    var story: Story {
        stuffedAnimal.STORIES[selectedIndex]
    }
    
    let buttonWidth: CGFloat = 250
    let buttonHeight: CGFloat = 75
    
    @State private var showingAlert = false

    var body: some View {
        NavigationView {
            VStack(spacing: 0) {
                // Background image
                Image(story.cover)
                    .resizable()
                    .scaledToFit()
                    .frame(width: UIScreen.main.bounds.width)
                    .ignoresSafeArea()
                
                // Product details
                VStack(alignment: .leading, spacing: 16) {
                    Text(story.name)
                        .font(.largeTitle)
                        .fontWeight(.bold)
                        .foregroundColor(.black)
                        .padding(.top, 30)
                    
                    HStack {
                        HStack(spacing: 4) {
                            ForEach(0..<5) { _ in
                                Image(systemName: "star.fill")
                                    .foregroundColor(.yellow)
                            }
                        }
                        
                        Spacer()
                        
                        HStack {
                            Image(systemName: "star.circle.fill")
                                .foregroundColor(Color(UIColor(red: 0.5, green: 0.25, blue: 0.15, alpha: 1.0)))
                                .font(.title)
                            Text("× \(story.starRequirement)") // Display star requirement
                                .font(.title)
                                .fontWeight(.bold)
                                .foregroundColor(Color(UIColor(red: 0.5, green: 0.25, blue: 0.15, alpha: 1.0)))
                        }
                    }
                    
                    Text(story.desc)
                        .font(.headline)
                        .foregroundColor(.gray)
                        .padding(.top, 5)
                    
                    ZStack {
                        Text(story.content)
                            .font(.custom("Courier", size: 18))
                            .foregroundColor(.gray)
                            .padding(.top, 5)
                            .blur(radius: story.purchased ? 0 : 5)
                        
                        if !story.purchased {
                            VStack {
                                Image(systemName: "lock.fill")
                                    .font(.system(size: 60))
                                    .foregroundColor(.gray)
                            }
                        }
                    }
                    .padding(.top, 10)
                    
                    Spacer()
                    
                    if story.purchased {
                        NavigationLink(destination: ReadStoryView(story: story)) {
                            Text("Read Full Story")
                                .font(.title2)
                                .fontWeight(.bold)
                                .padding()
                                .frame(maxWidth: .infinity)
                                .background(Color.green)
                                .foregroundColor(.white)
                                .cornerRadius(10)
                                .shadow(color: .gray, radius: 2, x: 2, y: 2)
                        }
                    } else {
                        Button(action: {
                            showingAlert = true
                        }) {
                            Text("Purchase")
                                .font(.title2)
                                .fontWeight(.bold)
                                .padding()
                                .frame(maxWidth: .infinity)
//                                .background(Color.blue)
                                .background(Color(UIColor(red: 0.5, green: 0.25, blue: 0.15, alpha: 1.0)))
                                .foregroundColor(.white)
                                .cornerRadius(10)
                                .shadow(color: .gray, radius: 2, x: 2, y: 2)
                        }
                        .alert(isPresented: $showingAlert) {
                            if stuffedAnimal.STARS < story.starRequirement {
                                return Alert(
                                    title: Text("Insufficient Stars"),
                                    message: Text("You do not have enough stars to purchase this story. You have \(stuffedAnimal.STARS) stars. This story costs \(story.starRequirement) stars."),
                                    dismissButton: .default(Text("OK"))
                                )
                            } else {
                                return Alert(
                                    title: Text("Confirm Purchase"),
                                    message: Text("You have \(stuffedAnimal.STARS) stars. This story costs \(story.starRequirement) stars. Are you sure you want to purchase?"),
                                    primaryButton: .default(Text("Confirm")) {
                                        if stuffedAnimal.STARS >= story.starRequirement {
                                            stuffedAnimal.minusStars(num: story.starRequirement)
                                            story.purchaseStory()
                                        }
                                    },
                                    secondaryButton: .cancel()
                                )
                            }
                        }
                    }
                }
                .padding(.horizontal, 20)
                .background(Color.white)
                .cornerRadius(30)
                .shadow(color: .black.opacity(0.5), radius: 10, x: 0, y: -10)
                .padding(.top, -120) // Adjust to overlap the image
            }
        }
    }
}

struct StoryDetailView_Previews: PreviewProvider {
    static var previews: some View {
        let stuffedAnimal = StuffedAnimal() // Assuming StuffedAnimal has an initial value for stars
        return StoryDetailView(selectedIndex: 0)
            .environmentObject(stuffedAnimal)
    }
}
