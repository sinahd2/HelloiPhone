import SwiftUI
import Observation

struct ContentView: View {
    var body: some View {
        TabView {
            Tab("Home", systemImage: "house.fill") {
                HomeView()
            }
            Tab("To-Do", systemImage: "checklist") {
                TodoView()
            }
        }
    }
}

// MARK: - Home tab

struct HomeView: View {
    @State private var name = ""
    @State private var count = 0

    private var greeting: String {
        name.isEmpty ? "Hello, iPhone!" : "Hello, \(name)!"
    }

    var body: some View {
        NavigationStack {
            VStack(spacing: 28) {
                Image(systemName: "iphone.gen3")
                    .font(.system(size: 64))
                    .foregroundStyle(.tint)
                    .symbolEffect(.bounce, value: count)

                Text(greeting)
                    .font(.largeTitle.bold())
                    .multilineTextAlignment(.center)
                    .contentTransition(.opacity)
                    .animation(.default, value: name)

                TextField("Your name", text: $name)
                    .textFieldStyle(.roundedBorder)
                    .textInputAutocapitalization(.words)
                    .padding(.horizontal, 40)

                Text("\(count)")
                    .font(.system(size: 72, weight: .semibold, design: .rounded))
                    .monospacedDigit()
                    .contentTransition(.numericText())

                HStack(spacing: 16) {
                    Button("Reset") {
                        withAnimation { count = 0 }
                    }
                    .buttonStyle(.bordered)
                    .disabled(count == 0)

                    Button("Tap me") {
                        withAnimation(.spring) { count += 1 }
                    }
                    .buttonStyle(.borderedProminent)
                }
                .controlSize(.large)
                .sensoryFeedback(.increase, trigger: count)

                Spacer()
            }
            .padding(.top, 40)
            .navigationTitle("Hello iPhone")
            .navigationBarTitleDisplayMode(.inline)
        }
    }
}

// MARK: - To-Do tab

struct TodoItem: Identifiable {
    let id = UUID()
    var title: String
    var done = false
}

@Observable
final class TodoStore {
    var items: [TodoItem] = [
        TodoItem(title: "Build my first iPhone app", done: true),
        TodoItem(title: "Run it in the Simulator"),
        TodoItem(title: "Install it on my phone"),
    ]

    func add(_ title: String) {
        let trimmed = title.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmed.isEmpty else { return }
        items.append(TodoItem(title: trimmed))
    }
}

struct TodoView: View {
    @State private var store = TodoStore()
    @State private var newTitle = ""

    var body: some View {
        NavigationStack {
            List {
                Section {
                    HStack {
                        TextField("New item", text: $newTitle)
                            .onSubmit(addItem)
                        Button("Add", systemImage: "plus.circle.fill", action: addItem)
                            .labelStyle(.iconOnly)
                            .disabled(newTitle.trimmingCharacters(in: .whitespaces).isEmpty)
                    }
                }
                Section {
                    ForEach($store.items) { $item in
                        Button {
                            withAnimation { item.done.toggle() }
                        } label: {
                            Label {
                                Text(item.title)
                                    .strikethrough(item.done)
                                    .foregroundStyle(item.done ? .secondary : .primary)
                            } icon: {
                                Image(systemName: item.done ? "checkmark.circle.fill" : "circle")
                                    .foregroundStyle(item.done ? Color.green : Color.secondary)
                            }
                        }
                        .buttonStyle(.plain)
                    }
                    .onDelete { store.items.remove(atOffsets: $0) }
                } footer: {
                    Text("Tap to check off, swipe left to delete.")
                }
            }
            .navigationTitle("To-Do")
        }
    }

    private func addItem() {
        withAnimation { store.add(newTitle) }
        newTitle = ""
    }
}

#Preview {
    ContentView()
}
