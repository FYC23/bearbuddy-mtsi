import SwiftUI

struct ContentView: View {
    @EnvironmentObject var stuffedAnimal: StuffedAnimal

    private let buttonHeight: CGFloat = 75
    private let buttonWidth: CGFloat = 300

    private let taskCardWidth: CGFloat = 325 // Set the task card width
    private let taskCardHeight: CGFloat = 100 // Set the task card height
    
    private let squareButtonSize: CGFloat = 150 // Set the size for the square buttons
    
    @State private var selectedTask: Task? = nil
    
    var body: some View {
        NavigationView {
            ZStack { // Using ZStack to layer background and content
                Color(UIColor(red: 0.95, green: 0.85, blue: 0.75, alpha: 1.0)) // Brown background
                    .edgesIgnoringSafeArea(.all) // Extend the color to the edges of the screen

                VStack {
                    // Header section
                    VStack(alignment: .leading, spacing: 10) {
                        Text("Today")
                            .font(.largeTitle)
                            .fontWeight(.bold)
                            .padding(.leading, 40)
                            .padding(.top, 20)
                            .foregroundColor(Color(UIColor(red: 0.5, green: 0.25, blue: 0.15, alpha: 1.0))) // Change header text color to white for contrast
                        
                        Text("\(Date(), formatter: dateFormatter)")
                            .font(.subheadline)
                            .foregroundColor(Color(UIColor(red: 0.5, green: 0.25, blue: 0.15, alpha: 1.0))) // Change date text color to white
                            .padding(.leading, 45)
                        
                        // Header section with two large square buttons
                        HStack(spacing: 20) {
                            Spacer()
                            NavigationLink(destination: ProfileView()) {
                                VStack {
                                    Image(systemName: "person.crop.circle.fill")
                                        .font(.largeTitle)
                                        .foregroundColor(.white)
                                    Text("Profile")
                                        .font(.headline)
                                        .foregroundColor(.white)
                                }
                                .frame(width: squareButtonSize, height: squareButtonSize)
                                .background(Color(UIColor(red: 0.5, green: 0.25, blue: 0.15, alpha: 1.0))) // Light brown button
                                .cornerRadius(15)
                                .shadow(color: Color.gray.opacity(0.5), radius: 5, x: 0, y: 5)
                            }
                            
                            NavigationLink(destination: StoryListView().environmentObject(stuffedAnimal)) {
                                VStack {
                                    Image(systemName: "book.fill")
                                        .font(.largeTitle)
                                        .foregroundColor(.white)
                                    Text("Stories")
                                        .font(.headline)
                                        .foregroundColor(.white)
                                }
                                .frame(width: squareButtonSize, height: squareButtonSize)
                                .background(Color(UIColor(red: 0.7, green: 0.45, blue: 0.25, alpha: 1.0))) // Another light brown button
                                .cornerRadius(15)
                                .shadow(color: Color.gray.opacity(0.5), radius: 5, x: 0, y: 5)
                            }
                            Spacer()
                        }
                        .padding(.top, 30)
                        
                        Spacer()
                        
                        if (!stuffedAnimal.TASKS.isEmpty) {
                            // Currently assigned tasks section
                            VStack(alignment: .leading, spacing: 0) {
                                ScrollView {
                                    VStack(spacing: 0) {
                                        ForEach(sortedTasks(stuffedAnimal.TASKS), id: \.id) { task in
                                            HStack {
                                                Spacer()
                                                Button(action: {
                                                    selectedTask = task
                                                }) {
                                                    HStack {
                                                        Image(systemName: "checkmark.circle.fill") // Example task icon
                                                            .font(.largeTitle)
                                                            .foregroundColor(Color.brown)
                                                        VStack(alignment: .leading) {
                                                            Text(task.name)
                                                                .font(.headline)
                                                                .lineLimit(1)
                                                                .foregroundColor(Color.white) // Change task name color
                                                            Text("Due: \(task.time, formatter: taskDateFormatter)")
                                                                .font(.subheadline)
                                                                .foregroundColor(Color.white) // Change due date color
                                                        }
                                                        Spacer()
                                                        Text("\(task.stars) star\(task.stars == 1 ? "" : "s")")
                                                            .foregroundColor(Color.white) // Change stars color
                                                    }
                                                    .padding()
                                                    .background(Color(UIColor(white: 0.2, alpha: 1.0))) // Darker card background
                                                    .cornerRadius(15)
                                                    .shadow(color: Color.gray.opacity(0.5), radius: 5, x: 0, y: 5)
                                                    .frame(width: taskCardWidth, height: taskCardHeight)
                                                }
                                                .buttonStyle(PlainButtonStyle())
                                                Spacer()
                                            }
                                        }
                                    }
                                    .padding(.horizontal)
                                }
                            }
                            .padding(.bottom, 50)
                        }
                        
                        HStack {
                            Spacer()
                            NavigationLink(destination: PresetSelectionView().environmentObject(stuffedAnimal)) {
                                HStack {
                                    Image(systemName: "plus.circle.fill")
                                        .font(.title)
                                        .foregroundColor(.white)
                                    Text("Add new task")
                                        .font(.title2)
                                        .fontWeight(.bold)
                                        .foregroundColor(.white)
                                }
                                .frame(width: buttonWidth, height: buttonHeight)
                                .background(Color(UIColor(red: 0.5, green: 0.25, blue: 0.15, alpha: 1.0))) // Add New Task Button Background
                                .cornerRadius(15)
                                .shadow(color: Color.gray.opacity(0.5), radius: 5, x: 0, y: 5)
                            }
                            Spacer()
                        }
                        .padding(.bottom, 20)
                    }
                }
                .navigationBarHidden(true)
            }
        }
        .sheet(item: $selectedTask) { (task: Task) in
            TaskDetailView(task: task)
                .environmentObject(stuffedAnimal)
        }
    }
    
    // Function to get the tasks sorted by due time
    func sortedTasks(_ tasks: [Task]) -> [Task] {
        return tasks.sorted(by: { $0.time < $1.time }).map { $0 }
    }
    
    // Date formatter for task due date
    private var taskDateFormatter: DateFormatter {
        let formatter = DateFormatter()
        formatter.dateFormat = "h:mm a"
        return formatter
    }
    
    // Date formatter for header date
    private var dateFormatter: DateFormatter {
        let formatter = DateFormatter()
        formatter.dateStyle = .full
        formatter.timeStyle = .none
        return formatter
    }
}

struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
            .environmentObject(StuffedAnimal())
    }
}
