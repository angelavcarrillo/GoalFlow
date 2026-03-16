//
//  ContentView.swift
//  GoalFlow App
//
//  Created by Tesneem Nasser on 9/19/25.
//

import SwiftUI
struct ContentView: View {
    var body: some View {
        
        ZStack {
            Color
                .accentColor
                .ignoresSafeArea(.all)
            VStack{
                HStack {
                    ZStack {
                        RoundedRectangle(cornerRadius: 8)
                            .foregroundStyle(.accentIconBack)
                            .frame(width: 155, height: 130)
                        Image(systemName: "suitcase.fill")
                            .font(.system(size: 90))
                            .foregroundStyle(.accentIcon)
                        
                    }
                    VStack{
                        Text("FIND A NEW JOB")
                            .font(.body)
                            .fontWeight(.bold)
                            .fontDesign(.rounded)
                            .foregroundColor(.white)
                        ProgressBar(width: 100, height: 10, percent: 79, color: .accentProgressBack, color2: .accentProgressFront)
                    }
                }
                
                Text("Track progress, create notes and add new tasks.")
                    .foregroundStyle(.white)
                    .padding(EdgeInsets(top: 30, leading: 30, bottom: 0, trailing: 30))
                    .multilineTextAlignment(.center)
                NewChecklist()
          
            }
        }
        }
}

#Preview {
    ContentView()
}
