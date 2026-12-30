import SwiftUI

struct MarkView: View {
    @Environment(AttendanceStore.self) private var store
    @State private var date = Date()

    var body: some View {
        NavigationStack {
            List {
                DatePicker("Date", selection: $date, in: ...Date(), displayedComponents: .date)

                if store.students.isEmpty {
                    Text("Add students in the Students tab.")
                        .foregroundStyle(.secondary)
                } else {
                    let key = AttendanceStore.key(for: date)
                    let present = store.students.filter { $0.records[key] == true }.count
                    let absent = store.students.filter { $0.records[key] == false }.count

                    Section("Present \(present) · Absent \(absent)") {
                        ForEach(store.students) { student in
                            HStack {
                                VStack(alignment: .leading) {
                                    Text(student.name)
                                    Text("Roll \(student.rollNo)").font(.caption).foregroundStyle(.secondary)
                                }
                                Spacer()
                                markButton("P", value: true, color: .green, student: student)
                                markButton("A", value: false, color: .red, student: student)
                            }
                        }
                    }
                    Button("Mark all present") {
                        for s in store.students { store.mark(s.id, present: true, on: date) }
                    }
                }
            }
            .navigationTitle("Attendance")
        }
    }

    private func markButton(_ title: String, value: Bool, color: Color, student: Student) -> some View {
        let selected = student.records[AttendanceStore.key(for: date)] == value
        return Button(title) { store.mark(student.id, present: value, on: date) }
            .buttonStyle(.borderedProminent)
            .tint(selected ? color : .gray.opacity(0.4))
    }
}
