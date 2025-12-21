# Quick Task – Flutter Assignment Project

A modern Flutter application demonstrating clean architecture, state management with Bloc, local persistence, API integration, theming, and notifications.  
This project was built as part of a technical job assignment.

---

## 🚀 Features

- Task Management (Create, Edit, Delete, Complete)
- Local persistence using Hive
- Task reminders with local notifications
- News Feed powered by NewsAPI
- Pull-to-refresh news list
- News details screen with images and metadata
- Profile screen with theme toggle (Light / Dark)
- Clean Architecture (Data / Domain / Presentation)
- Bloc state management
- Environment-based configuration

---

## 🛠 Technology Stack

### Frontend
- **Flutter** (Material 3)
- **Dart**

### State Management
- **flutter_bloc (Bloc & Cubit)**

### Local Storage
- **Hive**

### Networking
- **http**
- **NewsAPI**

### Routing
- **go_router**

### Notifications & Permissions
- **flutter_local_notifications**
- **permission_handler**
- **android_intent_plus**

### Environment Configuration
- **flutter_dotenv**

---

## 📦 Installation & Setup

flutter pub get
Environment configuration

🔐 API Setup Instructions (NewsAPI)

Register at: https://newsapi.org

Generate an API key

Add the key to your .env file:

NEWS_API_KEY=your_api_key_here


The app fetches news using:

/v2/everything?q=tesla&sortBy=publishedAt

🗂 Project Structure Overview

lib/
├── app/
│   ├── app.dart
│   ├── router.dart
│
├── core/
│   ├── theme/
│   │   ├── app_theme.dart
│   │   └── theme_cubit.dart
│   ├── notifications/
│   │   ├── notification_service.dart
│   │   └── request_permission.dart
│
├── features/
│   ├── tasks/
│   │   ├── data/
│   │   ├── domain/
│   │   └── presentation/
│   │
│   ├── news/
│   │   ├── data/
│   │   ├── domain/
│   │   └── presentation/
│   │
│   └── profile/
│       ├── bloc/
│       └── presentation/
│
├── main.dart

Architecture

Data Layer: API calls, local storage models

Domain Layer: Entities & repositories

Presentation Layer: UI, Bloc/Cubit

👤 Author

Name: Md Imran Hossain
Role: Flutter Developer
Location: Bangladesh

Contact:

Email: imran.flutterdev@gmail.com
Mobile: +880515610592, +8801682252039

GitHub: https://github.com/imsifat1/quick_task

LinkedIn: https://www.linkedin.com/in/imran-sifat-102a9917a/