import Foundation
import Observation

struct Student: Identifiable, Codable {
    var id = UUID()
    var name: String
    var rollNo: String
    var records: [String: Bool] = [:]   // "yyyy-M-d" : present

    var presentDays: Int { records.values.filter { $0 }.count }
    var percentage: Int? {
        records.isEmpty ? nil : Int((Double(presentDays) / Double(records.count) * 100).rounded())
    }
}

@Observable
final class AttendanceStore {
    var students: [Student] = [] {
        didSet { save() }
    }

    init() {
        if let data = UserDefaults.standard.data(forKey: "students"),
           let saved = try? JSONDecoder().decode([Student].self, from: data) {
            students = saved
        }
    }

    static func key(for date: Date) -> String {
        let c = Calendar.current.dateComponents([.year, .month, .day], from: date)
        return "\(c.year!)-\(c.month!)-\(c.day!)"
    }

    func add(name: String, rollNo: String) -> Bool {
        let name = name.trimmingCharacters(in: .whitespaces)
        let roll = rollNo.trimmingCharacters(in: .whitespaces)
        guard !name.isEmpty, !roll.isEmpty,
              !students.contains(where: { $0.rollNo == roll }) else { return false }
        students.append(Student(name: name, rollNo: roll))
        students.sort { $0.rollNo.localizedStandardCompare($1.rollNo) == .orderedAscending }
        return true
    }

    func mark(_ id: UUID, present: Bool, on date: Date) {
        guard let i = students.firstIndex(where: { $0.id == id }) else { return }
        students[i].records[Self.key(for: date)] = present
    }

    private func save() {
        if let data = try? JSONEncoder().encode(students) {
            UserDefaults.standard.set(data, forKey: "students")
        }
    }
}
