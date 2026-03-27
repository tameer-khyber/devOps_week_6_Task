# Task Management App (Task 6 Refactoring)

This is a comprehensive To-Do List application built with Flutter that demonstrates the transition from local state management (`setState`) to a robust, reactive state management architecture using the **Provider** package.

## 🚀 Features
- **Add Tasks**: Quickly create new tasks and instantly see them in the list.
- **Toggle Completion**: Mark tasks as complete or incomplete with a smooth strikethrough text animation and color transition.
- **Delete Tasks**: Remove tasks you no longer need.
- **Persistent Storage**: All tasks are saved locally, ensuring you don't lose data when the app restarts.

## 🛠️ Technologies & Architecture
- **Framework**: Flutter
- **State Management**: `provider` package (specifically `ChangeNotifierProvider` and `Consumer`)
- **Persistence**: Local storage service integration (saving tasks across sessions).

## 🔄 Changes: From `setState` to `Provider`
Initially, the app relied on `setState` directly in the `HomeScreen` to manage the list of tasks. The app was refactored in the following ways to be more scalable:
1. **Created `TaskProvider`**: 
   - A dedicated class extending `ChangeNotifier` was created to hold the core business logic (adding, toggling, deleting, and loading tasks).
2. **Simplified `HomeScreen`**:
   - Pulled out `_tasks` array, storage methods, and list modifications from the UI entirely.
   - Operations like `_addTask` now read from context: `context.read<TaskProvider>().addTask(...)`.
3. **Reactive the UI**:
   - The root of the application (`TaskApp`) was wrapped with a `ChangeNotifierProvider`.
   - The `ListView` displaying tasks was wrapped in a `Consumer<TaskProvider>`, meaning only the core list widget rebuilds when tasks are updated instead of the entire screen.

## ✨ UI/UX Enhancements
To improve user experience, engaging and smooth implicit animations were added:
- **Slide & Fade In**: When tasks are rendered, a `TweenAnimationBuilder` gently slides them up from the bottom while fading their opacity in.
- **Responsive Animations**: Used `AnimatedContainer` in `TaskTile` so the tile's shadow and background react elegantly visually when marked complete.
- **Text Animations**: Leveraged `AnimatedDefaultTextStyle` to smoothly strike out the task title and fade its color when completed.

## 🏃 Getting Started
1. Run `flutter pub get` to install the `provider` dependency.
2. Run the application via `flutter run`.
