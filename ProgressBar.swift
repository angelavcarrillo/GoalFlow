//
//  ProgressBar.swift
//  GoalFlow App
//
//  Created by Tesneem Nasser on 9/19/25.
//

import SwiftUI

struct ProgressBar: View {
    var width: CGFloat = 200
    var height: CGFloat = 20
    var percent: CGFloat = 69
    var color: Color = .accentProgressBack
    var color2: Color = .accentProgressFront
    
    var body: some View {
        let multiplier = width / 100
            ZStack (alignment: .leading){
                RoundedRectangle(cornerRadius: height, style: .continuous)
                    .frame(width: width, height: height)
                    .foregroundStyle(color)
                
                RoundedRectangle(cornerRadius: height, style: .continuous)
                    .frame(width: percent * multiplier, height: height)
                    .foregroundStyle(color2)
            }}
}

#Preview {
    ProgressBar()
}
