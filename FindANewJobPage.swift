//
//  FindANewJobPage.swift
//  GoalFlow App
//
//  Created by Tesneem Nasser on 9/23/25.
//

import SwiftUI
struct FindANewJobPage: View {
    
    @Environment(\.presentationMode) private var
presentationMode: Binding<PresentationMode>
    
    
    var body: some View {
        
        ZStack {
            Color
                .accentColor
                .ignoresSafeArea(.all)
            VStack{
            Spacer()
                .navigationBarBackButtonHidden(true)
                .toolbar(content: {
                    ToolbarItem (placement:
                            .navigationBarLeading) {
                                Button(action: {
                                    presentationMode.wrappedValue.dismiss()
                                }, label:{
                                    Image(systemName: "chevron.left")
                                        .foregroundColor(.white)
                                   
                                })
                            }
                })
            
                
                    ContentView()
            }
        }
    }
}


#Preview {
    FindANewJobPage()
}
