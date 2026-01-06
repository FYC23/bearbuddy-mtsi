import SwiftUI

struct HomeView: View {
    @EnvironmentObject var stuffedAnimal: StuffedAnimal

    private let buttonHeight: CGFloat = 50
    private let buttonWidth: CGFloat = 250

    private let taskCardWidth: CGFloat = 100 // Set the task card width
    private let taskCardHeight: CGFloat = 100 // Set the task card height
    
    var body: some View {
        NavigationView {
            VStack {
                VStack(alignment: .leading, spacing: 20) {
                    // Header title
                    Text("Welcome!")
                        .font(.largeTitle)
                        .fontWeight(.bold)
                        .padding(.leading)
                    
                    // Button to add a task
                    NavigationLink(destination: PresetSelectionView().environmentObject(stuffedAnimal)) {
                        HStack {
                            Image(systemName: "plus.circle.fill")
                                .font(.title)
                                .foregroundColor(.white)
                            Text("Add Task")
                                .font(.title2)
                                .fontWeight(.bold)
                                .foregroundColor(.white)
                        }
                        .frame(width: buttonWidth, height: buttonHeight)
                        .background(Color.blue)
                        .cornerRadius(15)
                        .shadow(color: .gray.opacity(0.5), radius: 5, x: 0, y: 5)
                    }
                    
                    // Button to view tasks
                    NavigationLink(destination: TaskListView()) {
                        HStack {
                            Image(systemName: "list.bullet")
                                .font(.title)
                                .foregroundColor(.white)
                            Text("View Tasks")
                                .font(.title2)
                                .fontWeight(.bold)
                                .foregroundColor(.white)
                        }
                        .frame(width: buttonWidth, height: buttonHeight)
                        .background(Color.orange)
                        .cornerRadius(15)
                        .shadow(color: .gray.opacity(0.5), radius: 5, x: 0, y: 5)
                    }
                    
                    // Button to view stories
                    NavigationLink(destination: StoryListView().environmentObject(stuffedAnimal)) {
                        HStack {
                            Image(systemName: "book.fill")
                                .font(.title)
                                .foregroundColor(.white)
                            Text("View Stories")
                                .font(.title2)
                                .fontWeight(.bold)
                                .foregroundColor(.white)
                        }
                        .frame(width: buttonWidth, height: buttonHeight)
                        .background(Color.green)
                        .cornerRadius(15)
                        .shadow(color: .gray.opacity(0.5), radius: 5, x: 0, y: 5)
                    }
                }
                .padding(.top, 50)
                .padding(.horizontal)
                
                Spacer()

                if (!stuffedAnimal.TASKS.isEmpty) {
                    // Currently assigned tasks section
                    VStack(alignment: .leading, spacing: 10) {
                        Text("Current Tasks")
                            .font(.title)
                            .fontWeight(.bold)
                            .padding(.leading)
                        
                        ScrollView(.horizontal, showsIndicators: false) {
                            HStack(spacing: 20) {
                                ForEach(sortedTasks(stuffedAnimal.TASKS), id: \.id) { task in
                                    VStack {
                                        Image(systemName: "checkmark.circle.fill") // Example task icon
                                            .font(.largeTitle)
                                            .foregroundColor(.gray)
                                        Text(task.name)
                                            .font(.headline)
                                            .lineLimit(1)
                                        Text("\(task.stars) stars")
                                            .foregroundColor(.gray)
                                    }
                                    .frame(width: taskCardWidth, height: taskCardHeight)
                                    .padding()
                                    .background(Color.white)
                                    .cornerRadius(15)
                                    .shadow(color: .gray.opacity(0.5), radius: 5, x: 0, y: 5)
                                }
                            }
                            .padding(.leading)
                        }
                    }
                    .padding(.bottom, 50)
                }
            }
//            .navigationBarTitle("Task Manager", displayMode: .inline)
        }
    }
    
    // Function to get the top two tasks sorted by due time
    func sortedTasks(_ tasks: [Task]) -> [Task] {
        return tasks.sorted(by: { $0.time < $1.time }).map { $0 }
    }
}

struct HomeView_Previews: PreviewProvider {
    static var previews: some View {
        HomeView()
            .environmentObject(StuffedAnimal())
    }
}
