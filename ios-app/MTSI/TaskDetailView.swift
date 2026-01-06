import SwiftUI

struct TaskDetailView: View {
    let task: Task
    
    @EnvironmentObject var stuffedAnimal: StuffedAnimal
    
    var body: some View {
        VStack(spacing: 20) {
            VStack(spacing: 10) {
                Text(task.name)
                    .font(.largeTitle)
                    .fontWeight(.bold)
                    .padding(.top, 20)
                
                Text(task.time, formatter: taskDateFormatter)
                    .font(.title2)
                    .foregroundColor(.gray)
                    .padding(.bottom, 20)
                
                Text(task.desc)
                    .font(.body)
                    .padding(.horizontal)
                    .padding(.bottom, 20)
                
                // Reminders
                if (task.reminders.count>0) {
                    ForEach(task.reminders_Str, id: \.self) { reminder in
                        HStack {
                            Image(systemName: "bell.fill")
                                .foregroundColor(.blue)
                                .font(.headline)
                            Text(reminder)
                                .font(.headline)
                                .foregroundColor(.blue)
                        }
                    }
                }
                
                // Star rating -- worth how many stars
                HStack(spacing: 5) {
                    Text("Reward:")
                        .font(.title3)
                        .fontWeight(.bold)
                        .foregroundColor(.gray)
                    HStack(spacing: 4) {
                        Image(systemName: "star.circle.fill")
                            .foregroundColor(.red)
                            .font(.headline)
                        Text("× \(task.stars)") // Display star requirement
                            .font(.headline)
                            .fontWeight(.bold)
                            .foregroundColor(.red)
                    }
                }
                .padding(.top, 20)
            }
            .padding()
            .background(Color(.systemGray6))
            .cornerRadius(15)
            .shadow(color: .gray.opacity(0.5), radius: 5, x: 0, y: 5)
            
            Spacer()
            
            Button(action: {
                stuffedAnimal.removeTask(id: task.id)
                // Navigate back to the list
                if let windowScene = UIApplication.shared.connectedScenes.first as? UIWindowScene,
                   let window = windowScene.windows.first {
                    window.rootViewController?.dismiss(animated: true, completion: nil)
                }
            }) {
                Text("Remove Task")
                    .font(.title2)
                    .fontWeight(.bold)
                    .foregroundColor(.white)
                    .padding()
                    .frame(maxWidth: .infinity)
                    .background(Color.red)
                    .cornerRadius(15)
                    .shadow(color: .gray.opacity(0.5), radius: 5, x: 0, y: 5)
            }
            .padding(.horizontal)
        }
        .padding()
        .background(Color(.systemBackground).edgesIgnoringSafeArea(.all))
    }
    
    // Date formatter to include hours and minutes
    private var taskDateFormatter: DateFormatter {
        let formatter = DateFormatter()
        formatter.dateStyle = .full
        formatter.timeStyle = .short
        return formatter
    }
}

struct TaskDetailView_Previews: PreviewProvider {
    static var previews: some View {
        // Create a sample task for preview
        let sampleTask = Task(name: "Sample Task", time: Date(), reminders: ["10 minutes"], desc: "Sample Description", stars: 1)
        sampleTask.setReminder()
        return TaskDetailView(task: sampleTask)
            .environmentObject(StuffedAnimal())
    }
}
