//
//  TodoListView.swift
//  Seminar7
//
//  Created by Seoyoung Lee on 12/9/26.
//

import SwiftUI

struct TodoListView: View {
    @State var vm: TodoListViewModel
    
    var body: some View {
        NavigationStack {
            List {
                ForEach(vm.todos) { todo in
                    TodoRowView(todo: todo) {
                        Task { await vm.toggle(id: todo.id) }
                    }
                    .listRowSeparator(.hidden)
                    .listRowInsets(EdgeInsets(top: 0, leading: 0, bottom: 0, trailing: 0))
                }
            }
            .listStyle(.sidebar)
            .navigationTitle("😅 TO DO")
            .task {
                await vm.load()
            }
            .overlay {
                if vm.isLoading {
                    ProgressView()
                } else if let message = vm.errorMessage {
                    Text(message)
                }
            }
        }
    }
}
