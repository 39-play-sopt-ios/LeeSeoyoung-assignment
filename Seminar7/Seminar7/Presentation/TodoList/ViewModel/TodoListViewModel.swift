//
//  TodoListViewModel.swift
//  Seminar7
//
//  Created by Seoyoung Lee on 12/9/26.
//

import Foundation
import Observation

@MainActor
@Observable
final class TodoListViewModel {
    private(set) var todos: [TodoItem] = []
    private(set) var isLoading = false
    private(set) var errorMessage: String?

    private let fetchTodosUseCase: FetchTodosUseCase
    private let toggleTodoCompletionUseCase: ToggleTodoCompletionUseCase

    init(
        fetchTodosUseCase: FetchTodosUseCase,
        toggleTodoCompletionUseCase: ToggleTodoCompletionUseCase
    ) {
        self.fetchTodosUseCase = fetchTodosUseCase
        self.toggleTodoCompletionUseCase = toggleTodoCompletionUseCase
    }
    
    func load() async {
        isLoading = true
        defer { isLoading = false }
        errorMessage = nil

        do {
            todos = try await fetchTodosUseCase.execute()
        } catch {
            errorMessage = "목록을 불러오지 못했어요."
        }
    }
    
    func toggle(id: UUID) async {
        errorMessage = nil
        
        do {
            let updated = try await toggleTodoCompletionUseCase.execute(id: id)
            if let index = todos.firstIndex(where: { $0.id == updated.id }) {
                todos[index] = updated
            }
        } catch {
            errorMessage = "실패했어요."
        }
    }
}
