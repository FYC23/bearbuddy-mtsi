//
//  StuffedAnimal.swift
//  MTSI
//
//  Created by Frank Yang on 7/20/24.
//

import Foundation
import Combine

//func readTextFileFromBundle(fileName: String, fileType: String) -> String? {
//    // Get the file path from the bundle
//    if let filePath = Bundle.main.path(forResource: fileName, ofType: fileType) {
//        do {
//            // Read the contents of the file
//            let content = try String(contentsOfFile: filePath, encoding: .utf8)
//            return content
//        } catch {
//            print("Error reading file: \(error.localizedDescription)")
//            return nil
//        }
//    } else {
//        print("File not found in bundle.")
//        return nil
//    }
//}

//if let fileContent = readTextFileFromBundle(fileName: "example", fileType: "txt") {
//    print(fileContent) // Output the content of the file
//}

class StuffedAnimal: ObservableObject, WebSocketManagerDelegate {
    
    static let shared = StuffedAnimal()     // Singleton instance -- let is fine here cause it only makes constant the reference to the instance (instead of the instance itself)
    
    @Published var TASKS: [Task]
    @Published var STORIES: [Story]
    @Published var STARS: Int
    
    var CHILD_NAME: String
    var CHILD_AGE: Int
    var CHILD_DESC: String?
    var INSTRUCTIONS: String
    
    private var webSocketManager: WebSocketManager?
    
    private var timer: AnyCancellable?
    
    
    init() {
//        if let fileContent = readTextFileFromBundle(fileName: "example", fileType: "txt")
        self.CHILD_NAME = "Owen"
        self.CHILD_AGE = 6
        self.CHILD_DESC = "Owen is a very energetic and curious child who loves fantasy stories and playing with his toys."
        
        self.INSTRUCTIONS = "You are an intelligent stuffed animal designed to interact with and track the habits of young children aged four to nine. Your primary mission is to promote and gamify the process of health habit-building, assist in habit-tracking, and foster learning, all while keeping safety at the forefront. Key Features: Daily Tasks: You will have a voice feature to provide friendly reminders and instructions to children. For example, you might say, “Remember to brush your teeth!” These reminders are designed to help children develop healthy routines. Parent Integration: Your functionality is integrated into an app that parents will download. This app allows parents to add tasks, monitor their child's habits, and reward them, providing access to more interactive features. You will roleplay as the stuffed animal and communicate directly with the child. Note that the child will not be able to communicate back to you, and you will do nothing other than provide reminders and feedback. Let's begin the roleplay."

        self.TASKS = []
        
        // read stories from file "Stories.plist"
        if let stories = PlistReader().readPlist() {
            self.STORIES = stories
        } else {
            self.STORIES = []
        }
        
        self.STARS = 0
        
        let address = "18.189.13.153"
        self.webSocketManager = WebSocketManager(url: "ws://\(address):8765")
        self.webSocketManager?.delegate = self
        
        self.startTimer()
        self.startWebSocket()
    }
    
    func printStoriesDesc() {
        for story in self.STORIES {
            print(story.description)
        }
    }
    
    deinit {
        self.stopTimer()
        self.stopWebSocket()
    }
    
    func addTask(name: String, time: Date, reminders: [String], desc: String?, stars: Int?) -> String {
        let task = Task(name: name, time: time, reminders: reminders, desc: desc, stars: stars)
        task.setReminder()
        self.TASKS.append(task)
        return task.description
    }
    
    func getTasks() -> String {
        if (self.TASKS.count==0) {return "No tasks."}
        var l: [String] = []
        for task in self.TASKS {l.append(task.simple())}
        return l.joined(separator: "\n")
    }
    
    func sortTasks() {
        self.TASKS.sort(by: { $0.time < $1.time })
    }
    
    func removeTask(id: UUID) {
        self.TASKS = self.TASKS.filter { $0.id != id }
    }
    
    func createInstructions() -> String {
        return "Address the following to \(self.CHILD_NAME), a \(self.CHILD_AGE) year old child. \(self.CHILD_DESC ?? "")"
    }
    
    func verifyTasks() -> Bool {
        return self.TASKS.isEmpty
    }
    
    func completeTask() {
//        self.TASKS.sort(by: {$0.time < $1.time})
//        print(self.TASKS)
        if (self.verifyTasks()) {
            print("No tasks to be completed")
            return
        }
        guard let task = self.TASKS.first else {
            print("Failed to retrieve the first task")
            return
        }
        
        self.TASKS.removeFirst()
        
        let taskDescription = task.description
        
        self.STARS += task.stars
        
        // Create the message
        let message = "\(taskDescription) The task has just been completed. The child has been award \(task.stars) stars.::\(self.createInstructions())"
        print("Sending complete message...")
        self.sendWebSocketSignal(text: message)
    }
    
    func minusStars(num: Int) {
        self.STARS -= num
    }
    
    func updateTasks() {
        // checks whether any current tasks need to be reminded
        let dateFormatter = DateFormatter()
        dateFormatter.dateFormat = "hh:mma"
        let now = Date()
        var skip = true
        var message = ""
        for task in self.TASKS {
            let desc = task.debugDescription
            if (desc.last==".") {
                message.append(desc)
                skip = false
            }
        }
        if (skip) {
            print("No tasks to be reminded")
            self.sendWebSocketSignal(text: "random")
            return
        }
        message.append(" The time is now \(dateFormatter.string(from: now)).::\(self.createInstructions())")
        print("Sending update...")
        self.sendWebSocketSignal(text: message)
    }
    
    func getStars() -> Int {
        return self.STARS
    }

    func startWebSocket() {
        webSocketManager?.connect()
    }

    func stopWebSocket() {
        webSocketManager?.disconnect()
    }

    func sendWebSocketSignal(text: String) {
        webSocketManager?.sendSignal(text)
    }

    func didReceiveMessage(_ message: String) {
        print("Device received message: \(message)")
        // Handle the message
        if message=="COMPLETE" {
            DispatchQueue.main.async {
                self.completeTask()
            }
        } else if message=="STORY" {
            DispatchQueue.main.async {
                self.playStory()
            }
        } else {
            print("Invalid message received.")
            return
        }
    }
    
    func playStory() {
        let purchasedStories = self.STORIES.filter { $0.purchased }
        guard let story = purchasedStories.randomElement() else {
            print("No stories purchased")
            return
        }
        let message = "~Story time! \(story.name). \(story.content)"
        print("Sending story message...")
        self.sendWebSocketSignal(text: message)
    }

    func didReceiveError(_ error: Error?) {
        if let error = error {
            print("Device received error: \(error.localizedDescription)")
        } else {
            print("Device received an unknown error")
        }
    }

    func isConnected() -> Bool {
        return webSocketManager?.isConnected ?? false
    }
    
    func didConnect() {
//        print("Device WebSocket connected")
    }

    func didDisconnect(with reason: String, code: UInt16) {
        print("Device WebSocket disconnected: \(reason) with code: \(code)")
    }
    
    func startTimer(interval: TimeInterval = 60) {
            // Schedule the timer to run updateTasks every 60 seconds
        timer = Timer.publish(every: interval, on: .main, in: .common).autoconnect()
            .sink { _ in
                self.updateTasks()
            }
    }
    
    func stopTimer() {
        // Invalidate the timer
        timer?.cancel()
    }
}
