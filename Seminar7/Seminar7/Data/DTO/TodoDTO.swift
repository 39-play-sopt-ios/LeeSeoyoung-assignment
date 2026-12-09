//
//  TodoDTO.swift
//  Seminar7
//
//  Created by Seoyoung Lee on 12/9/26.
//

import Foundation

struct TodoDTO: Codable {
    let id: String
    let title: String
    let isCompleted: Bool
    let createdAt: String
}

extension TodoDTO {
    func toDomain() throws -> TodoItem {
        guard let uuid = UUID(uuidString: id) else {
            throw TodoDTOError.invalidID
        }
        return TodoItem(id: uuid, title: title, isCompleted: isCompleted)
    }
}

enum TodoDTOError: Error {
    case invalidID
}
