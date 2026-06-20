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
            LazyHStack(spacing: 0) {
                ZStack {
                    bannerView(banners[0])
                        .frame(width: 354, height: 502)
                }
                .containerRelativeFrame(.horizontal)
                
                ZStack {
                    bannerView(banners[0])
                        .frame(width: 354, height: 502)
                }
                .containerRelativeFrame(.horizontal)
                
                ZStack {
                    bannerView(banners[0])
                        .frame(width: 354, height: 502)
                }
                .containerRelativeFrame(.horizontal)
            }
            .scrollTargetLayout()
        }
        .scrollTargetBehavior(.paging)
    }
    
    private func bannerView(_ banner: Film) -> some View {
        return ZStack(alignment: .bottom) {
            banner.img?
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
                        banner.filmType?.getImage()!
                    }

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
