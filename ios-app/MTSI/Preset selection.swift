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
}

struct Preset_selection: View {
    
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

    private let buttonSize: CGFloat = 150
    
    var body: some View {
        VStack {
            Text("Select a Task")
                .font(.largeTitle)
                .padding(.top, 20)
            
            LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 20) {
                ForEach(presetTasks) { task in
                    Button(action: {
                        selectedTask = task
                    }) {
                        VStack {
                            if (task.name=="Brush Teeth") {
                                Image(task.icon)
                                    .resizable()
                                    .aspectRatio(contentMode: .fit)
                                    .frame(width: 50, height: 50)
                                    .padding()
                            } else {
                                Image(systemName: task.icon)
                                    .resizable()
                                    .aspectRatio(contentMode: .fit)
                                    .frame(width: 50, height: 50)
                                    .padding()
                            }
                            
                            Text(task.name)
                                .font(.headline)
                                .multilineTextAlignment(.center)
                        }
                        .padding()
                        .frame(width: buttonSize, height: buttonSize)
                        .background(selectedTask == task ? Color.blue : Color.white)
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
                    .background(selectedTask == otherTask ? Color.blue : Color.white)
                    .cornerRadius(10)
                    .shadow(color: .gray, radius: 2, x: 2, y: 2)
                    .foregroundColor(.black)
                }
                .padding(.vertical, 5)
            }
            .padding()
            
            if selectedTask != nil {
                
            }
            
            Spacer()
        }
        .padding()
    }
}

#Preview {
    Preset_selection()
}
