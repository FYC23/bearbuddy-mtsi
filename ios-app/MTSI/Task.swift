//
//  Task.swift
//  BearBuddy
//
//  Created by Frank Yang on 7/21/24.
//

import Foundation

class Task: Identifiable, ObservableObject, CustomStringConvertible, CustomDebugStringConvertible {
    var id: UUID
    var name: String
    var time: Date
    var reminders: [TimeInterval]
    var reminders_Str: [String]
    var desc: String
    var stars: Int
    
    init(id: UUID = UUID(), name: String, time: Date, reminders: [String], desc: String?, stars: Int?) {
        self.id = id
        self.name = name
        self.time = time
        self.reminders = []
        self.reminders_Str = reminders
        if let desc = desc {self.desc = desc} else {self.desc = ""}
        if let stars = stars {self.stars = stars} else {self.stars = 0}
    }
    
    func timeDelta(timeStr: String) -> TimeInterval {
        let components = timeStr.split(separator: " ")
        guard components.count == 2 else {fatalError("Invalid timeStr format")}
        guard let value = Double(components[0]) else {fatalError("Invalid number in timeStr")}
        let unit = components[1];
        
        var interval: TimeInterval;
        switch unit {
//            case "seconds": interval = value
            case "minutes": interval = value * 60
            case "hours": interval = value * 3600
            case "hour": interval = value * 3600
            case "days": interval = value * 86400
            case "day": interval = value * 86400
            default: fatalError("Invalid time unit in timeStr")
        }
        return interval
    }
    
    func timeToString(ddl: Date, diff: TimeInterval) -> String {
        let dateFormatter = DateFormatter()
        dateFormatter.dateFormat = "hh:mma" // Format for 12-hour time with AM/PM
        let adjustedDate = time.addingTimeInterval(-diff)
        return dateFormatter.string(from: adjustedDate)
    }
    
    func setReminder() {
        for reminder in self.reminders_Str {
            self.reminders.append(self.timeDelta(timeStr: reminder))
        }
    }
    
    var description: String {
        let dateFormatter = DateFormatter()
        dateFormatter.dateFormat = "hh:mma" // Format for 12-hour time with AM/PM
        var s: String = "[TASK \(self.id)] I set for my child was to \(self.name) by \(dateFormatter.string(from: self.time))."
        if !self.reminders.isEmpty {
            let rem = self.reminders.map { self.timeToString(ddl: self.time, diff: $0) }.joined(separator: ",")
            s += " Reminders set for \(rem)."
        }
        if !self.desc.isEmpty {s+=" Here is a description of the task: \(self.desc)"}
        return s
    }
    
    var debugDescription: String {
        let dateFormatter = DateFormatter()
        dateFormatter.dateFormat = "hh:mma" // Format for 12-hour time with AM/PM
        
        let currentTime = Date()
        let currentTimeString = dateFormatter.string(from: currentTime)
        
        print(currentTimeString)
        print(dateFormatter.string(from: self.time))
        print((currentTime.timeIntervalSince(self.time) / 60).rounded())
        if currentTime < self.time {
            let interval = self.time.timeIntervalSince(currentTime)
            if self.reminders.contains(interval) {
                return self.description + " The time is now \(currentTimeString)."
            } else {return self.description + " The time is now \(currentTimeString)"}
        } else {
            let timeDiff = (currentTime.timeIntervalSince(self.time) / 60).rounded()
            if (timeDiff==0 || timeDiff==1 || timeDiff==5) {
                return self.description + " The time is now \(currentTimeString)."
            } else {return self.description + " The time is now \(currentTimeString)"}
        }
    }
    
    func simple() -> String {
        return "[TASK \(self.id)] \(self.name) by \(self.time)"
    }
}

