//
//  TodoItem.swift
//  Seminar7
//
//  Created by Seoyoung Lee on 12/9/26.
//

import Foundation

struct TodoItem: Identifiable {
    let id: UUID
    let title: String
    let isCompleted: Bool
}
