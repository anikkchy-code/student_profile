# Student Profile Card App

A responsive Flutter application that displays an interactive student profile card. This project fulfills specific UI/UX engineering requirements, implementing dynamic scaling, shimmer loading state animations, custom overlay dialogs, and instant contextual feedback interfaces.

## 📱 Features

* **Responsive Design**: Utilizes `flutter_screenutil` to dynamically scale UI layout bounds, component sizes, padding, and text styling fluidly across multiple mobile screen variations.
* **Shimmer Loading State**: Simulates asynchronous data loading constraints on launch via the `shimmer` package, displaying content skeletons before rendering real data profiles.
* **Badged Avatar Setup**: Merges avatar visuals seamlessly by nesting a contextual "New" status label atop the core profile asset.
* **Custom Informational Overlays**: Triggers an immersive modal details dialog containing contextual system indicators, operational keys, and precise alignment margins.
* **Contextual Feedback Banner**: Leverages decoupled notification controllers to deploy targeted operational status acknowledgments instantly.

## 🛠️ Built With

* [Flutter](https://flutter.dev) - Cross-platform UI toolkit.
* [flutter_screenutil](https://pub.dev) - Sizing adaptation utility.
* [shimmer](https://pub.dev) - Content placeholder loading loop animations.

## 📂 Project Structure

```text
lib/
├── main.dart                      # App entry point & responsive baseline setup
├── constants/
│   └── student_data.dart          # Local mockup student string data models
├── screens/
│   └── student_profile_screen.dart # Screen state controller managing workflow stages
└── widgets/
    ├── custom_native_shimmer.dart # UI loading placeholder using shimmer loop bindings
    ├── details_dialog.dart        # Custom information modal profile overlay
    ├── profile_card.dart          # Primary card rendering container layout template
    └── success_snackbar.dart      # Decoupled confirmation notification snackbar 
```

## 🚀 Getting Started

### Prerequisites

Ensure you have the Flutter SDK installed on your system environment.
* [Flutter SDK Installation Guide](https://flutter.dev)

### Installation

1. Clone the project repository:
   ```bash
   git clone https://github.com
   ```

2. Navigate into the project root directory:
   ```bash
   cd YOUR_REPOSITORY_NAME
   ```

3. Fetch application package dependencies:
   ```bash
   flutter pub get
   ```

4. Launch the application locally on an active device or emulator environment:
   ```bash
   flutter run
   ```
