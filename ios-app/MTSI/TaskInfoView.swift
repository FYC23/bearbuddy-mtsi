//
//  TaskInfoView.swift
//  MTSI
//
//  Created by Frank Yang on 7/22/24.
//

import SwiftUI

struct TaskInfoView: View {
    let task: Task
    
    @EnvironmentObject var stuffedAnimal: StuffedAnimal
    
    var body: some View {
        Text(/*@START_MENU_TOKEN@*/"Hello, World!"/*@END_MENU_TOKEN@*/)
    }
}

#Preview {
    TaskInfoView(task: Task(name: "Sample Task", time: Date(), reminders: [], desc: "Sample Description", stars: 1))
        .environmentObject(StuffedAnimal())
}
