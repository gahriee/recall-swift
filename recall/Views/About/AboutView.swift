import SwiftUI

struct AboutView: View {
    @Environment(\.dismiss) private var dismiss

    let developers: [(name: String, role: String)] = [
        ("Jane Doe",  "iOS Developer"),
        ("John Smith","UI/UX Design"),
    ]

    var body: some View {
        NavigationView {
            List {
                Section {
                    VStack(alignment: .leading, spacing: 6) {
                        Text("Recall")
                            .font(.title2.bold())
                        Text("Version 1.0.0")
                            .font(.caption)
                            .foregroundColor(.secondary)
                        Text("A simple, fast notes app built with SwiftUI and Firebase.")
                            .font(.body)
                            .padding(.top, 4)
                    }
                    .padding(.vertical, 4)
                }

                Section("Developers") {
                    ForEach(developers, id: \.name) { dev in
                        VStack(alignment: .leading, spacing: 2) {
                            Text(dev.name).font(.body)
                            Text(dev.role).font(.caption).foregroundColor(.secondary)
                        }
                    }
                }
            }
            .navigationTitle("About")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Done") { dismiss() }
                }
            }
        }
    }
}
