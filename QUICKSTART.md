# Quick Start Guide

## 5-Minute Setup

### 1. Install Flutter
Download and install from [flutter.dev](https://flutter.dev/docs/get-started/install)

### 2. Clone/Navigate to Project
```bash
cd insurance_claim_app
```

### 3. Get Dependencies
```bash
flutter pub get
```

### 4. Run the App
```bash
flutter run -d web
```

## Using the Application

### Creating a Claim
1. Click the **+** button in the bottom-right corner
2. Enter the patient name
3. Click **Create Claim** - it will be created with Draft status
4. Navigate back to the dashboard

### Managing Bills
1. Click on any claim from the dashboard
2. Scroll to the Bills section
3. Click **Add Bill** to add a new bill
4. Enter:
   - Bill description (e.g., "Surgery")
   - Amount
   - Date (use the date picker)
5. Click **Add Bill**

### Updating Financials
1. Click on a claim
2. Scroll to "Update Payments" section
3. Enter:
   - **Advances**: Money paid in advance
   - **Settlements**: Money already settled
4. Click the respective update button

### Changing Status
1. Click on a claim
2. Scroll to "Change Status" section
3. Available status changes are shown based on current status
4. Click the status change button

### Understanding the Workflow
```
Draft (New claim) 
  ↓
Submitted (Ready for review)
  ├→ Approved ✓
  │   ↓
  │   Partially Settled (Some amount paid)
  │
  └→ Rejected ✗ (No further changes)
```

## Key Features

### Dashboard
- **Empty State**: Message when no claims exist
- **Claim Cards**: Shows patient name, claim ID, status, total amount, and pending amount
- **Quick Access**: Click any claim to view full details

### Claim Details
- Complete claim information
- Financial summary with automatic calculations
- Bill management (add, edit, delete)
- Payment tracking (advances and settlements)
- Status management with strict workflow

### Automatic Calculations
```
Total Bill Amount = Sum of all bills
Pending Amount = Total Bills - Advances - Settlements
```

## Colors & Status

| Status | Color | Meaning |
|--------|-------|---------|
| Draft | Gray | Initial state, not submitted |
| Submitted | Blue | Awaiting review |
| Approved | Green | Claim approved |
| Rejected | Red | Claim rejected |
| Partially Settled | Orange | Partial payment made |

## Mobile Support

The app is built for Flutter Web but can also run on:
- Android devices: `flutter run`
- iOS devices: `flutter run`
- Chrome: `flutter run -d chrome`
- Firefox: `flutter run -d firefox`

## Building for Production

### Web Release Build
```bash
flutter build web --release
```

Output: `build/web/` directory

### Deploy to Popular Platforms

**Firebase Hosting:**
```bash
firebase deploy --only hosting
```

**Netlify:**
- Drag and drop `build/web/` folder

**GitHub Pages:**
- Push `build/web/` to gh-pages branch

## Troubleshooting

### App won't run
```bash
flutter clean
flutter pub get
flutter run -d web
```

### Slow performance
- Clear cache: `flutter clean`
- Rebuild: `flutter run --release`

### Form validation errors
- Ensure patient name is at least 2 characters
- Ensure bill amounts are positive numbers
- Dates must be in the past

## Testing

Run the test suite:
```bash
flutter test
```

Tests include:
- Bill model creation and serialization
- Claim model calculations
- Status transitions
- Financial calculations

## Next Steps

1. Explore the dashboard
2. Create a test claim
3. Add some bills
4. Update payments
5. Try different status transitions

For detailed documentation, see [README.md](README.md)
