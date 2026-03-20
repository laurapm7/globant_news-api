//
//  NewsViewModel.swift
//  APINews
//
//  Created by Laura Perez  Martin on 17/3/26.
//

import Foundation
import Observation

@Observable
final class NewsViewModel {

    var articles: [Article] = []
    var isLoading = false
    var errorMessage: String?

    private let service = NewsService(urlSession: .shared)
    private var currentPage = 1
    private let pageSize = 10
    private var totalResults = 0
    private var isLoadingMore = false

    func loadNews() async {
        isLoading = true
        errorMessage = nil
        currentPage = 1

        do {
            let response = try await service.fetchNews(page: currentPage) // con esto llamo al service para pedir las noticias desde la primera pagina. service.fetchNews hace la llamada a internet
            totalResults = response.totalResults //guardo el total de las noticias disponibles
            articles = response.articles.map { $0.toArticle()} //los rawArticle en article ya sin los opcionales
        } catch {
            errorMessage = "Las noticias no han podido ser cargadas debido a un error"
            print("Error al cargar las noticias: \(error)")
        }

        isLoading = false //indica que ya ha terminado de cargar los datos
    }

    func loadMoreNewsIfNeeded(currentArticle: Article) async { //recibe la noticia que acaba de aparecer en la pantalla
        guard !isLoadingMore else { // continua solo si no esta cargando. Esto sirve para que no se dupliquen las llamadas o se muestren datos repetidos. Porque puede que antes de terminar vuelta a dispararse en onAppear
            return
        }
        guard articles.count < totalResults else {//solo sigue si todavía faltan más noticias por cargar. totalResults son las noticias que existen segun la api
            return
        }
        let secondLastArticle = articles[max(articles.count - 2, 0)] //con esto se guarda el penúltimo articulo del array. con el ,0 se usa para evitar indices negativos
        guard currentArticle.id == secondLastArticle.id else { // solo va a cargar más si es el penúltimo articulo
            return
        }
        await loadMoreNews() // si todas esas condiciones se cumplen se cargan las noticias
    }

    private func loadMoreNews() async {
        isLoadingMore = true //aqui esta cargando las noticias. Hay que ponerlo porque sino se quedaría siempre en true y bloquearia las cargas siguiente de guard!isLoadingMore ....

        do {
            let nextPage = currentPage + 1
            let response = try await service.fetchNews(page: nextPage) //llamo al service y le pido la siguiente pagina
            let newArticles = response.articles.map { $0.toArticle() } //convierte las nuevas noticias de la siguinete pagina en noticias "limpias"

            articles.append(contentsOf: newArticles) //añado las nuevas noticias al final del array
            currentPage = nextPage
            totalResults = response.totalResults //vuelvo a guardar tanto la sigueinte pagina en la que estoy como el total de noticias
        } catch {
            print("Error al cargar más noticias: \(error)")
        }
        isLoadingMore = false // ya acabó todo asique termino la carga extra
    }
}
