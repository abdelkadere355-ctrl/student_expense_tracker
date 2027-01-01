# Student Expense Tracker

## Team
- اسلام عبدالقادر عبدالله عجمي - 231438
- مختار علي محمد علي - 230322
- كريم احمد قرني علي - 230243

## Run
Windows: double-click setup.bat (phone or emulator connected). Or run manually:
1. Open a terminal inside this folder.
2. `flutter create --platforms=android .`  (adds the android folder, keeps lib/)
3. `flutter pub get`
4. `flutter run`

## Structure
- lib/main.dart: app entry
- lib/theme: colors and theme
- lib/models: Expense, Category
- lib/screens: HomeScreen (state and list)
- lib/widgets: summary card, list tile, add sheet, empty state

Note: data is kept in memory and is cleared when the app closes.
