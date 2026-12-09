//
//  FetchTodosUseCase.swift
//  Seminar7
//
//  Created by Seoyoung Lee on 12/9/26.
//

import Foundation

struct FetchTodosUseCase {
    let repository: TodoRepository
    
    func execute() async throws -> [TodoItem] {
        return try await repository.fetchTodos()
    }
}
