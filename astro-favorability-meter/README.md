# Astro Favorability Meter

## Overview
Astro Favorability Meter is a mobile application designed to provide users with a one-tap astrology-based favorability meter. The app calculates and displays the favorability score based on various astrological factors, allowing users to understand their current astrological alignment.

## Features
- **Favorability Meter**: A circular gauge that visually represents the favorability score.
- **Detailed Breakdown**: View detailed information about the favorability score based on astrological factors such as Moon, Jupiter, Saturn, Running Dasha, and Day Lord.
- **History Tracking**: Users can view their past favorability results along with corresponding astrological details.
- **Animations**: Engaging animations for the meter filling and planet rotation effects enhance user experience.
- **User Data Management**: Store and manage user birth details and preferences for personalized results.

## Project Structure
```
astro-favorability-meter
├── lib
│   ├── main.dart
│   ├── screens
│   │   ├── home_screen.dart
│   │   ├── favorability_screen.dart
│   │   └── history_screen.dart
│   ├── widgets
│   │   ├── favorability_meter.dart
│   │   ├── animation_widget.dart
│   │   └── custom_button.dart
│   ├── services
│   │   ├── astrology_service.dart
│   │   └── storage_service.dart
│   ├── models
│   │   ├── favorability_result.dart
│   │   └── user_data.dart
│   └── utils
│       ├── constants.dart
│       └── helpers.dart
├── test
│   └── widget_test.dart
├── android
├── ios
├── pubspec.yaml
└── README.md
```

## Getting Started
To run the Astro Favorability Meter app, follow these steps:

1. **Clone the repository**:
   ```
   git clone https://github.com/yourusername/astro-favorability-meter.git
   ```

2. **Navigate to the project directory**:
   ```
   cd astro-favorability-meter
   ```

3. **Install dependencies**:
   ```
   flutter pub get
   ```

4. **Run the app**:
   ```
   flutter run
   ```

## Contributing
Contributions are welcome! If you have suggestions for improvements or new features, please open an issue or submit a pull request.

## License
This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.