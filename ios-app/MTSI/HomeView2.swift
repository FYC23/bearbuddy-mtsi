//
//  ContentView.swift
//  MTSI
//
//  Created by Frank Yang on 7/20/24.
//

import SwiftUI


struct HomeView2: View {
    @EnvironmentObject var stuffedAnimal: StuffedAnimal

    @State private var showingTasks = false
    @State private var completeAlert = false
    @State private var showStars = false
    
    private let buttonHeight: CGFloat = 50
    private let buttonWidth: CGFloat = 250
    
    var body: some View {
        NavigationView {
            VStack(spacing: 20) {
                NavigationLink(destination: PresetSelectionView().environmentObject(stuffedAnimal)) {
                    Text("Add Task")
                        .frame(width: buttonWidth, height: buttonHeight)
                        .padding()
                        .background(Color.blue)
                        .foregroundColor(.white)
                        .cornerRadius(8)
                }
                NavigationLink(destination: TaskListView()) {
                    Text("Assigned Tasks")
                        .frame(width: buttonWidth, height: buttonHeight)
                        .padding()
                        .background(Color.orange)
                        .foregroundColor(.white)
                        .cornerRadius(8)
                }
                Button(action: {
                    compTask()
                }) {
                    Text("Complete Task")
                        .frame(width: buttonWidth, height: buttonHeight)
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
                        .frame(width: buttonWidth, height: buttonHeight)
                        .padding()
                        .background(Color.purple)
                        .foregroundColor(.white)
                        .cornerRadius(8)
                }
                Button(action: {
                    showStars = true
                }) {
                    Text("Show # Stars")
                        .frame(width: buttonWidth, height: buttonHeight)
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

struct HomeView2_Previews: PreviewProvider {
    static var previews: some View {
        HomeView2()
            .environmentObject(StuffedAnimal())
    }
}
