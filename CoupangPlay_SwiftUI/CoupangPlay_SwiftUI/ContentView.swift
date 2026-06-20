//
//  ContentView.swift
//  CoupangPlay_SwiftUI
//
//  Created by 이주원 on 6/18/26.
//

import SwiftUI

struct ContentView: View {
    @State private var scrollChange = false
    
    private let menuHeight: CGFloat = 99
    
    // -> GeometryReader?
//    private let onlyHideHeight: CGFloat = 500 - UIScreen.main.bounds.height
    
    var body: some View {
        GeometryReader { geometry in
            let screenHeight = geometry.size.height
            let onlyHideHeight = 1300 - screenHeight
            ZStack(alignment: .top) {
                AppColor.gray900
                    .ignoresSafeArea()
                
                VStack(spacing: 0) {
                    
                    ScrollView {
                        VStack(spacing: 0) {
                            BannerView()
                                .frame(height: 500)
                            
                            CardView()
                                .padding(.top, 30)
                            
                            SubMessage("이번주 인기작 TOP 20")
                            
                            PopularView()
                            
                            Image(.image29)
                                .resizable()
                                .scaledToFill()
                                .frame(maxWidth: .infinity)
                                .frame(height: 89)
                                .clipShape(RoundedRectangle(cornerRadius: 7))
                                .padding(.horizontal, 15)
                                .padding(.top, 30)
                            
                            SubMessage("새로 올라온 컨텐츠", true)
                            
                            NewContentsView()
                            
                            Spacer()
                        }
                        .padding(.top, menuHeight)
                        
                    }
                    .onScrollGeometryChange(for: CGFloat.self) { geometry in
                        geometry.contentOffset.y
                    } action: { oldOffset, newOffset in
                        guard abs(newOffset - oldOffset) > 2 else {
                            return
                        }
                        let willChange: Bool
                        
                        if newOffset <= 0 {
                            willChange = false
                        } else if newOffset >= onlyHideHeight {
                            willChange = true
                        } else {
                            willChange = newOffset > oldOffset
                        }
                        
                        guard scrollChange != willChange else {
                            return
                        }
                        
                        withAnimation(.easeOut(duration: 0.2)) {
                            scrollChange = willChange
                        }
                    }
                    
                    BottomTabBar()
                }
                
                AppColor.gray900
                    .frame(maxWidth: .infinity)
                    .frame(height: geometry.safeAreaInsets.top)
                    .ignoresSafeArea(edges: .top)
                    .allowsHitTesting(false)
                
                TopMenuView(isHidden: scrollChange)
                    .frame(height: menuHeight)
            }
        }
    }
    
    
    private func SubMessage(_ text: String, _ selectable: Bool = false) -> some View {
        return HStack {
            Text(text)
            if(selectable) {
                Image(.propertyIconDetails)
                    .padding(.leading, -10)
            }
        }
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
