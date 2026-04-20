import SwiftUI

struct AthleteDetailView: View {
    @Environment(\.dismiss) private var dismiss
    @ObservedObject var store: AthletesStore
    @State var athlete: Athlete
    let isNew: Bool

    var body: some View {
        Form {
            Section("Información") {
                TextField("Nombre", text: $athlete.name)
                TextField("Deporte", text: $athlete.sport)
                TextField("Equipo", text: $athlete.team)
            }
        }
        .navigationTitle(isNew ? "Nuevo atleta" : "Editar atleta")
        .toolbar {
            ToolbarItem(placement: .cancellationAction) {
                Button("Cancelar") { dismiss() }
            }
            ToolbarItem(placement: .confirmationAction) {
                Button("Guardar") {
                    if isNew {
                        store.add(athlete)
                    } else {
                        store.update(athlete)
                    }
                    dismiss()
                }
                .disabled(!athlete.isValid)
            }
        }
    }
}

#Preview {
    NavigationStack {
        AthleteDetailView(
            store: AthletesStore(athletes: Athlete.samples),
            athlete: Athlete(id: UUID(), name: "", sport: "", team: ""),
            isNew: true
        )
    }
}
