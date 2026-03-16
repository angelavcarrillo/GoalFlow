//
//  NewChecklist.swift
//  GoalFlow App
//
//  Created by Tesneem Nasser on 9/23/25.
//

import SwiftUI

struct Task: Identifiable {
let id = UUID()
let name: String
var isCompleted: Bool
}

struct NewChecklist: View {
    @State private var tasks: [Task] = [
        Task(name: "Identify Ideal Role/Position", isCompleted: false),
        Task(name: "Skill Evaluation", isCompleted: false),
        Task(name: "Resume Builder", isCompleted: false),
        Task(name: "Shortlist Target Jobs", isCompleted: false),
        Task(name: "Identify Ideal Jobs", isCompleted: false),
        Task(name: "Outreach Messages", isCompleted: false),
        Task(name: "Prepare For Interview(s)", isCompleted: false),
        Task(name: "Follow Up", isCompleted: false),
        
    ]
    @State private var newTaskName = ""
    @State private var showNotesViewSheet: Bool = false
    @State private var showAddTaskViewSheet: Bool = false
    var body: some View {
        
        List {
            
            ForEach(tasks.indices, id: \.self) { index in
                ZStack{
                    Color.accent
                    RoundedRectangle(cornerRadius: 8)
                        .foregroundColor(.accentChecklistBack)
                        .shadow(radius: 1, y:1)
                        .frame(width: 372,height:56,alignment:.center)
                    HStack {
                        Image(systemName: tasks[index].isCompleted ? "checkmark.circle.fill" : "circle")
                            .foregroundStyle(tasks[index].isCompleted ? .green : .secondary)
                            .onTapGesture {
                                tasks[index].isCompleted.toggle()}
                        Text(tasks[index].name)
                            .padding(.leading, 30)
                        Button {showNotesViewSheet.toggle()
                        } label: {
                            Image(systemName: "square.and.pencil")
                                .font(.system(size: 20))
                            .foregroundColor(.black)}
                        .sheet(isPresented: $showNotesViewSheet) {
                            NotesView()}
                    }
                    
                    
                }
                
                
                .listRowSeparator(Visibility.hidden)
                
            }
            Button {
                showAddTaskViewSheet = true
            } label: {
                HStack {
                    Image(systemName: "plus.circle.fill")
                        .foregroundStyle(.blue)
                    Text("Add new task")
                        .foregroundStyle(.blue)
                    Spacer()
                }
            }
        }
        .sheet(isPresented: $showAddTaskViewSheet) {
            AddTaskView()
            
            
            
        }
        //.presentationDetents([.height(200)])}
        .scrollContentBackground(.hidden)
        .background(Color(.accent))
    }
}
    
    #Preview {
        NewChecklist()
    }

