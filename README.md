# Recall — iOS Notes App

Recall is a fast, simple, and modern iOS notes application built with SwiftUI and Firebase. It follows the MVVM + Repository architectural pattern.

## Features

- **Authentication:** Secure login and registration using Firebase Auth.
- **Create Notes:** Quick and easy note creation with a dedicated title and body.
- **Edit & Save:** Seamlessly edit existing notes and save changes in real time.
- **Delete Notes:** Remove unwanted notes instantly.
- **View All Notes:** A clean, organized dashboard displaying all notes, sorted by newest first.
- **About Page:** A static screen providing details about the developers.

## Tech Stack

- **Platform:** iOS 15.0+
- **Language:** Swift 5.9
- **UI Framework:** SwiftUI
- **Architecture:** MVVM + Repository
- **Concurrency:** `async/await`, `@MainActor`
- **Backend:** Firebase (Authentication & Firestore)
- **Dependency Management:** Swift Package Manager (SPM)

## Architecture Overview

Recall utilizes a clean architecture to separate concerns, making the app scalable, testable, and easy to maintain.

- **Models:** Plain Swift structs representing data (`Note`, `RecallUser`).
- **Repositories:** Abstracted data access layers (`AuthRepository`, `NoteRepository`) that handle communication with Firebase.
- **ViewModels:** `@MainActor` classes (`AuthViewModel`, `NoteViewModel`) that manage state and business logic for the UI.
- **Views:** SwiftUI components that bind to ViewModels and react to state changes.
- **Dependency Injection:** Centralized DI container for injecting repositories into ViewModels.

## Setup Instructions

1. Clone the repository.
2. Open the project in Xcode 15.0 or later.
3. Configure your Firebase project and add the `GoogleService-Info.plist` file to the project root.
4. Ensure Swift Package Manager has resolved the Firebase dependencies.
5. Build and run the app on the iOS Simulator or a physical device running iOS 15.0+.
