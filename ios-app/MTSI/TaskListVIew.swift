//
//  TaskListView.swift
//  MTSI
//
//  Created by Frank Yang on 7/20/24.
//

import SwiftUI

struct BeveledButtonStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .padding()
            .background(
                RoundedRectangle(cornerRadius: 10)
                    .fill(Color.white)
                    .shadow(color: .gray, radius: 2, x: 2, y: 2)
            )
            .scaleEffect(configuration.isPressed ? 0.95 : 1.0)
            .foregroundColor(.black)
            .overlay(
                RoundedRectangle(cornerRadius: 10)
                    .stroke(Color.gray, lineWidth: 2)
            )
    }
}

struct TaskListView: View {
    
    @EnvironmentObject var stuffedAnimal: StuffedAnimal
    @State private var showingAddTask = false
    
    var body: some View {
        NavigationView {
            List {
                ForEach(stuffedAnimal.TASKS) { task in
                    NavigationLink(destination: TaskDetailView(task: task)) {
                        HStack {
                            Text(task.name)
                            Spacer()
                            Text(task.time, style: .date)
                        }
                        .padding()
                    }
                    .buttonStyle(BeveledButtonStyle())
                }
                .onDelete(perform: deleteTask)
            }
//            .navigationTitle("Tasks")
            .toolbar {
                ToolbarItem(placement: .principal) {
                    HStack {
                        Spacer()
                        EditButton()
                        Button(action: {
                            showingAddTask = true
                        }) {
                            Label("Add Task", systemImage: "plus")
                        }
                    }
                }
            }
            .sheet(isPresented: $showingAddTask) {
                PresetSelectionView()
                    .environmentObject(stuffedAnimal)
            }
        }
    }
    
    func deleteTask(at offsets: IndexSet) {
        stuffedAnimal.TASKS.remove(atOffsets: offsets)
    }
}

#Preview {
    TaskListView()
        .environmentObject(StuffedAnimal())
}
