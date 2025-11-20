//
//  Protocols.swift
//  basedviper
//
//  Created by Lukman Hakim on 19/11/25.
//

import Foundation

// MARK: - View -> Presenter
protocol BasePresenterProtocol: ObservableObject {
    func onAppear()
}

// MARK: - Presenter -> Interactor
protocol BaseInteractorInputProtocol: AnyObject {
    func fetchData()
}

// MARK: - Interactor -> Presenter
protocol BaseInteractorOutputProtocol: AnyObject {
    func didFetchData(_ data: String)
    func didFail(error: String)
}

// MARK: - Presenter -> Router
protocol BaseRouterProtocol: AnyObject {
    func navigateToNext()
}

