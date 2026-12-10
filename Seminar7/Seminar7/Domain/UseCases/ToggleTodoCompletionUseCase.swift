//
//  ToggleTodoCompletionUseCase.swift
//  Seminar7
//
//  Created by Seoyoung Lee on 12/9/26.
//

import Foundation

struct ToggleTodoCompletionUseCase {
    let repository: TodoRepository
    
    func execute(id: UUID) async throws -> TodoItem {
        return try await repository.toggleTodoCompletion(id: id)
    }
}
