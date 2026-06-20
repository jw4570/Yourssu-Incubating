//
//  TopMenuView.swift
//  CoupangPlay_SwiftUI
//
//  Created by 이주원 on 6/19/26.
//

import SwiftUI

struct TopMenuView: View {
    let isHidden: Bool
    private let menuHeight: CGFloat = 99
    
    var body: some View {
        ZStack {
            VStack(spacing: 17) {
                HStack {
                    //                Text("coupang play")
                    //                    .font(.system(size: 24, weight: .bold))
                    //                    .foregroundStyle(.white)
                    //                    .padding(.leading, 18)
                    Image(.logoCoupangplay)
                        .padding(.leading, -15)
                    
                    Spacer()
                    
                    HStack {
                        Text("카테고리")
                        Image(.propertyIconCategory)
                    }
                    .font(.system(size: 12, weight: .bold))
                    .foregroundStyle(.white)
                    .frame(width: 99, height: 32)
                    //                .background(AppColor.gray800)
                    .clipShape(RoundedRectangle(cornerRadius: 8))
                }
                .padding(.horizontal, 16)
                
                HStack(spacing: 25) {
                    Text("TV")
                    Text("영화")
                    Text("스포츠")
                    Text("스토어")
                    Text("키즈")
                    Text("라이브")
                }
                .font(.system(size: 16, weight: .bold))
                .foregroundStyle(.white)
            }
            .padding(.top, 20)
            .padding(.bottom, 8)
            .frame(height: 99)
            .background(AppColor.gray900)
            .offset(y: isHidden ? -(menuHeight / 2) : 0)
        }
        .frame(
            height: menuHeight,
            alignment: .top
        )
        .clipped()
    }
}

#Preview {
    TopMenuView(isHidden: false)
}
