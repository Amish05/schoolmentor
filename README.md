# School Mentor

School Mentor is a cross-platform Flutter application for schools, supporting role-based access for principals and teachers.

## Features

- Principal and teacher dashboards
- Student attendance and leave management
- Homework and syllabus management
- Timetable and calendar views
- Notices and announcements
- Exams, quizzes, and results
- In-app meetings and chat
- Branch and fee management

## Requirements

- Flutter SDK
- Dart SDK
- Android Studio, Xcode, or another supported target environment

## Getting Started

1. Clone the repository:

   ```bash
   git clone https://github.com/Amish05/schoolmentor.git
   cd schoolmentor
   ```

2. Install dependencies:

   ```bash
   flutter pub get
   ```

3. Configure the API base URL:

   ```bash
   flutter run --dart-define=API_BASE_URL=<your-api-base-url>
   ```

   The API base URL must include the protocol, for example `https://api.example.com`.

4. Run the app:

   ```bash
   flutter run
   ```

## Platform Setup

The application contains Android, iOS, web, Windows, macOS, and Linux projects. Platform-specific permissions and signing settings may be required before building.

For Android, update the package configuration and required permissions as needed. For iOS, configure signing and capabilities in Xcode.

## Tests

Run the Flutter test suite with:

```bash
flutter test
```
