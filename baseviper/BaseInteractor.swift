//
//  BaseInteractor.swift
//  basedviper
//
//  Created by Lukman Hakim on 19/11/25.
//

import Foundation

class BaseInteractor: BaseInteractorInputProtocol {

    weak var presenter: BaseInteractorOutputProtocol?
    private let apiClient: APIClientProtocol

    init(apiClient: APIClientProtocol = APIClient()) {
        self.apiClient = apiClient
    }

    func fetchData() {
        // Simulasi API
        Task {
            do {
                let url = URL(string: "https://jsonplaceholder.typicode.com/posts/1")!
                let post: BaseEntity = try await apiClient.get(url)

                presenter?.didFetchData(post.title)
            } catch {
                presenter?.didFail(error: "Failed to load data: \(error.localizedDescription)")
            }
        }
    }
}

