//
//  MovieInfo.swift
//  CoupangPlay_SwiftUI
//
//  Created by 이주원 on 6/20/26.
//

import SwiftUI

enum FilmType {
    case movie
    case parramount
    case series
    case ebs
    
    func getImage() -> Image? {
        switch self {
        case .movie:
            return Image(.propertyMovie)
        case .parramount:
            return Image(.propertyParramount)
        case .series:
            return Image(.propertySeries)
        case .ebs:
            return Image(.propertyEbs)
        }
    }
}

struct Film {
    var name = "Untitled"
    var img: Image?
    var filmType: FilmType?
}

let ads: [Image] = [
    Image("image 0"),
    Image("image 19"),
    Image("image 20"),
    Image("image 21"),
    Image("image 22"),
    Image("image 24"),
    Image("image 25"),
    Image("image 26"),
    Image("image 27"),
    Image("image 28")
]

let banners: [Film] = [
    Film(
        name: "무한도전 RUN",
        img: Image("image 14"),
        filmType: .series
    )
]

let sideBanners: [Film] = [
    Film(
        name: "닥터 켄",
        img: Image("image 29")
    )
]

let films: [Film] = [
    Film(
        name: "겟아웃",
        img: Image("image 1"),
        filmType: .movie
    ),
    Film(
        name: "나를 찾아줘",
        img: Image("image 2")
    ),
    Film(
        name: "서치",
        img: Image("image 3")
    ),
    Film(
        name: "위대한 수업",
        img: Image("image 6"),
        filmType: .ebs
    ),
    Film(
        name: "특별한 진단과 처방",
        img: Image("image 7"),
        filmType: .ebs
    ),
    Film(
        name: "자본주의",
        img: Image("image 8"),
        filmType: .ebs
    ),
    Film(
        name: "혼돈시대의 중앙은행",
        img: Image("image 9")
    ),
    Film(
        name: "HIM",
        img: Image("image 10"),
        filmType: .movie
    ),
    Film(
        name: "SNL",
        img: Image("image 11"),
        filmType: .series
    ),
    Film(
        name: "나는 솔로",
        img: Image("image 12")
    ),
    Film(
        name: "만약에 우리",
        img: Image("image 13")
    ),
    Film(
        name: "봉주르 빵집",
        img: Image("image 15"),
        filmType: .series
    ),
    Film(
        name: "뭔지 모름",
        img: Image("image 16"),
        filmType: .parramount
    )
]
