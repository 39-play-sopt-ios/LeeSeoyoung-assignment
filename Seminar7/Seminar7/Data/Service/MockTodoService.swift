//
//  MockTodoService.swift
//  Seminar7
//
//  Created by Seoyoung Lee on 12/9/26.
//

import Foundation

actor MockTodoService: TodoService {
    private var todos: [TodoDTO] = [
        TodoDTO(
            id: UUID().uuidString,
            title: "클린아키텍처 공부",
            isCompleted: false,
            createdAt: "2026-12-04T10:00:00Z"
        ),
        TodoDTO(
            id: UUID().uuidString,
            title: "사과나무 과제",
            isCompleted: true,
            createdAt: "2026-12-05T10:00:00Z"
        ),
        TodoDTO(
            id: UUID().uuidString,
            title: "7주차 과제",
            isCompleted: true,
            createdAt: "2026-12-06T10:00:00Z"
        ),
        TodoDTO(
            id: UUID().uuidString,
            title: "7주차 심화과제",
            isCompleted: false,
            createdAt: "2026-12-07T10:00:00Z"
        ),
        TodoDTO(
            id: UUID().uuidString,
            title: "스터디 숙제검사",
            isCompleted: false,
            createdAt: "2026-12-08T10:00:00Z"
        ),
    ]
    
    func fetchTodos() async throws -> [TodoDTO] {
        try await Task.sleep(for: .seconds(1))
        return todos
    }
    
    func toggleTodoCompletion(id: String) async throws -> TodoDTO {
        try await Task.sleep(for: .milliseconds(300))
        guard let index = todos.firstIndex(where: { $0.id == id }) else {
            throw MockTodoServiceError.notFound
        }
        
        let old = todos[index]
        let updated = TodoDTO(
            id: old.id,
            title: old.title,
            isCompleted: !old.isCompleted,
            createdAt: old.createdAt
        )
        todos[index] = updated
        return updated
    }
}

enum MockTodoServiceError: Error {
    case notFound
}
