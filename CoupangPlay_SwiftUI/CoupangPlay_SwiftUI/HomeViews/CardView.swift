//
//  CardView.swift
//  CoupangPlay_SwiftUI
//
//  Created by 이주원 on 6/19/26.
//

import SwiftUI

struct CardView: View {
    private let images = [
        "card1",
        "card2",
        "card3",
        "card4",
        "card5"
    ]

    var body: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 8) {
                ForEach(images, id: \.self) { imageName in
                    Image(imageName)
                        .resizable()
                        .scaledToFill()
                        .frame(width: 82, height: 82)
                        .clipShape(RoundedRectangle(cornerRadius: 7))
                }
            }
            .padding(.leading, 15)
        }
        .frame(height: 82)
    }
}

#Preview {
    CardView()
}
