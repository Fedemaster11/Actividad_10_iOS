import Foundation
import Combine

struct Athlete: Identifiable, Codable, Equatable {
    let id: UUID
    var name: String
    var sport: String
    var team: String
}

extension Athlete {
    static let samples: [Athlete] = [
        Athlete(id: UUID(), name: "Lionel Messi", sport: "Fútbol", team: "Inter Miami"),
        Athlete(id: UUID(), name: "Serena Williams", sport: "Tenis", team: "USA"),
        Athlete(id: UUID(), name: "LeBron James", sport: "Baloncesto", team: "Los Angeles Lakers")
    ]

    var isValid: Bool { !name.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty && !sport.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty }
}

final class AthletesStore: ObservableObject {
    @Published var athletes: [Athlete]

    init(athletes: [Athlete] = Athlete.samples) {
        self.athletes = athletes
    }

    func add(_ athlete: Athlete) {
        athletes.append(athlete)
    }

    func update(_ athlete: Athlete) {
        guard let idx = athletes.firstIndex(where: { $0.id == athlete.id }) else { return }
        athletes[idx] = athlete
    }

    func delete(at offsets: IndexSet) {
        for index in offsets.sorted(by: >) {
            athletes.remove(at: index)
        }
    }

    func move(from source: IndexSet, to destination: Int) {
        let moving = source.map { athletes[$0] }
        let target = destination - source.filter { $0 < destination }.count
        athletes.remove(atOffsetsCompat: source)
        athletes.insert(contentsOf: moving, at: target)
    }
}

private extension Array where Element == Athlete {
    mutating func remove(atOffsetsCompat offsets: IndexSet) {
        for index in offsets.sorted(by: >) {
            remove(at: index)
        }
    }
}
