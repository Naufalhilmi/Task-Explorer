//
//  Task.swift
//  Task Explorer
//
//  Created by Naufal Hilmi on 20/05/26.
//

import Foundation

struct Task: Decodable {
    let id: Int
    let title: String
    var completed: Bool
}
