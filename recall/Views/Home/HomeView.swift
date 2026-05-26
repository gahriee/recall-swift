import SwiftUI

struct HomeView: View {
    @EnvironmentObject var appState: AppState
    @EnvironmentObject var noteVM: NoteViewModel
    @State private var showCreateSheet = false
    @State private var showAbout       = false

    var body: some View {
        NavigationView {
            Group {
                if noteVM.isLoading {
                    ProgressView()
                } else if noteVM.notes.isEmpty {
                    EmptyStateView(message: "No notes yet. Tap + to create one.")
                } else {
                    List {
                        ForEach(noteVM.notes) { note in
                            NavigationLink(destination: NoteDetailView(note: note)) {
                                NoteCard(note: note)
                            }
                        }
                    }
                    .listStyle(.plain)
                }
            }
            .navigationTitle("Recall")
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button {
                        showAbout = true
                    } label: {
                        Image(systemName: "info.circle")
                    }
                }
            }
            .sheet(isPresented: $showAbout) {
                AboutView()
            }
            .overlay(alignment: .bottomTrailing) {
                Button {
                    showCreateSheet = true
                } label: {
                    Image(systemName: "plus")
                        .font(.title2.bold())
                        .foregroundColor(.white)
                        .frame(width: 56, height: 56)
                        .background(AppColors.primary)
                        .clipShape(Circle())
                        .shadow(radius: 4)
                }
                .padding(24)
            }
        }
        .sheet(isPresented: $showCreateSheet) {
            CreateNoteSheet()
        }
        .onAppear {
            if let userID = appState.currentUser?.id {
                noteVM.startObserving(userID: userID)
            }
        }
        .onDisappear {
            noteVM.stopObserving()
        }
    }
}
