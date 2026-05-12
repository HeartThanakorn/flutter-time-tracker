# Flutter Time Tracker

A robust Flutter application designed to track time spent on various projects and tasks. This app helps users stay organized and provides insights into their productivity.

## 🚀 Features

- **Project Management**: Create and manage multiple projects.
- **Task Management**: Break down projects into specific tasks.
- **Time Entries**: Record time spent on each task with precision.
- **Data Persistence**: Uses `localstorage` and `shared_preferences` to keep your data safe.
- **State Management**: Built with the `provider` package for efficient state handling.
- **Internationalization**: Support for date and time formatting using the `intl` package.

## 🛠️ Project Structure

The project follows a clean architectural pattern:

- **`lib/models/`**: Data structures for Projects, Tasks, and Time Entries.
- **`lib/providers/`**: Business logic and state management using the Provider pattern.
- **`lib/screens/`**: UI implementation for Home, Project/Task details, and Time Entry management.

## 📦 Dependencies

- `provider`: State management.
- `localstorage`: Local data persistence.
- `intl`: Date and time formatting.
- `shared_preferences`: Storing user preferences.

## 🚀 Getting Started

To run this project locally, follow these steps:

1. **Clone the repository**:
   ```bash
   git clone https://github.com/HeartThanakorn/flutter-time-tracker.git
   ```
2. **Install dependencies**:
   ```bash
   flutter pub get
   ```
3. **Run the app**:
   ```bash
   flutter run
   ```

---

*This project is a work in progress.*
