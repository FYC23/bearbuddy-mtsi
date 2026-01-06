//
//  RemoveTaskView.swift
//  MTSI
//
//  Created by Frank Yang on 7/20/24.
//

import SwiftUI

struct RemoveTaskView: View {
    @ObservedObject var stuffedAnimal: StuffedAnimal
    @State private var idToRemove = ""
    @Environment(\.presentationMode) var presentationMode
    
    var body: some View {
        Form {
            TextField("Task ID", text: $idToRemove)
            Button(action: {
                if !idToRemove.isEmpty, let uuid = UUID(uuidString: idToRemove) {
                    stuffedAnimal.removeTask(id: uuid)
                    self.presentationMode.wrappedValue.dismiss()
                } else {
                    // Show invalid UUID message
                }
            }) {
                Text("Remove Task")
            }
        }
        .navigationBarTitle("Remove Task", displayMode: .inline)
    }
}

struct RemoveTaskView_Previews: PreviewProvider {
    static var previews: some View {
        RemoveTaskView(stuffedAnimal: StuffedAnimal())
    }
}
