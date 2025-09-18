//
//  AllActivities.swift
//  HabitTracker
//
//  Created by Ryan on 18/09/2025.
//

import SwiftUI
import Observation

@Observable
class ActivityStore {
    // computable variable
    // array of activity objects
    var activities: [Activity] = [] {
        // setting something when data changes
        didSet {
            // saving chnages
            save()
        }
    }
    
    // key to save activities - JSON
    private let saveKey = "savedActivities"
    
    // on initialization load the users activities
    init() {
        load()
    }
    
    // add to the array of activites
    func add(_ activity: Activity) {
        activities.append(activity)
    }
    
    // update an activities properties
    func update(_ activity: Activity) {
        if let index = activities.firstIndex(of: activity) {
            activities[index] = activity
        }
    }
    
    // persistence - save the activities of the user
    private func save() {
        // encode from swift object to json
        if let encode = try? JSONEncoder().encode(activities) {
            UserDefaults.standard.set(encode, forKey: saveKey)
        }
    }
    
    // persistence - load the activities of each user
    private func load() {
        // access the data using the key
        if let savedData = UserDefaults.standard.data(forKey: saveKey) {
            // decode the info from json to swift object
            if let decode = try? JSONDecoder().decode([Activity].self, from: savedData) {
                activities = decode
            }
        }
    }
}
