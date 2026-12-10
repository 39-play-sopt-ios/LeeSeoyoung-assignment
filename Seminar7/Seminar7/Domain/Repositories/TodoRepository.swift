//
//  TodoRepository.swift
//  Seminar7
//
//  Created by Seoyoung Lee on 12/9/26.
//

import Foundation

protocol TodoRepository {
    func fetchTodos() async throws -> [TodoItem]
    func toggleTodoCompletion(id: UUID) async throws -> TodoItem
}
