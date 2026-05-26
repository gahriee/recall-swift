import SwiftUI

struct NoteDetailView: View {
    @EnvironmentObject var noteVM: NoteViewModel
    @Environment(\.dismiss) private var dismiss

    let note: Note
    @State private var title: String
    @State private var bodyText:  String
    @State private var showDeleteConfirm = false

    init(note: Note) {
        self.note  = note
        _title     = State(initialValue: note.title)
        _bodyText  = State(initialValue: note.body)
    }

    var body: some View {
        Form {
            Section("Title") {
                RecallTextField("Note title", text: $title)
            }
            Section("Body") {
                ZStack(alignment: .topLeading) {
                    if bodyText.isEmpty {
                        Text("Note body")
                            .foregroundColor(Color(.placeholderText))
                            .padding(.top, 8)
                            .padding(.leading, 4)
                    }
                    TextEditor(text: $bodyText)
                        .frame(minHeight: 200)
                }
            }
        }
        .navigationTitle("Edit Note")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .navigationBarTrailing) {
                Button {
                    Task {
                        await noteVM.saveNote(note.copyWith(title: title, body: bodyText))
                        dismiss()
                    }
                } label: {
                    Image(systemName: "square.and.arrow.down")
                }
            }
            ToolbarItem(placement: .navigationBarTrailing) {
                Button(role: .destructive) {
                    showDeleteConfirm = true
                } label: {
                    Image(systemName: "trash")
                        .foregroundColor(.red)
                }
            }
        }
        .confirmationDialog(
            "Delete this note?",
            isPresented: $showDeleteConfirm,
            titleVisibility: .visible
        ) {
            Button("Delete", role: .destructive) {
                Task {
                    await noteVM.deleteNote(id: note.id)
                    dismiss()
                }
            }
            Button("Cancel", role: .cancel) {}
        }
    }
}
