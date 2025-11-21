//
//  BaseBuilder.swift
//  basedviper
//
//  Created by Lukman Hakim on 20/11/25.
//

import SwiftUI

struct BaseBuilder {
    static func build() -> some View {
        let presenter = BasePresenter()
        let interactor = BaseInteractor(apiClient: APIClient())
        let router = BaseRouter()

        presenter.interactor = interactor
        presenter.router = router
        interactor.presenter = presenter

        return ContentView(presenter: presenter)
    }
}

