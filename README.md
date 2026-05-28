# 🟩 Wordle - Flutter Web

A Wordle clone built entirely with Flutter for the web. Guess the hidden word in 6 attempts, with color-coded feedback after each guess.

## 🎮 Play Now

👉 **[Play the game here](https://gabrieleromano98.github.io/Wordle/)**

## 📖 How to Play

1. Select a language from the start screen
2. Type a 5-letter word using your keyboard or the on-screen keyboard
3. Press Enter to submit your guess
4. After each guess, the letters change color:
   - ⚫ **Grey** → The letter is not in the word
   - 🟡 **Yellow** → The letter is in the word but in the wrong position
   - 🟢 **Green** → The letter is in the correct position
5. You have **6 attempts** to guess the word

## ✨ Features

- **Multi-language support** — Play in English, Spanish, Italian, or French
- **On-screen keyboard** — Fully interactive with hover and tap feedback
- **Color-coded keyboard** — Letters you've guessed are highlighted (green for correct, grey for wrong)
- **Hint system** — Click the 💡 icon to reveal a letter from the solution
- **Word validation** — Guesses are validated against a dictionary API
- **Responsive design** — Works on desktop and mobile browsers
- **Animated transitions** — Letter colors change gradually with smooth animations
- **Help dialog** — In-app instructions for new players

## 🛠️ Tech Stack

- **Flutter** (web-only)
- **Dart**
- **REST APIs** for word generation and validation
- **GitHub Actions** for CI/CD
- **GitHub Pages** for hosting

## 🚀 Development

### Prerequisites

- Flutter SDK (stable channel)

### Run locally

```bash
flutter pub get
flutter run -d chrome
```

### Build for production

```bash
flutter build web --release
```

## 📁 Project Structure

```
lib/
├── main.dart          # App entry point, navigation, game initialization
├── game_page.dart     # Game logic, state management, API calls
├── yellow_box.dart    # Keyboard widget with interactive keys
├── words_row.dart     # Word grid display with animated colors
├── start_game.dart    # Language selection and game start screen
├── end_game.dart      # Win/loss screen with restart option
├── top_bar.dart       # App bar with help and hint buttons
└── components/
    └── wait_button.dart  # Async button with loading indicator
```

## 📄 License

This project is for educational and personal use.

This project is now configured as a web-only Flutter application. All native and desktop platform files have been removed.
