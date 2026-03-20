//
//  NewsService.swift
//  APINews
//
//  Created by Laura Perez  Martin on 17/3/26.
//

import Foundation

final class NewsService {

    private let apiKey = "4c7020134fc442f89e7bd4073e66453a"
    let urlSession: URLSession
    init(urlSession : URLSession){ // esto se denomina inyectar la dependencia(pasarle a una clase lo que necesita desde fuera en vez de crearlo dentro). Así puedo usar distintas sesiones si quisiera y el service recibe solo lo que necesita. Hago que el codigo esté mas desacoplado y me puede servir luego para los testeos.
        self.urlSession = urlSession
    }

    func fetchNews(page: Int) async throws -> TotalArticleResponse {
        //con esto convierto el string de la url en una url real que swift va a podr usar
        guard let url = URL(
            string: "https://newsapi.org/v2/top-headlines?country=us&pageSize=10&apiKey=\(apiKey)"
        ) else {
            throw URLError(.badURL)
        }
        //data es el contenido que devuelve la api, que suele ser un json y el response indica si esa info de la respuesta ha ido bien o no
        let (data, response) = try await urlSession.data(from: url)

        guard let httpResponse = response as? HTTPURLResponse,
              httpResponse.statusCode == 200 else { // el 200 es que no hay ningún error, para errores son 404, 500 ...
            throw URLError(.badServerResponse)
        }
        //aqui la api nos devuelve el json y lo convierte en estructura Swift
        let decodedResponse = try JSONDecoder().decode(TotalArticleResponse.self, from: data)
        return decodedResponse // convierto una noticia en bruto en una limpia. Por cada rawarticle(articles) lo convieroto en Article(toArticle)
    }
}
