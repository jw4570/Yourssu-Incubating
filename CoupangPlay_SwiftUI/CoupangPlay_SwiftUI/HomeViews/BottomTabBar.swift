//
//  BottomTopBar.swift
//  CoupangPlay_SwiftUI
//
//  Created by 이주원 on 6/19/26.
//

import SwiftUI

struct BottomTabBar: View {
    var body: some View {
        HStack {
            bottomTab("property_icon_home", "홈", selected: true)
            Spacer()
            bottomTab("icon_video", "공개 예정")
            Spacer()
            bottomTab("icon_search", "검색")
            Spacer()
            bottomTab("icon_profile", "프로필")
        }
        .padding(.horizontal, 37)
        .padding(.top, 10)
        .frame(height: 75)
        .background(
            AppColor.gray900
        )
    }

    private func bottomTab(_ icon: String, _ title: String, selected: Bool = false) -> some View {
        VStack(spacing: 3) {
            Image(icon)
                .font(.system(size: 20))

            Text(title)
                .font(.system(size: 12))
        }
        .foregroundStyle(selected ? .white : AppColor.gray400)
        .frame(width: 50, height: 60)
    }
}

#Preview {
    BottomTabBar()
}
