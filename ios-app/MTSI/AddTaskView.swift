//
//  AddTaskView.swift
//  MTSI
//
//  Created by Frank Yang on 7/20/24.
//

import SwiftUI

struct AddTaskView: View {
    @ObservedObject var stuffedAnimal: StuffedAnimal
    @State private var name = ""
    @State private var time = Date()
    @State private var reminders = ""
    @State private var desc = ""
    @State private var stars = ""

    @Environment(\.presentationMode) var presentationMode

    @State private var selectedReminders: Set<String> = []
    
    let reminderOptions = ["5 minutes", "10 minutes", "30 minutes", "1 hour", "3 hours", "1 day"]
    
    init(stuffedAnimal: StuffedAnimal, presetTask: presetTask? = nil) {
            self.stuffedAnimal = stuffedAnimal
            
            if let task = presetTask {
                _name = State(initialValue: task.name)
                _time = State(initialValue: Date())
                _selectedReminders = State(initialValue: []) // Assuming task.reminders is an array of strings
                _desc = State(initialValue: task.desc)
                _stars = State(initialValue: task.num_stars)
            } else {
                _name = State(initialValue: "")
                _time = State(initialValue: Date())
                _selectedReminders = State(initialValue: [])
                _desc = State(initialValue: "")
                _stars = State(initialValue: "")
            }
        }
    
    var body: some View {
        Form {
            TextField("Task Name", text: $name)
            DatePicker("Due Time", selection: $time, displayedComponents: .hourAndMinute)
//            TextField("Reminders (comma-separated)", text: $reminders)
            
            Section(header: Text("Select Reminders")) {
                ForEach(reminderOptions, id: \.self) { reminder in
                    MultipleSelectionRow(title: reminder, isSelected: self.selectedReminders.contains(reminder)) {
                        if self.selectedReminders.contains(reminder) {
                            self.selectedReminders.remove(reminder)
                        } else {
                            self.selectedReminders.insert(reminder)
                        }
                    }
                }
            }
            
            TextField("Description (optional)", text: $desc)
            TextField("Number of Stars", text: $stars)
                .keyboardType(.numberPad)

            Button(action: {
                let remindersArray: [String] = Array(selectedReminders)
                let starsInt = Int(stars)
                stuffedAnimal.addTask(name: name, time: time, reminders: remindersArray, desc: desc.isEmpty ? nil : desc, stars: starsInt)
                self.presentationMode.wrappedValue.dismiss()
            }) {
                Text("Add Task")
            }
        }
        .navigationBarTitle("Add Task", displayMode: .inline)
    }
}

struct MultipleSelectionRow: View {
    var title: String
    var isSelected: Bool
    var action: () -> Void

    var body: some View {
        HStack {
            Text(title)
            Spacer()
            if isSelected {
                Image(systemName: "checkmark")
            }
        }
        .contentShape(Rectangle())
        .onTapGesture(perform: action)
    }
}

struct AddTaskView_Previews: PreviewProvider {
    static var previews: some View {
        AddTaskView(stuffedAnimal: StuffedAnimal())
    }
}
