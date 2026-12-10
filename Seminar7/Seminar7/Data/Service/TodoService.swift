//
//  TodoService.swift
//  Seminar7
//
//  Created by Seoyoung Lee on 12/9/26.
//

import Foundation

protocol TodoService {
    func fetchTodos() async throws -> [TodoDTO]
    func toggleTodoCompletion(id: String) async throws -> TodoDTO
}
