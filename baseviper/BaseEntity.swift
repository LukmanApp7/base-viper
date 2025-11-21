//
//  BaseEntity.swift
//  basedviper
//
//  Created by Lukman Hakim on 20/11/25.
//

import Foundation

struct BaseEntity: Decodable, Identifiable {
    let id: Int
    let title: String
    let body: String
}

