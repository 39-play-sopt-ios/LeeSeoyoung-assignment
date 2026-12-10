//
//  TodoRowView.swift
//  Seminar7
//
//  Created by Seoyoung Lee on 12/9/26.
//

import SwiftUI

struct TodoRowView: View {
    let todo: TodoItem
    let onToggle: () -> Void
    
    var body: some View {
        HStack(alignment: .center, spacing: 12) {
            Button {
                onToggle()
            } label: {
                Image(systemName: todo.isCompleted ? "checkmark.circle.fill" : "circle")
                    .foregroundStyle(.mint)
                    .contentTransition(.symbolEffect(.replace))
            }
            
            Text(todo.title)
                .fontWeight(.medium)
                .foregroundStyle(todo.isCompleted ? .secondary : .primary)
                .strikethrough(todo.isCompleted)
            
            Spacer()
        }
        .padding(12)
        .animation(.bouncy, value: todo.isCompleted)
    }
}
