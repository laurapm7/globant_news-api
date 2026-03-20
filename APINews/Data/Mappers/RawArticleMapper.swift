//
//  RawArticleMapper.swift
//  APINews
//
//  Created by Laura Perez  Martin on 18/3/26.
//

import Foundation

extension RawArticle {
    func toArticle() -> Article { //llamada a un metodo de instancia
        Article(
            title: title ?? "Sin título",
            author: author ?? "Desconocido",
            urlToImage: urlToImage ?? "",
            publishedAt: publishedAt ?? "Sin fecha"
        )
    }
}
// con esto transformo la noticia del articulo bruta de la api en una limpia para mi view
