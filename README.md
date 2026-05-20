# Task Explorer
Task Explorer is an iOS application built using UIKit with MVVM + Coordinator architecture and fully programmatic UIKit.
The app fetches task data from API, displays task list, shows task detail, and allows updating task completion state.

---

# Features
- Fetch task list from API
- Display task list using UITableView
- Task detail screen
- Toggle task completion status
- MVVM Architecture
- Coordinator Navigation
- Programmatic UI (UIKIT)
- Unit Testing
- Mocked Networking

---

# Architecture
This project uses:

- MVVM (Model View ViewModel)
- Coordinator Pattern
- Dependency Injection
- Protocol Oriented Networking

Project structure:
TaskExplorer
│
├── App
│   ├── AppDelegate
│   ├── SceneDelegate
│   └── AppCoordinator
│
├── Core
│   ├── Network
│   └── DesignSystem
│
├── Feature
│   ├── TaskList
│   └── TaskDetail
│
├── Resources
│
└── TaskExplorerTests

--

# AI Usage Report
- Use AI for generate model
- USe AI for generate dummy data
- Use AI to make logic for unit testing
