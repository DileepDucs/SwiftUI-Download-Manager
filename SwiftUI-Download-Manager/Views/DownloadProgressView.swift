//
//  DownloadProgressView.swift
//  SwiftUI-Download-Manager
//
//  Created by Dileep Jaiswal on 22/12/26.
//

import SwiftUI

struct DownloadProgressView: View {
    let progress: Double
    
    var body: some View {
        HStack(spacing: 12) {
            ProgressView(value: progress, total: 1.0)
                .progressViewStyle(.linear)
                .tint(.blue)
                .animation(.easeInOut(duration: 0.3), value: progress)
                
            
            Text("\(Int(progress * 100))%")
                .font(.subheadline)
                .fontWeight(.medium)
                .foregroundStyle(.secondary)
                .monospacedDigit()
        }.padding()
    }
}

#Preview {
    DownloadProgressView(progress: 0.5)
}
