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

struct TopMenuView: View {
    var body: some View {
        VStack(spacing: 17) {
            HStack {
                Text("coupang play")
                    .font(.system(size: 24, weight: .bold))
                    .foregroundStyle(.white)
                    .padding(.leading, 18)

                Spacer()
                
                
                HStack {
                    Text("카테고리")
                    Image(systemName: "text.justify")
                }
                .font(.system(size: 12, weight: .bold))
                .foregroundStyle(.white)
                .frame(width: 99, height: 32)
                .background(AppColor.gray800)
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
    }
}

struct BannerView: View {
    var body: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 8) {
                heroCard
                    .frame(width: 354, height: 502)
                    .padding(.leading, 24)
            }
        }
    }

    private var heroCard: some View {
        ZStack(alignment: .bottom) {
            Image("Banner")
                .resizable()
                .scaledToFill()
                .frame(width: 354, height: 502)
                .clipped()

            LinearGradient(
                colors: [.clear, .black.opacity(0.8), .black],
                startPoint: .center,
                endPoint: .bottom
            )

            VStack {
                HStack {
                    HStack {
                        Image(systemName: "play")
                            .padding(.leading, 4)
                        Text("쿠팡플레이 시리즈")
                            .padding(.trailing, 4)
                    }
                    .font(.system(size: 10, weight: .bold))
                    .foregroundStyle(.white)
                    .frame(width: 100, height: 21)
                    .background(AppColor.blue500)
                    .clipShape(
                        UnevenRoundedRectangle(
                            topLeadingRadius: 0,
                            bottomLeadingRadius: 0,
                            bottomTrailingRadius: 7,
                            topTrailingRadius: 0
                        )
                    )

                    Spacer()
                }

                Spacer()

                Button {
                    print("예매하기")
                } label: {
                    Text("오늘 오후 8시 예매하기")
                        .font(.system(size: 16, weight: .bold))
                        .foregroundStyle(.white)
                        .frame(maxWidth: .infinity)
                        .frame(height: 51)
                        .background(AppColor.blue500)
                        .clipShape(RoundedRectangle(cornerRadius: 9))
                }
                .padding(.horizontal, 16)
                .padding(.bottom, 14)
            }
        }
        .clipShape(RoundedRectangle(cornerRadius: 10))
    }
}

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

struct BottomTabBar: View {
    var body: some View {
        HStack {
            bottomTab("house", "홈", selected: true)
            Spacer()
            bottomTab("play", "공개 예정")
            Spacer()
            bottomTab("magnifyingglass", "검색")
            Spacer()
            bottomTab("person.circle", "프로필")
        }
        .padding(.horizontal, 37)
        .padding(.top, 10)
        .frame(height: 85)
        .background(
            AppColor.gray900
                .overlay(alignment: .top) {
                    AppColor.gray500
                        .frame(height: 1)
                }
        )
    }

    private func bottomTab(_ icon: String, _ title: String, selected: Bool = false) -> some View {
        VStack(spacing: 3) {
            Image(systemName: icon)
                .font(.system(size: 20))

            Text(title)
                .font(.system(size: 12))
        }
        .foregroundStyle(selected ? .white : AppColor.gray400)
        .frame(width: 50, height: 60)
    }
}

#Preview {
    ContentView()
}
