import SwiftUI

struct CreateNoteSheet: View {
    @EnvironmentObject var appState: AppState
    @EnvironmentObject var noteVM: NoteViewModel
    @Environment(\.dismiss) private var dismiss

    @State private var title = ""
    @State private var bodyText  = ""

    var body: some View {
        NavigationView {
            Form {
                Section("Title") {
                    RecallTextField("Note title", text: $title)
                }
                Section("Body") {
                    ZStack(alignment: .topLeading) {
                        if bodyText.isEmpty {
                            Text("What's on your mind?")
                                .foregroundColor(Color(.placeholderText))
                                .padding(.top, 8)
                                .padding(.leading, 4)
                        }
                        TextEditor(text: $bodyText)
                            .frame(minHeight: 120)
                    }
                }
            }
            .navigationTitle("New Note")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") { dismiss() }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Save") {
                        guard
                            !title.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty,
                            let userID = appState.currentUser?.id
                        else { return }
                        Task {
                            await noteVM.createNote(userID: userID, title: title, body: bodyText)
                            dismiss()
                        }
                    }
                }
            }
        }
    }
}
