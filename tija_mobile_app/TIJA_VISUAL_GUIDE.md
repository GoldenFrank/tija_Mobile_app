# Tija Financial App - Visual Structure

## App Architecture

```
lib/
├── main.dart                          # Entry point - uses MainNavigationScreen
├── firebase_options.dart
├── theme/
│   ├── app_colors.dart               # Color palette and constants
│   ├── app_theme.dart                # Material 3 theme configuration
│   └── ...
├── widgets/                           # Reusable UI components
│   ├── tija_text.dart                # Branded "Tija" text (T green, IJA black)
│   ├── balance_card.dart             # Balance display card
│   ├── spending_section.dart         # Monthly spending label & amount
│   ├── ai_banner.dart                # AI tips CTA banner
│   ├── pie_chart_placeholder.dart    # Chart placeholder with legend
│   ├── goal_card.dart                # Goal progress card
│   ├── insight_card.dart             # Insight message card
│   └── index.dart                    # Barrel exports
├── screens/                           # Main screen components
│   ├── home_screen.dart              # Dashboard (Balance, Spending, Banner, Chart)
│   ├── spending_analysis_screen.dart # Charts & Insights
│   ├── goals_screen.dart             # Financial goals management
│   ├── profile_screen.dart           # User profile & settings
│   ├── main_navigation_screen.dart   # Bottom nav controller
│   └── index.dart                    # Barrel exports
├── features/
│   ├── auth/
│   ├── splash/
│   └── ...
├── core/
│   ├── init/
│   ├── providers/
│   └── ...
```

## Screen Layouts

### 1. Home Screen
```
┌─────────────────────────────┐
│ Tija              🔔        │  (App title + Notification icon)
├─────────────────────────────┤
│  Total Balance              │
│  KES 120,450                │  (Balance Card)
├─────────────────────────────┤
│ Monthly Spending  KES 45,230│  (Spending Section)
├─────────────────────────────┤
│ 🎯 Get AI Financial Tips    │  (AI Banner - Blue gradient)
│    Personalized for you     │
├─────────────────────────────┤
│ Recent Transactions         │
│  ┌─────────────────────┐    │
│  │    Pie Chart        │    │  (Chart Placeholder)
│  │  Food  Trans  Ent   │    │
│  │  35%   25%   20%    │    │
│  └─────────────────────┘    │
└─────────────────────────────┘
 Home │ Analysis │ Goals │ Profile
```

### 2. Spending Analysis Screen
```
┌─────────────────────────────┐
│ Spending Analysis           │  (Header)
├─────────────────────────────┤
│ Monthly Spending Trends     │
│  ┌─────────────────────┐    │
│  │   Bar Chart (6mo)   │    │
│  │  ▓ ▓ ▓▓ ▓ ▓▓ ▓      │
│  └─────────────────────┘    │
├─────────────────────────────┤
│ Spending Categories         │
│  ┌─────────────────────┐    │
│  │    Pie Chart        │    │
│  │   Food Trans Ent    │    │
│  │   35%  25%   20%    │    │
│  └─────────────────────┘    │
├─────────────────────────────┤
│ Insights                    │
│ 📈 You spend more on food   │
│ ℹ️  Transport up 15%        │
│ 💡 Reduce entertainment     │
└─────────────────────────────┘
```

### 3. Goals Screen
```
┌─────────────────────────────┐
│ Your Financial Goals        │  (Header)
├─────────────────────────────┤
│ Vacation Fund      65%      │
│ KES 500,000                 │
│ ████████░░ Progress         │
│ Save 5,000/mo (16 months)   │
├─────────────────────────────┤
│ Investment Fund    40%      │
│ KES 1,000,000               │
│ ████░░░░░░ Progress         │
│ Increase by 2,000/mo faster │
├─────────────────────────────┤
│ Emergency Fund     85%      │
│ KES 200,000                 │
│ ████████░░ Progress         │
│ Almost there! 30k more      │
├─────────────────────────────┤
│ + Add New Goal              │  (Button)
└─────────────────────────────┘
```

### 4. Profile Screen
```
┌─────────────────────────────┐
│ Profile                     │  (Header)
├─────────────────────────────┤
│           FK                │  (Avatar)
│   Francis Kihiko Kamau      │
├─────────────────────────────┤
│ ✉️  Email                   │
│     francis.kamau@...       │
│ 💼 Account Type             │
│     Premium Member          │
│ 📱 Phone Number             │
│     +254 700 123 456        │
│ 📍 Location                 │
│     Nairobi, Kenya          │
├─────────────────────────────┤
│ Settings                    │
│ 🔔 Notifications      →     │
│ 🔐 Security           →     │
│ 🌍 Language & Region  →     │
├─────────────────────────────┤
│ Logout (Outline Button)     │
└─────────────────────────────┘
```

## Bottom Navigation
```
🏠 Home │ 📊 Analysis │ 🚩 Goals │ 👤 Profile
```

## Color Usage

### Primary Color Scheme
- **Tija Green (#2ECC71)**: 
  - "T" in Tija text
  - Buttons and CTAs
  - Progress indicators
  - Icons and accents
  
- **Tija Black (#000000)**:
  - "IJA" in Tija text
  - Primary text
  - Headings
  
- **Accent Blue (#1E90FF)**:
  - AI Banner background
  - Secondary CTAs
  
### Supporting Colors
- **Background**: #F5F6FA (light neutral)
- **Cards**: #FFFFFF (white)
- **Text Secondary**: #666666
- **Text Tertiary**: #999999
- **Category Colors**:
  - Food: #FF6B6B (Red)
  - Transport: #4ECDC4 (Teal)
  - Entertainment: #FFE66D (Yellow)
  - Utilities: #95E1D3 (Mint)
  - Other: #9B59B6 (Purple)

## Responsive Design
- Optimized for mobile-first design
- Screen padding: 24px horizontal
- Card spacing: 12-24px between elements
- Flexible layouts for different screen sizes

---

## Widget Hierarchy

### Reusable Components Used
- `TijaText` - Branded app title
- `BalanceCard` - Money display
- `SpendingSection` - Label + amount pairs
- `AIBanner` - CTA banner with gradient
- `PieChartPlaceholder` - Visual data representation
- `GoalCard` - Goal progress tracking
- `InsightCard` - Informational message
- `Card` (Material 3) - Base container component

---

**Design Status**: ✅ Complete - Following all specifications

