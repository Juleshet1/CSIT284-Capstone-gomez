# Book Borrowing Tracker

A Flutter and Firebase application for managing and monitoring the borrowing and returning of library books.

## Project Overview

**Problem:** Small libraries and school book rooms often track borrowed books on paper or in spreadsheets. This makes it hard to know which books are available, who has them, and when they are due.

**Intended users:** Library staff and administrators who manage a book collection.

**Purpose:** The Book Borrowing Tracker gives staff one place to browse the collection, search for titles, borrow and return books with a single tap, and see live availability statistics.

## Project Objectives

1. Provide a secure login so only authorized staff can use the system.
2. Display the full book collection with real-time availability status.
3. Allow staff to search books by title or author.
4. Allow staff to borrow a book (with an automatically assigned due date) and return it.
5. Show a dashboard summarizing total, available, and borrowed books.
6. Keep a borrowing history of borrow and return actions.
7. Provide a responsive interface that works on phones and wide screens.

## Student Information

| | |
|---|---|
| **Full Name** | Jules Francis D. Gomez |
| **Course** | [Your course, e.g. BSIT / BSCS] — CSIT284 Capstone |
| **Year and Section** | [e.g. 3rd Year – Section A] |
| **Workstation** | 31 |

## Features

- **User Authentication** – login form with input validation and error feedback
- **Dashboard** – live counts of total, available, and borrowed books
- **Book Management** – browse the collection with status badges and due dates
- **Search** – filter books by title or author as you type
- **Borrow and Return** – one-tap actions that update Firestore instantly
- **Borrowing History** – list of borrow and return actions with dates
- **Real-time Sync** – Firestore streams keep every screen up to date
- **Responsive Layout** – bottom navigation bar on phones, navigation rail on wide screens
- **Error Handling** – snackbar messages for success and failure, and an empty-state message when no books match

## Technologies Used

| Category | Technology |
|---|---|
| Language | Dart |
| Framework | Flutter (Material 3) |
| Database | Cloud Firestore (Firebase) |
| Backend services | Firebase Core |
| Platforms | Web (primary), Android, iOS, Windows, macOS, Linux |
| Testing | flutter_test |
| Version control | Git, GitHub |

## Software Design

### Architecture

The project uses a layered architecture that separates the data model, the data-access services, and the user interface.

```mermaid
flowchart TD
    UI["Screens (UI)<br/>Login · Home · Books · History"] --> SVC["Services<br/>AuthService · FirestoreService"]
    UI --> MOD["Models<br/>Book · BorrowRecord"]
    SVC --> MOD
    SVC --> FB[("Cloud Firestore")]
    THEME["Theme and Widgets<br/>AppTheme · ContentWidth"] --> UI
```

### Folder Structure

```
capstone_gomez/lib/
├── main.dart                 # App entry, AuthGate, navigation shell
├── firebase_options.dart     # Generated Firebase configuration
├── models/                   # Book, BorrowRecord
├── services/                 # AuthService, FirestoreService
├── screens/                  # login, home, books, history
├── theme/                    # AppTheme, colors
├── widgets/                  # Reusable widgets (ContentWidth)
└── data/                     # Sample data and Firestore seeding
```

### Entity Relationship Diagram

```mermaid
erDiagram
    BOOK {
        string id PK
        string title
        string author
        string category
        boolean isAvailable
        timestamp dueDate
    }
    BORROW_RECORD {
        string bookTitle
        string action
        datetime date
    }
    BOOK ||--o{ BORROW_RECORD : "generates"
```

### Design Patterns and OOP Principles

- **Singleton** – `AuthService` has a single shared instance so login state is consistent everywhere.
- **Observer** – `AuthService.isLoggedIn` is a `ValueNotifier`; `AuthGate` rebuilds automatically to show the login screen or main app.
- **Reactive streams** – `FirestoreService.getBooks()` returns a `Stream<List<Book>>`, and screens use `StreamBuilder` so the UI updates in real time.
- **Encapsulation** – the UI never talks to Firestore directly; all database operations go through `FirestoreService`.
- **Separation of concerns** – models, services, and screens each have one responsibility.
- **Composition** – screens are built from small reusable widgets (`_BookCard`, `_StatusPill`, `ContentWidth`).

## Installation and Setup Instructions

**Prerequisites:** [Flutter SDK](https://docs.flutter.dev/get-started/install) (Dart ^3.12), Git, and Chrome (for web).

1. **Clone the repository**
   ```bash
   git clone https://github.com/<your-username>/CSIT284-Capstone-gomez.git
   cd CSIT284-Capstone-gomez/capstone_gomez
   ```
2. **Configure the database** – the repo already includes `lib/firebase_options.dart` for the project database. To use your own Firebase project, follow [docs/database.md](docs/database.md). Sample books are inserted automatically if the `books` collection is empty.
3. **Install dependencies**
   ```bash
   flutter pub get
   ```
4. **Run the application**
   ```bash
   flutter run -d chrome
   ```
5. **Log in with the demo account**

   | Email | Password |
   |---|---|
   | `admin@library.com` | `admin123` |

6. **(Optional) Run the tests**
   ```bash
   flutter test
   ```

## Screenshots

| Login | Dashboard |
|---|---|
| ![Login](docs/screenshots/login.png) | ![Dashboard](docs/screenshots/home.png) |

| Books and Search | Borrow / Return |
|---|---|
| ![Books](docs/screenshots/books.png) | ![Borrow](docs/screenshots/borrow.png) |

| Borrowing History | Login Validation |
|---|---|
| ![History](docs/screenshots/history.png) | ![Validation](docs/screenshots/validation.png) |

## Known Limitations

- Login uses a single hard-coded demo account; Firebase Authentication is not yet integrated, and there are no user roles.
- Borrowing history is stored in memory only, so it resets when the app is restarted. Book availability and due dates are persisted in Firestore.
- Borrow actions are not tied to a specific borrower or member account.
- Firestore security rules are in development mode, which is suitable for a demo but not for production.
- Books cannot yet be added, edited, or deleted from the user interface (the service method exists, but there is no screen for it).

## Future Improvements

- Integrate Firebase Authentication with admin and member roles.
- Save borrowing history to a Firestore `borrow_records` collection.
- Add screens to add, edit, and delete books.
- Track the borrower for each transaction.
- Overdue detection with reminders and notifications.
- Reports and analytics (most borrowed books, overdue list).
- Stricter Firestore security rules and automated integration tests.
