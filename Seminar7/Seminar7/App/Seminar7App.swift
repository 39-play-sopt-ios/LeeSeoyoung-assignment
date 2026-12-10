import SwiftUI

@main struct Seminar7App: App {
    var body: some Scene {
        WindowGroup {
            TodoListView(vm: makeViewModel())
        }
    }
    
    private func makeViewModel() -> TodoListViewModel {
        let service = MockTodoService()
        let repository = DefaultTodoRepository(service: service)

        return TodoListViewModel(
            fetchTodosUseCase: FetchTodosUseCase(repository: repository),
            toggleTodoCompletionUseCase: ToggleTodoCompletionUseCase(repository: repository)
        )
    }
}
