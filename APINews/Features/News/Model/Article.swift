//
//  Article.swift
//  APINews
//
//  Created by Laura Perez  Martin on 16/3/26.
//

import Foundation

struct Article: Identifiable {
    var id = UUID()
    let title: String
    let author: String
    let urlToImage: String
    let publishedAt: String

    var timeAgo: String {
            let formatter = ISO8601DateFormatter()

            guard let date = formatter.date(from: publishedAt) else {
                return "Fecha desconocida"
            }

            let relativeFormatter = RelativeDateTimeFormatter()
            relativeFormatter.locale = Locale(identifier: "es_ES")

            return relativeFormatter.localizedString(for: date, relativeTo: Date())
        }
}
// este es el modelo que va a usar mi vista. Y aqui ya no tiene opcionales ya es seguro gracias al mapeo
