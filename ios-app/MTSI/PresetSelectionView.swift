//
//  Preset selection.swift
//  MTSI
//
//  Created by Frank Yang on 7/21/24.
//

import SwiftUI

struct presetTask: Identifiable, Equatable {
    var id = UUID()
    var name: String
    var desc: String
    var icon: String
    var num_stars: String = "1"
}

struct PresetSelectionView: View {
    
    @EnvironmentObject var stuffedAnimal: StuffedAnimal
    
    let presetTasks = [
        presetTask(name: "Brush Teeth", desc: "Brush your teeth for 2 minutes.", icon: "toothbrush"),
        presetTask(name: "Make Bed", desc: "Make your bed.", icon: "bed.double"),
        presetTask(name: "Wash Hands", desc: "Wash your hands.", icon: "hands.sparkles"),
        presetTask(name: "Do Homework", desc: "Do your homework.", icon: "pencil"),
        presetTask(name: "Read", desc: "Read a story for 15 minutes.", icon: "book"),
    ]
    
    let otherTask = presetTask(name: "Other", desc: "Create a custom task.", icon: "ellipsis")
    
    @State private var selectedTask: presetTask? = nil
    @State private var showingAddTask = false

    private let buttonSize: CGFloat = 150
    
    var body: some View {
        NavigationView {
            ZStack {
                Color(UIColor(red: 0.9, green: 0.8, blue: 0.7, alpha: 1.0)) // Light brown background
                    .edgesIgnoringSafeArea(.all) // Extend the color to the edges of the screen
                
                VStack {
                    Text("**Select a Task**")
                        .font(.largeTitle)
                        .foregroundColor(Color(UIColor(red: 0.5, green: 0.25, blue: 0.15, alpha: 1.0)))
                    
                    //                    .padding(.top, 20)
                    LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 20) {
                        ForEach(presetTasks) { task in
                            Button(action: {
                                selectedTask = task
                                showingAddTask = true
                            }) {
                                VStack {
                                    if (task.name=="Brush Teeth") {
                                        Image(selectedTask == task ? task.icon+"2" : task.icon)
                                            .resizable()
                                            .aspectRatio(contentMode: .fit)
                                            .frame(width: 50, height: 50)
                                            .padding()
                                            .foregroundColor(selectedTask == task ? Color.white : Color.black)
                                    } else {
                                        Image(systemName: task.icon)
                                            .resizable()
                                            .aspectRatio(contentMode: .fit)
                                            .frame(width: 50, height: 50)
                                            .padding()
                                            .foregroundColor(selectedTask == task ? Color.white : Color.black)
                                    }
                                    
                                    Text(task.name)
                                        .font(.headline)
                                        .multilineTextAlignment(.center)
                                        .foregroundColor(selectedTask == task ? Color.white : Color.black)
                                }
                                .padding()
                                .frame(width: buttonSize, height: buttonSize)
                                .background(selectedTask == task ? Color(UIColor(red: 0.5, green: 0.25, blue: 0.15, alpha: 1.0)) : Color.white)
                                .cornerRadius(10)
                                .shadow(color: .gray, radius: 2, x: 2, y: 2)
                                .foregroundColor(.black)
                            }
                            .padding(.vertical, 5)
                        }
                        
                        // Other option
                        Button(action: {
                            // Handle the "Other" option selection
                            selectedTask = otherTask
                            showingAddTask = true
                        }) {
                            VStack {
                                Image(systemName: "ellipsis")
                                    .resizable()
                                    .aspectRatio(contentMode: .fit)
                                    .frame(width: 50, height: 50)
                                    .padding()
                                
                                Text("Other")
                                    .font(.headline)
                                    .multilineTextAlignment(.center)
                            }
                            .padding()
                            .frame(width: buttonSize, height: buttonSize)
                            .background(selectedTask == otherTask ? Color(UIColor(red: 0.5, green: 0.25, blue: 0.15, alpha: 1.0)) : Color.white)
                            .cornerRadius(10)
                            .shadow(color: .gray, radius: 2, x: 2, y: 2)
                            .foregroundColor(selectedTask == otherTask ? Color.white : Color.black)
                        }
                        .padding(.vertical, 5)
                    }
                    .padding(20)
                }
            }
            .sheet(isPresented: $showingAddTask) {
                if (selectedTask==otherTask) {
                    AddTaskView(stuffedAnimal: stuffedAnimal)
                } else {
                    AddTaskView(stuffedAnimal: stuffedAnimal, presetTask: selectedTask)
                }
            }
        }
    }
}

#Preview {
    PresetSelectionView()
        .environmentObject(StuffedAnimal())
}
