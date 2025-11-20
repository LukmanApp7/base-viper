//
//  BasedPresenter.swift
//  basedviper
//
//  Created by Lukman Hakim on 19/11/25.
//

import Foundation

class BasePresenter: BasePresenterProtocol {

    @Published var message: String = ""
    @Published var error: String?

    var interactor: BaseInteractorInputProtocol?
    var router: BaseRouterProtocol?

    func onAppear() {
        interactor?.fetchData()
    }
}

extension BasePresenter: BaseInteractorOutputProtocol {
    func didFetchData(_ data: String) {
        DispatchQueue.main.async {
            self.message = data
        }
    }

    func didFail(error: String) {
        DispatchQueue.main.async {
            self.error = error
        }
    }
}

