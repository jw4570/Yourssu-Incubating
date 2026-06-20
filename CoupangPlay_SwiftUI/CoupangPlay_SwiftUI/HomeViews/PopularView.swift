//
//  PopularView.swift
//  CoupangPlay_SwiftUI
//
//  Created by 이주원 on 6/20/26.
//

import SwiftUI

struct PopularView: View {
    private let filmsList = [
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
                ForEach(filmsList, id: \.self) { id in
                    ZStack(alignment: .bottomLeading) {
                        ZStack {
                            films[id].img?
                                .resizable()
                                .scaledToFill()
                                .frame(width: 115, height: 174)
                            VStack {
                                HStack {
                                    films[id].filmType?.getImage()!
                                    
                                    Spacer()
                                }
                                
                                Spacer()
                            }
                        }
                        .clipShape(RoundedRectangle(cornerRadius: 7))
                        .padding(.leading, 19)
                        Text("\(id+1)")
                            .font(.system(size: 100, weight: .bold))
                            .foregroundStyle(.white.opacity(0.8))
                            .offset(x: -5, y: 23)
                        
                    }
                }
            }
            .padding(.leading, 15)
        }
        .frame(height: 174)
    }
}
