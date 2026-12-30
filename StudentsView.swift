import SwiftUI

struct StudentsView: View {
    @Environment(AttendanceStore.self) private var store
    @State private var name = ""
    @State private var rollNo = ""
    @State private var showError = false

    var body: some View {
        NavigationStack {
            List {
                Section("New student") {
                    TextField("Roll number", text: $rollNo)
                    TextField("Name", text: $name)
                    Button("Add student") {
                        if store.add(name: name, rollNo: rollNo) {
                            name = ""
                            rollNo = ""
                        } else {
                            showError = true
                        }
                    }
                }
                Section("Students (\(store.students.count))") {
                    ForEach(store.students) { student in
                        HStack {
                            Text("\(student.rollNo). \(student.name)")
                            Spacer()
                            if let p = student.percentage {
                                Text("\(p)% (\(student.presentDays)/\(student.records.count))")
                                    .foregroundStyle(p < 75 ? .red : .green)
                            } else {
                                Text("No records").foregroundStyle(.secondary)
                            }
                        }
                    }
                    .onDelete { store.students.remove(atOffsets: $0) }
                }
            }
            .navigationTitle("Students")
            .alert("Enter a name and a unique roll number", isPresented: $showError) {
                Button("OK", role: .cancel) {}
            }
        }
    }
}
