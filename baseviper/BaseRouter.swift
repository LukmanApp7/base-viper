//
//  BaseRouter.swift
//  basedviper
//
//  Created by Lukman Hakim on 19/11/25.
//

import SwiftUI

class BaseRouter: BaseRouterProtocol {
    func navigateToNext() {
        // SwiftUI biasanya pakai NavigationLink, tetapi
        // Router bisa mengubah NavigationPath atau Coordinator.
        print("Navigate to next screen")
    }
}

