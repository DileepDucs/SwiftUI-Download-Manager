//
//  DownloadRowView.swift
//  SwiftUI-Download-Manager
//
//  Created by Dileep Jaiswal on 22/12/26.
//

import SwiftUI

struct DownloadRowView: View {
    let downloadItem: DownloadItem
    var body: some View {
        HStack {
            iconViews
            
            VStack(alignment: .center, spacing: 6){
                
                Text(downloadItem.filename)
                    .bold()
                
                Text("\(downloadItem.fileSize)")
                    .font(.title2)
                
                DownloadProgressView(progress: 0.7)
                
            }
        
        }
    }
    
    private var iconViews: some View {
        AsyncImage(url: URL(string: downloadItem.imageUrl)) { phase in
            switch phase {
            case .empty:
                EmptyView()
            case .success(let image):
                image
                    .resizable()
                    .scaledToFit()
            case .failure:
                Image(systemName: "photo")
                    .foregroundColor(Color.gray)
                
            @unknown default:
                EmptyView()
            }
        }
    }
    
    
}

#Preview {
    DownloadRowView(downloadItem: DownloadItem(id: 0, imageUrl: "", fileUrl: "", filename: "", fileType: "", fileSize: 1))
}
