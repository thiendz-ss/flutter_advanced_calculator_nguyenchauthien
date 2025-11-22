Flutter Advanced Calculator

Student: Nguyễn Châu Thiên
Course: Mobile Programming — LAB 03
Project: Advanced Calculator (Basic + Scientific + Programmer)

📌 1. Project Description

This project is an advanced multi-mode calculator built with Flutter, supporting:

Basic mode (standard arithmetic)

Scientific mode (trigonometry, log, power, factorial, π, e, roots…)

Programmer mode (HEX, BIN, OCT, AND, OR, XOR, SHIFT…)

Custom expression parser

History saving

Memory operations

Font zooming (pinch gesture)

Swipe gestures (delete / open history)

Clean & scalable architecture (Provider state management)

This project is an upgrade of LAB 2 with multiple new features, improved UI, and structured codebase.

⭐ 2. Features
✔ Basic Calculator

+, −, ×, ÷

Percent

Sign toggle

Decimal input

✔ Scientific Calculator

sin, cos, tan (+ inverse)

log, ln

√, ∛, x², xʸ

Factorial

π, e

Automatic parentheses insertion

Degree / Radian mode

✔ Programmer Calculator

HEX, DEC, BIN, OCT conversions

Bitwise operations: AND, OR, XOR, NOT (~)

Bit shifting: <<, >>

✔ Other Features

Expression history (auto-save)

Memory: M+, M-, MR, MC

Long-press "C" to clear whole history

Pinch zoom to adjust result size

Swipe left (←) to delete 1 character

Swipe up to open history page

Theme-ready architecture

📸 3. Screenshots
<img width="666" height="1001" alt="image" src="https://github.com/user-attachments/assets/72efb554-cf76-48fb-b06e-c3fb9465d9c0" />
<img width="627" height="1020" alt="image" src="https://github.com/user-attachments/assets/144dbe7b-515e-4462-a655-ed846c5ab833" />
<img width="635" height="1020" alt="image" src="https://github.com/user-attachments/assets/2afab7c0-0a4e-403d-bc4f-e49b368d6cea" />
<img width="696" height="1022" alt="image" src="https://github.com/user-attachments/assets/04e66f50-9eeb-4765-a68e-a0b40725a6f2" />



🏛 4. Architecture Diagram


🛠 5. Setup Instructions
Requirements

Flutter SDK ≥ 3.0

Dart ≥ 3.0

Android Studio / VSCode

Install dependencies
flutter pub get

Run app
flutter run

Run on Chrome
flutter run -d chrome

🧪 6. Testing Instructions

Run unit tests:

flutter test


Tests included:

calculator_provider_test.dart

history_provider_test.dart

scientific_calculation_test.dart

settings_provider_test.dart

theme_provider_test.dart

You must take screenshot of your test results coverage.

🚧 7. Known Limitations

Programmer mode does not support negative binary operations

Expression parser cannot handle extremely nested parentheses

Flutter web gestures may behave differently than mobile

Some scientific functions depend on math_expressions behavior

🚀 8. Future Improvements

Dark/Light theme switching

Full custom expression parser engine

More scientific functions (mod, abs, hyperbolic)

Graphing support

Voice input

Widget mode (Android home widget)

📁 9. Project Structure (for GitHub)
README.md
screenshots/
docs/
   ARCHITECTURE.md
   TESTING.md
lib/
test/
pubspec.yaml
