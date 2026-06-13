# ExamSaathi 🚀

ExamSaathi is a comprehensive Flutter-based portal designed to guide Indian students through the complexities of government and competitive exams. The app provides a data-driven approach to exam preparation, form filling, and eligibility checking.

## ✨ Key Features

- **Government Exam Guide**: Detailed information about upcoming exams like UPSC, SSC, and GATE.
- **Eligibility Checker**: An intelligent engine that filters exams based on your age, qualification, stream, and category (with age relaxation logic).
- **Step-by-Step Form Filling**: Clear, visual timelines for each exam to ensure error-free application submissions.
- **AI Assistant**: A persistent AI chat interface to answer doubts instantly.
- **Document Validator**: Built-in tool (within AI Chat) to verify if your photos meet official guidelines.
- **High-Contrast UI**: A professional Royal Blue theme designed for accessibility and clarity.

## 🛠️ Tech Stack

- **Framework**: [Flutter](https://flutter.dev)
- **State Management**: [Provider](https://pub.dev/packages/provider)
- **Theming**: Material 3 with Google Fonts (Poppins & Inter)
- **Architecture**: Clean Architecture (Models, Repositories, Providers, Screens, Widgets)

## 📁 Project Structure

```
lib/
├── data/           # Mock data and constants
├── domain/         # Business logic (Eligibility Engine)
├── models/         # Data classes
├── providers/      # State management logic
├── repositories/   # Data fetching layer
├── screens/        # Main UI screens
├── theme/          # Design system (Colors, Text Styles)
└── widgets/        # Reusable UI components
```

## 🚀 Getting Started

1. Clone the repository.
2. Run `flutter pub get` to install dependencies.
3. Run `flutter run` to launch the app on your device or emulator.

---
*ExamSaathi AI can make mistakes. Always verify important dates with official notifications.*
