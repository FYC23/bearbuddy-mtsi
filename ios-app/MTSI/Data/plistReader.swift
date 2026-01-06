//
//  plistReader.swift
//  MTSI
//
//  Created by Frank Yang on 7/21/24.
//

import Foundation

class PlistReader {
    func readPlist() -> [Story]? {
        // Locate the plist file
        guard let url = Bundle.main.url(forResource: "Stories", withExtension: "plist") else {
            print("Plist file not found")
            return nil
        }
        
        // Read plist into data
        do {
            let data = try Data(contentsOf: url)
            
            // Decode plist data into an array of Person objects
            let decoder = PropertyListDecoder()
            let people = try decoder.decode([Story].self, from: data)
            
            return people
        } catch {
            print("Error reading or parsing plist: \(error)")
            return nil
        }
    }

}
