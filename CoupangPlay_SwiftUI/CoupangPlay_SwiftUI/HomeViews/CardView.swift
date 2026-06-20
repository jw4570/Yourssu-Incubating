//
//  CardView.swift
//  CoupangPlay_SwiftUI
//
//  Created by 이주원 on 6/19/26.
//

import SwiftUI

struct CardView: View {
    private let adsList = [
        0,
        1,
        2,
        3,
        4,
        5,
        6,
        7
    ]

    var body: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 8) {
                ForEach(adsList, id: \.self) { id in
                    ads[id]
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
