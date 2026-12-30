import SwiftUI

@main
struct AttendanceApp: App {
    @State private var store = AttendanceStore()

    var body: some Scene {
        WindowGroup {
            TabView {
                MarkView()
                    .tabItem { Label("Attendance", systemImage: "checklist") }
                StudentsView()
                    .tabItem { Label("Students", systemImage: "person.3") }
            }
            .environment(store)
        }
    }
}
