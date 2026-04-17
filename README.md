# AI Study Assistant

A Flutter application that leverages AI to help students study more effectively. The app provides intelligent question generation, note-taking capabilities, and AI-powered study assistance.

## Features

- 📝 **Smart Note Taking**: Create and organize study notes with local database storage using Hive
- 🤖 **AI-Powered Questions**: Generate study questions from your notes using OpenAI API
- 💾 **Offline Support**: All notes are stored locally on your device
- 🎨 **Clean UI**: Modern Material 3 design with intuitive user interface
- 📱 **Cross-Platform**: Runs on iOS, Android, Windows, macOS, Linux, and Web
- 🔍 **Note Management**: Save, edit, delete, and search through your study notes
- ✅ **Study Sessions**: Track your study sessions and progress

## Tech Stack

- **Framework**: [Flutter 3.x](https://flutter.dev/) with Dart 3.11+
- **State Management**: [Provider](https://pub.dev/packages/provider)
- **Local Database**: [Hive](https://pub.dev/packages/hive) for offline data persistence
- **API Integration**: OpenAI API for AI-powered features
- **HTTP Client**: [http](https://pub.dev/packages/http) for API calls
- **Environment**: [flutter_dotenv](https://pub.dev/packages/flutter_dotenv) for configuration

## Project Structure

```
lib/
├── main.dart                 # App entry point
├── database/
│   ├── database_helper.dart  # Database utilities
│   └── note_database.dart    # Hive database initialization
├── models/
│   ├── note.dart            # Note model
│   ├── note.g.dart          # Generated code (Hive)
│   └── study_session.dart   # Study session model
├── providers/
│   └── notes_provider.dart  # State management for notes
├── screens/
│   ├── home_screen.dart     # Main home page
│   ├── notes_screen.dart    # Notes list view
│   ├── note_detail_screen.dart # Note details and editing
│   ├── ask_question_screen.dart # AI question generation
│   ├── saved_notes_screen.dart  # View saved notes
│   └── add_note_bottom_sheet.dart # Add note UI
└── services/
    ├── ai_service.dart      # OpenAI API integration
    └── study_service.dart   # Study-related utilities
```

## Prerequisites

Before running this project, make sure you have:

- Flutter SDK (3.11.3+) - [Install Flutter](https://flutter.dev/docs/get-started/install)
- Dart SDK (3.11.3+) - comes with Flutter
- OpenAI API Key - [Get API Key](https://platform.openai.com/api-keys)

## Getting Started

### 1. Clone the Repository

```bash
git clone https://github.com/Yashwin69/Ai-Study-App.git
cd ai_study_app
```

### 2. Install Dependencies

```bash
flutter pub get
```

### 3. Generate Hive Adapters

The project uses code generation for Hive models. Run the build runner:

```bash
flutter pub run build_runner build
```

### 4. Configure Environment Variables

Create a `.env` file in the project root and add your OpenAI API key:

```env
OPENAI_API_KEY=your_api_key_here
```

**Important**: Never commit your `.env` file with real API keys. It's included in `.gitignore`.

### 5. Run the App

For Android/iOS:
```bash
flutter run
```

For Web:
```bash
flutter run -d chrome
```

For Desktop (Windows/macOS/Linux):
```bash
flutter run -d windows
flutter run -d macos
flutter run -d linux
```

## Development

### Code Generation

When you modify model classes, regenerate Hive adapters:

```bash
flutter pub run build_runner build --delete-conflicting-outputs
```

### Running Tests

```bash
flutter test
```

### Code Analysis

```bash
flutter analyze
```

## Project Status

- ✅ Basic Flutter setup with Material 3
- ✅ Hive database integration for local storage
- ✅ Note CRUD operations
- ✅ AI service integration with OpenAI
- ✅ Provider state management
- 🚧 Advanced features in development

## Contributing

Contributions are welcome! Please feel free to submit a Pull Request.

1. Fork the repository
2. Create your feature branch (`git checkout -b feature/AmazingFeature`)
3. Commit your changes (`git commit -m 'Add some AmazingFeature'`)
4. Push to the branch (`git push origin feature/AmazingFeature`)
5. Open a Pull Request

## License

This project is licensed under the MIT License - see the LICENSE file for details.

## Support

For support, open an issue on the [GitHub repository](https://github.com/Yashwin69/Ai-Study-App/issues).

## Acknowledgments

- Flutter team for the amazing framework
- OpenAI for the powerful API
- Provider package for state management
- Hive for local data persistence
