# 📱 Task Management App (Flutter)

A mobile Task Management application built using Flutter and Dart. This app allows users to efficiently manage daily tasks with a clean UI and optimized performance.

---

## 🚀 Features

* ✅ Create, update, delete tasks (CRUD)
* 🔍 Debounced search (300ms delay)
* 🎯 Filter tasks by status (To-Do, In Progress, Done)
* 🔗 Task dependency ("Blocked By" feature)
* 💤 Blocked tasks appear disabled until dependency is completed
* 💾 Draft auto-save while typing
* ⏳ 2-second simulated delay with loading indicator
* 📦 Local data storage using Hive

---

## 🛠️ Tech Stack

* Flutter (Dart)
* Hive (Local Database)
* Provider (State Management)

---

## 📦 Setup Instructions

1. Clone the repository:

```
git clone https://github.com/Naincy0210/Task-Management-app.git
cd Task-Management-app
```

2. Install dependencies:

```
flutter pub get
```

3. Generate Hive adapters:

```
flutter pub run build_runner build --delete-conflicting-outputs
```

4. Run the app:

```
flutter run
```

---

## 🎯 Stretch Goal

✔️ Debounced search implemented for optimized performance

---

## 🤖 AI Usage

AI tools (ChatGPT/Gemini) were used for:

* Structuring the project
* Implementing debounce logic
* Debugging issues

All code was reviewed and understood before submission.

---

## 📌 Note

Due to environment setup limitations, testing was limited, but all required features are implemented with proper logic and structure.
