//
//  NewsView.swift
//  APINews
//
//  Created by Laura Perez  Martin on 16/3/26.
//

import SwiftUI

struct NewsView: View {
    @State private var vm = NewsViewModel()

    var body: some View {
        NavigationStack {
            Group {
                if vm.isLoading {
                    ProgressView("Cargando noticias, espere un momento...")
                } else if let errorMessage = vm.errorMessage {
                    Text(errorMessage)
                        .foregroundColor(.red)
                } else {
                    ScrollView {
                        LazyVStack(spacing: 16) {
                            ForEach(vm.articles) { article in
                                VStack(alignment: .leading, spacing: 8) {
                                    AsyncImage(url: URL(string: article.urlToImage)) {image in image
                                            .resizable()
                                            .scaledToFit()
                                    } placeholder: {

                                    }
                                    .frame(height: 180)
                                    .clipShape(RoundedRectangle(cornerRadius: 12))

                                    Text(article.title)
                                        .font(.title2.bold())
                                    HStack{
                                        Image("person.circle")
                                        Text (article.author)
                                            .font(.subheadline)
                                            .foregroundStyle(.gray)
                                        Spacer()
                                        HStack(spacing: 4) {
                                            Image("globe.badge.clock")
                                            Text(article.timeAgo)
                                                .font(.subheadline)
                                                .foregroundStyle(.gray)
                                        }
                                    }
                                }
                                .padding()
                                .background(Color.white)
                                .clipShape(RoundedRectangle(cornerRadius: 16))
                                .shadow(radius: 2)
                                .onAppear {
                                       Task {
                                           await vm.loadMoreNewsIfNeeded(currentArticle: article) // cada vez que aparece una noticia en pantalla revisa si toca cargar más
                                       }
                                   }
                            }
                        }
                        .padding()
                        .padding(.top, 8)
                    }
                }
            }
            .navigationTitle("Noticias de Estados Unidos")
            .navigationBarTitleDisplayMode(.inline)
            .task {
                await vm.loadNews()
            }
            .background(Color(.gray).opacity(0.3))
        }
    }
}

#Preview {
    NewsView()
}
