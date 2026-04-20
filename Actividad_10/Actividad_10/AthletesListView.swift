import SwiftUI

struct AthletesListView: View {
    @StateObject var store: AthletesStore
    @State private var showingAdd = false

    var body: some View {
        NavigationStack {
            List {
                ForEach(store.athletes) { athlete in
                    NavigationLink(value: athlete.id) {
                        VStack(alignment: .leading) {
                            Text(athlete.name).font(.headline)
                            Text("\(athlete.sport) • \(athlete.team)")
                                .font(.subheadline)
                                .foregroundStyle(.secondary)
                        }
                    }
                }
                .onDelete(perform: store.delete)
                .onMove(perform: store.move)
            }
            .navigationTitle("Atletas favoritos")
            .toolbar {
                #if os(iOS)
                ToolbarItem(placement: .topBarLeading) { EditButton() }
                ToolbarItem(placement: .topBarTrailing) {
                    Button { showingAdd = true } label: { Image(systemName: "plus") }
                }
                #else
                ToolbarItem(placement: .automatic) {
                    Button { showingAdd = true } label: { Image(systemName: "plus") }
                }
                #endif
            }
            .navigationDestination(for: UUID.self) { id in
                if let athlete = store.athletes.first(where: { $0.id == id }) {
                    AthleteDetailView(store: store, athlete: athlete, isNew: false)
                } else {
                    Text("No encontrado")
                }
            }
            .sheet(isPresented: $showingAdd) {
                NavigationStack {
                    AthleteDetailView(
                        store: store,
                        athlete: Athlete(id: UUID(), name: "", sport: "", team: ""),
                        isNew: true
                    )
                }
            }
        }
    }
}

#Preview {
    AthletesListView(store: AthletesStore())
}
