//
//  HomeView.swift
//  MTSI
//
//  Created by Frank Yang on 7/21/24.
//

import SwiftUI

struct HomeView: View {
    @EnvironmentObject var stuffedAnimal: StuffedAnimal

    @State private var showingTasks = false
    @State private var completeAlert = false
    @State private var showStars = false
    
    var body: some View {
        VStack(spacing: 20) {
            NavigationView {
                VStack(spacing: 20) {
                    NavigationLink(destination: AddTaskView(stuffedAnimal: stuffedAnimal)) {
                        Text("Add Task")
                            .padding()
                            .background(Color.blue)
                            .foregroundColor(.white)
                            .cornerRadius(8)
                    }
                    NavigationLink(destination: TaskListView()) {
                        Text("Assigned Tasks")
                            .padding()
                            .background(Color.orange)
                            .foregroundColor(.white)
                            .cornerRadius(8)
                    }
                    Button(action: {
                        compTask()
                    }) {
                        Text("Complete Task")
                            .padding()
                            .background(Color.green)
                            .foregroundColor(.white)
                            .cornerRadius(8)
                    }
                    .alert(isPresented: $completeAlert, content: {
                        Alert(title: Text("No tasks to be completed"), message: Text("Add a task to use this function."), dismissButton: .default(Text("OK")))
                    })
                    Button(action: {
                        updTasks()
                    }) {
                        Text("Update Tasks")
                            .padding()
                            .background(Color.purple)
                            .foregroundColor(.white)
                            .cornerRadius(8)
                    };
                    Button(action: {
                        showStars = true
                    }) {
                        Text("Show # Stars")
                            .padding()
                            .background(Color.yellow)
                            .foregroundColor(.white)
                            .cornerRadius(8)
                    }
                    .alert(isPresented: $showStars, content: {
                        Alert(title: Text("\(stuffedAnimal.getStars()) Stars"), message: Text("Complete tasks to earn more."), dismissButton: .default(Text("Got it!")))
                    })
                }
                .padding()
                .navigationBarTitle("Task Manager", displayMode: .inline)
            }
        }
    }
    
    func compTask() {
        if (stuffedAnimal.verifyTasks()) {
            completeAlert = true
            return
        }
        if !stuffedAnimal.isConnected() {
            stuffedAnimal.startWebSocket()
        }
        DispatchQueue.main.asyncAfter(deadline: .now()+2) {
            stuffedAnimal.completeTask()
        }
    }
    
    func updTasks() {
        if !stuffedAnimal.isConnected() {
            stuffedAnimal.startWebSocket()
        }
        DispatchQueue.main.asyncAfter(deadline: .now()+2) {
            stuffedAnimal.updateTasks()
        }
    }
}


#Preview {
    HomeView()
        .environmentObject(StuffedAnimal())
}
