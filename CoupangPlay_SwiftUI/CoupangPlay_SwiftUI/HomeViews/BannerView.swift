//
//  BannerView.swift
//  CoupangPlay_SwiftUI
//
//  Created by 이주원 on 6/19/26.
//

import SwiftUI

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

#Preview {
    BannerView()
}
