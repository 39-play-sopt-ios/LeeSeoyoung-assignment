//
//  DefaultTodoRepository.swift
//  Seminar7
//
//  Created by Seoyoung Lee on 12/9/26.
//

import Foundation

final class DefaultTodoRepository: TodoRepository {
    private let service: TodoService

    init(service: TodoService) {
        self.service = service
    }
    
    func fetchTodos() async throws -> [TodoItem] {
        let dtos = try await service.fetchTodos()
        return try dtos.map { try $0.toDomain() }
    }
    
    func toggleTodoCompletion(id: UUID) async throws -> TodoItem {
        let dto = try await service.toggleTodoCompletion(id: id.uuidString)
        return try dto.toDomain()
    }
}
