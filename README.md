# Insurance Claim Management System

A fully functional Flutter web application for managing hospital insurance claims with comprehensive financial tracking and status workflow management.

Live Link:- https://clinquant-phoenix-287b94.netlify.app/

## Features

### Core Functionality
- **Claim Management**: Create, view, edit, and manage insurance claims
- **Bill Management**: Add, edit, and remove bills associated with claims
- **Financial Tracking**: Automatic calculation of totals, advances, settlements, and pending amounts
- **Status Workflow**: Strict status transitions (Draft → Submitted → Approved/Rejected → Partially Settled)
- **Real-time Updates**: All calculations update instantly as data changes

### Key Screens
1. **Dashboard**: Lists all claims with quick overview of status, total amount, and pending amount
2. **Create Claim**: Simple form to create new patient claims
3. **Claim Details**: Comprehensive view of individual claims with:
   - Patient information
   - Financial summary
   - Bill management
   - Payment tracking
   - Status update actions
4. **Bill Management**: Modal dialog to add/edit bills with date picker

### Data Models

#### Claim
- `claimId`: Unique identifier (UUID)
- `patientName`: Name of the patient
- `claimStatus`: One of Draft, Submitted, Approved, Rejected, Partially Settled
- `bills`: List of associated bills
- `advances`: Advance payment amount
- `settlements`: Settlement amount paid
- `totalBillAmount`: Sum of all bills (auto-calculated)
- `pendingAmount`: Total - Advances - Settlements (auto-calculated)
- `createdAt`: Timestamp of creation
- `updatedAt`: Timestamp of last update

#### Bill
- `billId`: Unique identifier (UUID)
- `description`: Description of the bill
- `amount`: Bill amount
- `date`: Date of the bill

## Technology Stack

- **Framework**: Flutter (latest stable)
- **Platform**: Flutter Web
- **State Management**: Provider
- **Local Storage**: Shared Preferences (optional)
- **Date/Time**: intl package
- **ID Generation**: UUID

## Project Structure

```
lib/
├── main.dart                 # App entry point
├── models/
│   ├── bill.dart            # Bill model with JSON serialization
│   ├── claim.dart           # Claim model with status enum
│   └── index.dart           # Model exports
├── providers/
│   └── claim_provider.dart  # State management with Provider
├── screens/
│   ├── dashboard_screen.dart        # Main dashboard
│   ├── create_claim_screen.dart     # Create claim form
│   ├── claim_detail_screen.dart     # Claim details and management
│   ├── bill_form_modal.dart         # Bill add/edit modal
│   └── index.dart                   # Screen exports
├── widgets/
│   ├── status_badge.dart    # Status display widget
│   ├── bill_card.dart       # Bill card widget
│   ├── claim_card.dart      # Claim card widget
│   └── index.dart           # Widget exports
└── utils/
    ├── constants.dart       # Colors, spacing, fonts
    └── formatters.dart      # Currency and date formatters
```

## Status Workflow Rules

```
Draft
  ↓
Submitted
  ├→ Approved
  │   ↓
  │   Partially Settled ↔ Approved
  │
  └→ Rejected
```

Valid Transitions:
- Draft → Submitted
- Submitted → Approved OR Rejected
- Approved → Partially Settled
- Partially Settled → Approved (back to approved)
- No other transitions are allowed

## Installation & Setup

### Prerequisites
- Flutter SDK (latest stable)
- Dart SDK

### Steps

1. **Clone the repository**
   ```bash
   git clone <repository-url>
   cd insurance_claim_app
   ```

2. **Get dependencies**
   ```bash
   flutter pub get
   ```

3. **Enable web (if not already enabled)**
   ```bash
   flutter config --enable-web
   ```

4. **Run the application**
   ```bash
   # For web
   flutter run -d web
   
   # For development web with hot reload
   flutter run -d chrome
   ```

## Building for Production

### Web Build
```bash
flutter build web --release
```

The build output will be in `build/web/`. This can be deployed to any static web hosting service.

## Deployment

### Local Testing
```bash
flutter run -d web
```

### Production Deployment
1. Build the web release:
   ```bash
   flutter build web --release
   ```

2. Deploy `build/web/` to your hosting service:
   - Firebase Hosting
   - Netlify
   - Vercel
   - GitHub Pages
   - Traditional web servers (Nginx, Apache)

## Features Detail

### Dashboard
- Empty state message when no claims exist
- Click on any claim to view details
- FAB (Floating Action Button) to create new claims
- Shows key metrics for each claim

### Claim Creation
- Simple form with patient name validation
- Auto-generates claim ID
- Sets initial status to Draft
- Validates input before creation

### Claim Details
- Full claim information display
- Financial summary with real-time calculations
- Update advances and settlements
- Bill management (add, edit, delete)
- Status change buttons based on current status
- Input validation for all fields

### Bill Management
- Modal dialog for adding/editing bills
- Date picker for bill date selection
- Automatic total recalculation
- Delete bills with confirmation via snackbar
- Edit existing bills

## Financial Calculations

All calculations are automatic and update in real-time:

```
Total Bill Amount = Sum of all bill amounts
Pending Amount = Total Bills - Advances - Settlements
```

## Data Persistence

Currently uses in-memory state management. To add persistence:
1. Uncomment shared_preferences integration in pubspec.yaml
2. Modify ClaimProvider to implement SharedPreferences storage
3. Load persisted data on app startup

## Code Quality

- Null safety enabled
- Proper error handling
- Input validation on all forms
- Responsive design
- Clean, modular code structure
- No hardcoded values

## UI/UX Features

- Clean, professional Material Design 3
- Color-coded status badges
- Responsive layout
- Clear visual hierarchy
- Easy navigation
- Proper form validation with error messages
- Loading and empty states
- Snackbar notifications for user feedback

## Future Enhancements

- Data persistence with SQLite
- Export claims to PDF
- Email notifications
- User authentication
- Role-based access control
- Advanced filtering and search
- Dashboard analytics
- Bulk operations
- Audit logs

## Troubleshooting

### Build Issues
```bash
# Clean build
flutter clean
flutter pub get
flutter build web
```

### Hot Reload Not Working
- Restart the development server
- Rebuild with `flutter run`

### Dependencies Issues
```bash
flutter pub upgrade
flutter pub get
```

## License

MIT License - Open for modification and distribution

## Author

Insurance Claim Management System
Version 1.0.0
