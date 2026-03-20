//
//  TotalArticleResponse.swift
//  APINews
//
//  Created by Laura Perez  Martin on 18/3/26.
//

import Foundation

struct TotalArticleResponse: Codable {
    let status: String
    let totalResults: Int
    let articles: [RawArticle]
}

struct RawArticle: Codable {
    let title: String?
    let author: String?
    let urlToImage: String?
    let publishedAt: String?
}

//este es el modelo que representa el json que devuelve la api. Copia exactamente lo que viene de la api
