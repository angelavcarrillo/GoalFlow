//
//  Grid.swift
//  GoalFlow App
//
//  Created by Tesneem Nasser on 9/23/25.
//

import SwiftUI
struct Gridview: View {
    let data = Array(1...50)
    
    var columns: [GridItem] = [
        GridItem(.adaptive(minimum: 150)),
        GridItem(.adaptive(minimum: 150))
    ]
    
    var body: some View {
        NavigationStack{
            ZStack{Color
                .accentColor
                .ignoresSafeArea(.all)
                ScrollView {
                    Spacer()
                    Spacer()
                    Spacer()
                    Spacer()
                    LazyVGrid(columns: columns, spacing: 40){
                        NavigationLink(destination:FindANewJobPage()){VStack{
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
                                    .lineLimit(2)
                                    .minimumScaleFactor(0.1)
                                    .frame(width:155)
                                    .font(.body)
                                    .fontWeight(.bold)
                                    .multilineTextAlignment(.center)
                                    .fontDesign(.rounded)
                                    .foregroundColor(.white)
                                ProgressBar(width: 100, height: 10, percent: 79, color: .accentProgressBack, color2: .accentProgressFront)}
                            }
                        }
                        VStack{
                            ZStack {
                                RoundedRectangle(cornerRadius: 8)
                                    .foregroundStyle(.accentIconBack)
                                    .frame(width: 155, height: 130)
                                Image(systemName: "newspaper.fill")
                                    .font(.system(size: 90))
                                    .foregroundStyle(.accentIcon)
                                
                            }
                            VStack{
                                Text("RESUME & PORTFOLIO")
                                    .lineLimit(1)
                                    .minimumScaleFactor(0.1)
                                    .frame(width:155)
                                    .font(.body)
                                    .fontWeight(.bold)
                                    .multilineTextAlignment(.center)
                                    .fontDesign(.rounded)
                                    .foregroundColor(.white)
                                ProgressBar(width: 100, height: 10, percent: 79, color: .accentProgressBack, color2: .accentProgressFront)
                            }
                        }
                        VStack{
                            ZStack {
                                RoundedRectangle(cornerRadius: 8)
                                    .foregroundStyle(.accentIconBack)
                                    .frame(width: 155, height: 130)
                                Image(systemName: "list.clipboard.fill")
                                    .font(.system(size: 90))
                                    .foregroundStyle(.accentIcon)
                                
                            }
                            VStack{
                                Text("INTERVIEW PRACTICE")
                                    .lineLimit(1)
                                    .minimumScaleFactor(0.1)
                                    .frame(width:155)
                                    .font(.body)
                                    .fontWeight(.bold)
                                    .multilineTextAlignment(.center)
                                    .multilineTextAlignment(.center)
                                    .fontDesign(.rounded)
                                    .foregroundColor(.white)
                                ProgressBar(width: 100, height: 10, percent: 79, color: .accentProgressBack, color2: .accentProgressFront)
                            }
                        }
                        VStack{
                            ZStack {
                                RoundedRectangle(cornerRadius: 8)
                                    .foregroundStyle(.accentIconBack)
                                    .frame(width: 155, height: 130)
                                Image(systemName: "person.3.sequence.fill")
                                    .font(.system(size: 70))
                                    .foregroundStyle(.accentIcon)
                                Spacer()
                            }
                            VStack{
                                Text("NETWORKING")
                                    .lineLimit(1)
                                    .minimumScaleFactor(0.1)
                                    .frame(width:155)
                                    .font(.body)
                                    .fontWeight(.bold)
                                    .multilineTextAlignment(.center)
                                    .fontDesign(.rounded)
                                    .foregroundColor(.white)
                                ProgressBar(width: 100, height: 10, percent: 79, color: .accentProgressBack, color2: .accentProgressFront)
                            }
                        }
                        VStack{
                            ZStack {
                                RoundedRectangle(cornerRadius: 8)
                                    .foregroundStyle(.accentIconBack)
                                    .frame(width: 155, height: 130)
                                Image(systemName: "figure.2")
                                    .font(.system(size: 90))
                                    .foregroundStyle(.accentIcon)
                                
                            }
                            VStack{
                                Text("FRIENDLY CONNECTIONS")
                                    .lineLimit(1)
                                    .minimumScaleFactor(0.1)
                                    .frame(width:155)
                                    .font(.body)
                                    .fontWeight(.bold)
                                    .multilineTextAlignment(.center)
                                    .fontDesign(.rounded)
                                    .foregroundColor(.white)
                                ProgressBar(width: 100, height: 10, percent: 79, color: .accentProgressBack, color2: .accentProgressFront)
                            }
                        }
                        VStack{
                            ZStack {
                                RoundedRectangle(cornerRadius: 8)
                                    .foregroundStyle(.accentIconBack)
                                    .frame(width: 155, height: 130)
                                Image(systemName: "fork.knife")
                                    .font(.system(size: 90))
                                    .foregroundStyle(.accentIcon)
                                
                            }
                            VStack{
                                Text("FOOD PREP")
                                    .lineLimit(1)
                                    .minimumScaleFactor(0.1)
                                    .frame(width:155)
                                    .font(.body)
                                    .fontWeight(.bold)
                                    .multilineTextAlignment(.center)
                                    .fontDesign(.rounded)
                                    .foregroundColor(.white)
                                ProgressBar(width: 100, height: 10, percent: 79, color: .accentProgressBack, color2: .accentProgressFront)
                            }
                        }
                    }
                }
            }
        }
    }}

    #Preview {
        Gridview()
    }
