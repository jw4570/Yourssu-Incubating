//
//  ContentView.swift
//  CoupangPlay_SwiftUI
//
//  Created by 이주원 on 6/18/26.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        ZStack {
            AppColor.gray900
                .ignoresSafeArea()

            VStack(spacing: 0) {
                TopMenuView()

                ScrollView {
                    BannerView()
                        .frame(height: 502)
                    
                    CardView()
                        .padding(.top, 28)
                    
                    SubMessage("이번주 인기작 TOP 20")
                    
                    SubMessage("새로 올라온 콘텐츠 >")
                    
                    Spacer()
                }

                BottomTabBar()
            }
        }
    }
    
    private func SubMessage(_ text: String) -> some View {
        return
            Text(text)
                .font(.system(size: 18, weight: .bold))
                .foregroundStyle(.white)
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(.horizontal, 16)
                .padding(.top, 20)
    }
}

#Preview {
    ContentView()
}
