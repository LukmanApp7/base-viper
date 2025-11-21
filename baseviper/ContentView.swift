//
//  ContentView.swift
//  basedviper
//
//  Created by Lukman Hakim on 19/11/25.
//

import SwiftUI

struct ContentView: View {
    @StateObject var presenter: BasePresenter
    var body: some View {        
        VStack(spacing: 20) {
            if presenter.message.isEmpty {
                ProgressView("Loading...")
            } else {
                Text(presenter.message)
                    .font(.title)
                    .padding()
            }

            if let error = presenter.error {
                Text(error)
                    .foregroundColor(.red)
            }

            Button("Go Next") {
                presenter.router?.navigateToNext()
            }
        }
        .padding()
        .onAppear {
            presenter.onAppear()
        }
    }
}

//struct ContentView_Previews: PreviewProvider {
//    static var previews: some View {
//        ContentView(presenter: <#BasePresenter#>)
//    }
//}
