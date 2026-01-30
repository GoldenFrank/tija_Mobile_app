# Tija Financial App - Developer Quick Reference

## Quick Start

### Running the App
```bash
flutter pub get
flutter run
```

### File Locations

| Component | Location |
|-----------|----------|
| **Theme** | `lib/theme/` |
| **Widgets** | `lib/widgets/` |
| **Screens** | `lib/screens/` |
| **Colors** | `lib/theme/app_colors.dart` |
| **Styles** | `lib/theme/app_theme.dart` |
| **Main App** | `lib/main.dart` |

---

## Theme Usage

### Colors
```dart
import 'package:flutter_pro_test/theme/app_colors.dart';

AppColors.tijaGreen        // #2ECC71 - Primary green
AppColors.tijaBlack        // #000000 - Primary black
AppColors.accentBlue       // #1E90FF - Accent blue
AppColors.backgroundLight  // #F5F6FA - Background
AppColors.white            // #FFFFFF - White
```

### Text Styles
```dart
Theme.of(context).textTheme.headlineLarge    // Large titles
Theme.of(context).textTheme.titleMedium      // Section headers
Theme.of(context).textTheme.bodyMedium       // Body text
Theme.of(context).textTheme.labelLarge       // Button text
```

### Buttons
```dart
ElevatedButton(
  onPressed: () {},
  child: const Text('Click Me'),
)

OutlinedButton(
  onPressed: () {},
  child: const Text('Outline Button'),
)
```

---

## Widget Components

### TijaText - Branded Title
```dart
import 'package:flutter_pro_test/widgets/tija_text.dart';

TijaText(fontSize: 24, fontWeight: FontWeight.w600)
// Renders: T (green) + ija (black)
```

### BalanceCard - Money Display
```dart
import 'package:flutter_pro_test/widgets/balance_card.dart';

BalanceCard(
  label: 'Total Balance',
  amount: '120,450',
  currency: 'KES',
)
```

### SpendingSection - Amount Pair
```dart
import 'package:flutter_pro_test/widgets/spending_section.dart';

SpendingSection(
  label: 'Monthly Spending',
  amount: 'KES 45,230',
)
```

### AIBanner - CTA Banner
```dart
import 'package:flutter_pro_test/widgets/ai_banner.dart';

AIBanner(
  onTap: () {
    // Handle tap
  },
)
```

### PieChartPlaceholder - Chart
```dart
import 'package:flutter_pro_test/widgets/pie_chart_placeholder.dart';

PieChartPlaceholder(
  title: 'Recent Transactions',
)
```

### GoalCard - Goal Progress
```dart
import 'package:flutter_pro_test/widgets/goal_card.dart';

GoalCard(
  goalName: 'Vacation Fund',
  targetAmount: '500,000',
  currency: 'KES',
  progressPercentage: 0.65,
  insight: 'Save 5,000/month to reach in 16 months',
)
```

### InsightCard - Info Message
```dart
import 'package:flutter_pro_test/widgets/insight_card.dart';

InsightCard(
  icon: Icons.trending_up,
  text: 'You spend more on food compared to last month',
)
```

---

## Screen Components

### Home Screen
```dart
import 'package:flutter_pro_test/screens/home_screen.dart';

const HomeScreen()
```

### Spending Analysis Screen
```dart
import 'package:flutter_pro_test/screens/spending_analysis_screen.dart';

const SpendingAnalysisScreen()
```

### Goals Screen
```dart
import 'package:flutter_pro_test/screens/goals_screen.dart';

const GoalsScreen()
```

### Profile Screen
```dart
import 'package:flutter_pro_test/screens/profile_screen.dart';

const ProfileScreen()
```

### Main Navigation
```dart
import 'package:flutter_pro_test/screens/main_navigation_screen.dart';

const MainNavigationScreen()
```

---

## Common Patterns

### Adding a New Widget
1. Create file in `lib/widgets/`
2. Use Material 3 components
3. Reference colors from `AppColors`
4. Reference styles from `Theme.of(context).textTheme`
5. Add to `lib/widgets/index.dart`

### Creating a New Screen
1. Create file in `lib/screens/`
2. Use `Scaffold` with `AppBar`
3. Use consistent padding (24px horizontal)
4. Make scrollable with `SingleChildScrollView`
5. Import and use reusable widgets
6. Add to navigation if needed

### Using Colors
```dart
Container(
  color: AppColors.tijaGreen,
  child: Text(
    'Text',
    style: TextStyle(color: AppColors.tijaBlack),
  ),
)
```

### Using Text Styles
```dart
Text(
  'Heading',
  style: Theme.of(context).textTheme.titleMedium?.copyWith(
    fontWeight: FontWeight.w600,
    color: AppColors.tijaGreen,
  ),
)
```

---

## Navigation Structure

The app uses bottom tab navigation with 4 screens:

```
MainNavigationScreen
├── Index 0: HomeScreen (🏠)
├── Index 1: SpendingAnalysisScreen (📊)
├── Index 2: GoalsScreen (🚩)
└── Index 3: ProfileScreen (👤)
```

The main entry point integrates with existing Firebase auth flow:
- Checks if user is logged in
- If yes → MainNavigationScreen
- If no → LoginScreen (existing)

---

## Important Notes

### Branding Rule ⭐
**ALWAYS** use `TijaText` widget for app title to ensure proper branding:
- "T" appears in green (#2ECC71)
- "IJA" appears in black (#000000)
- Never merge the colors

### Design Consistency
- Use 24px horizontal padding on screens
- Use 12px cards border radius
- Maintain spacing hierarchy: 8px, 12px, 16px, 24px
- All Material 3 components for consistency

### No Backend Logic
- This is **UI only**
- All data is mocked/placeholder
- No API calls included
- No state persistence
- Use actual services in production

---

## Extending the App

### Adding Real Charts
Replace `PieChartPlaceholder` with actual chart libraries:
```dart
// Install: fl_chart or charts
// Then replace placeholder implementations
```

### Adding State Management
The app is ready for integration with:
- `flutter_riverpod` (already in pubspec)
- `provider`
- `bloc`
- `getx`

### Adding Persistence
Add data persistence with:
- `sqflite` for local database
- `hive` for key-value storage
- `shared_preferences` for simple prefs

### Adding Backend
Connect to backend APIs:
- Use `dio` (already in pubspec)
- Create service classes in `core/services/`
- Update providers to fetch real data

---

## Troubleshooting

### Fonts not loading?
- Ensure Inter font files are in `fonts/` directory
- Check `pubspec.yaml` has correct font declarations
- Run `flutter pub get` and rebuild

### Colors not right?
- Check `app_colors.dart` for correct hex values
- Ensure using `AppColors.*` constants
- Verify theme is applied in main.dart

### Navigation not working?
- Check `MainNavigationScreen` is the home screen
- Verify all screen imports are correct
- Check bottom nav tab indices

---

## Version Info

- **Flutter SDK**: ^3.10.4
- **Dart**: ^3.10.4
- **Material Design**: Material 3
- **Design System**: Custom Tija theme

---

**Last Updated**: January 2025

