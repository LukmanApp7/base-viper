//
//  BaseInteractor.swift
//  basedviper
//
//  Created by Lukman Hakim on 19/11/25.
//

import Foundation

class BaseInteractor: BaseInteractorInputProtocol {

    weak var presenter: BaseInteractorOutputProtocol?

    func fetchData() {
        // Simulasi API
        let success = true

        if success {
            presenter?.didFetchData("Hello from Interactor")
        } else {
            presenter?.didFail(error: "Failed to fetch")
        }
    }
}

