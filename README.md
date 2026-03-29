Hydraulic Head Loss Calculator – Full Info Note

Description:
A Flutter app to calculate head loss in pipes using the Darcy-Weisbach and Hazen-Williams formulas. Designed for engineers and students, with a modern Material 3 UI and cross-platform support (Windows, Android, Web).

Features
Darcy-Weisbach head loss calculation
Hazen-Williams head loss calculation
Pipe database: PVC, Steel, PEHD
Automatic calculation of velocity, Reynolds number, and friction factor
Modern, professional Flutter Material 3 interface
Cross-platform: Windows, Android, Web
Screenshots
Darcy Screen – shows calculation of head loss using Darcy-Weisbach
Hazen Screen – shows calculation using Hazen-Williams

Store screenshots in assets/screenshots/ if you want them displayed in GitHub README.

Installation & Setup
Clone repository:
git clone https://github.com/username/headloss_flutter.git
Open project folder:
cd headloss_flutter
Get Flutter dependencies:
flutter pub get
Run the app:
Windows:
flutter run -d windows
Android:
flutter run -d android
Usage Instructions
Select a pipe type (PVC, Steel, PEHD).
Enter Flow rate (Q), Pipe diameter (D), and Pipe length (L).
Click Calculate to see Head Loss.
Switch between Darcy and Hazen using the bottom navigation bar.
Project Structure
lib/
 ├── main.dart                     # Entry point
 ├── models/pipe.dart              # Pipe data & database
 ├── services/calculation_service.dart  # All hydraulic formulas
 ├── screens/
 │    ├── main_navigation.dart     # Bottom navigation
 │    ├── darcy_screen.dart        # Darcy-Weisbach UI
 │    └── hazen_screen.dart        # Hazen-Williams UI
 └── widgets/input_field.dart      # Reusable input field widget
GitHub Setup Tips
Create a .gitignore in the root folder to exclude temporary files:
# Flutter/Dart
.dart_tool/
.buildlog/
.packages
.pub-cache/
.idea/
.vscode/
build/
.flutter-plugins
.flutter-plugins-dependencies
*.iml
*.lock
*.log
Add a README.md for project documentation.
Push your project to GitHub and commit regularly:
git add .
git commit -m "Initial commit"
git push -u origin main
License
MIT License – free to use, modify, and share.
