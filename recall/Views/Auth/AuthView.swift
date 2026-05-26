import SwiftUI

struct AuthView: View {
    @State private var selectedTab = 0

    var body: some View {
        VStack(spacing: 0) {
            Picker("", selection: $selectedTab) {
                Text("Login").tag(0)
                Text("Register").tag(1)
            }
            .pickerStyle(.segmented)
            .padding()

            if selectedTab == 0 {
                LoginView()
            } else {
                RegisterView()
            }

            Spacer()
        }
        .navigationTitle("Recall")
    }
}
