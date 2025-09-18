//
//  ContentView.swift
//  HabitTracker
//
//  Created by Ryan on 18/09/2025.
//

import SwiftUI

struct ContentView: View {
    // instance of the array of activities holding their state
    @State private var store = ActivityStore()
    @State private var showAdding: Bool = false
    
    var body: some View {
        NavigationStack {
            // list view for each habit
            List {
                // for each actitivy in the store
                ForEach(store.activities) { activity in
                    // make each activity its own list item which is navigatable
                    NavigationLink(value: activity) {
                        VStack(alignment: .leading) {
                            // each activities title
                            Text(activity.title)
                                .font(.headline)
                            Text("Completions: \(activity.completions)")
                                .font(.subheadline)
                                .foregroundStyle(.secondary)
                        }
                    }
                }
            }
            // page title
            .navigationTitle("Habits")
            // when each activity is clicked this is how its handles
            .navigationDestination(for: Activity.self) { Activity in
                    // show the detailed view for a habit
                ActivityDetailedView(activity: Activity, store: store)
            }
            // adding a way to add a new activity
            .toolbar {
                Button {
                    showAdding = true
                } label: {
                    Label("Add", systemImage: "plus")
                }
            }
            // sheet view for adding a new activity
            .sheet(isPresented: $showAdding) {
                // add an activity
                addActivityView(store: store)
            }
        }
    }
}

// Adding a habit screen
struct addActivityView: View {
    // when user dismisses the view it removes itself
    @Environment(\.dismiss) var dismiss
    // bind the state of the activityStore current state
    @Bindable var store: ActivityStore
    
    // activity information
    @State private var title: String = ""
    @State private var description: String = ""
    
    var body: some View {
        //
        NavigationStack {
            // form to take details bound to the variables that need them
            Form {
                TextField("Title", text: $title)
                TextField("Description:", text: $description)
            }
            .navigationTitle("New Activity")
            .toolbar {
                // save button - position top right (.confirmationAction)
                ToolbarItem(placement: .confirmationAction) {
                    Button("Save") {
                        // for the new activity add it to the array of activites
                        let activity = Activity(title: title, description: description)
                        store.add(activity)
                        dismiss()
                    }
                    .disabled(title.isEmpty)
                }
                // cancel button - position top left (.cancellationAction)
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel", action: { dismiss() })
                }
            }
        }
    }
}

// detailed view of habit when clicked on
struct ActivityDetailedView: View {
    // instance of the activity
    var activity: Activity
    // the bound data from the store about the activity
    @Bindable var store: ActivityStore
    
    var body: some View {
        VStack(spacing: 20) {
            // show the activity descriptions
            Text(activity.description)
            
            Text("Completed \(activity.completions) times")
                .font(.headline)
            
            // update the state of the habit
            Button {
                var updated = activity
                updated.completions += 1
                store.update(updated)
                } label: {
                    Text("Mark as Completed")
                        .padding()
                        .frame(maxWidth: .infinity)
                        .background(.blue)
                        .foregroundStyle(.white)
                        .clipShape(RoundedRectangle(cornerRadius: 10))
                }
                Spacer()
        }
        .padding()
        .navigationTitle(activity.title)
    }
}

#Preview {
    ContentView()
}
    
