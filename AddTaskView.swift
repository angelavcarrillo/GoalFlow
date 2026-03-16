//
//  AddTaskView.swift
//  GoalFlow App
//
//  Created by Tesneem Nasser on 9/24/25.
//

import SwiftUI

struct AddTaskView: View {
    @State private var textInput: String = ""
    @State private var notesInput: String = ""
    @FocusState private var focus: Bool
    @Environment(\.dismiss) private var dismiss
    
    var body: some View {
        ScrollView {
            VStack {
                HStack {
                    
                    Button(action: {dismiss()}   )
                    {
                            Image(systemName: "x.circle.fill")
                            .foregroundStyle(.iosGray)
                            .font(.system(size: 50))
                    }
                    
                    Spacer()
                    Text("Task Name")
                        .font(.system(size: 17))
                    Spacer()

                    Button(action: {print("Button tapped!")} )
                    {
                            Image(systemName: "arrow.up.circle.fill")
                                .font(.system(size: 50))
                                .foregroundStyle(.blue)
                    }
                }
                
                TextField("Add Title",text: $textInput)
                    .padding()
                    .presentationDetents([.large])
                    .focused($focus)
                    
                
                TextField("Start writing...",text: $notesInput)
                    .padding()
                }
            
                
            }
            .onAppear {focus = true}
            }
}

#Preview {
    AddTaskView()
}
