# Blockchain Voting App - Flutter

A secure, blockchain-based voting application built with Flutter for mobile platforms.

## Features

- **Secure Authentication**: Role-based login for voters and administrators
- **Blockchain Integration**: Votes are recorded on blockchain for transparency
- **Real-time Results**: Live election results with vote counting
- **Admin Panel**: Register voters, parties, and candidates
- **Vote Verification**: Hash-based vote verification system
- **Responsive UI**: Works on phones and tablets

## Architecture

```
lib/
├── main.dart                 # App entry point
├── app.dart                  # Main app configuration
├── core/                     # Core utilities
│   ├── constants/           # App constants
│   ├── theme/              # App theming
│   └── router/             # Navigation routing
├── data/                    # Data layer
│   ├── models/             # Data models
│   ├── services/           # API services
│   └── repositories/       # Data repositories
├── features/               # Feature modules
│   ├── auth/              # Authentication
│   ├── voter/             # Voter dashboard
│   ├── admin/             # Admin panel
│   ├── voting/            # Voting interface
│   └── results/           # Results display
└── widgets/               # Shared widgets
```

## Getting Started

### Prerequisites

- Flutter SDK (>=3.0.0)
- Dart SDK (>=3.9.2)
- Android Studio / VS Code
- Backend API server (see API_SPEC.md)

### Installation

1. Clone the repository
2. Install dependencies:
   ```bash
   flutter pub get
   ```
3. Generate model files:
   ```bash
   flutter packages pub run build_runner build
   ```
4. Run the app:
   ```bash
   flutter run
   ```

## Backend Requirements

This Flutter app requires a backend API server. See `API_SPEC.md` for detailed requirements.

### Required Endpoints
- Authentication (login)
- Voter management
- Party/candidate registration
- Vote casting
- Results retrieval

### Technology Stack Options
- **Option A**: FastAPI (Python) + Supabase + Web3.py
- **Option B**: Node.js + Express + Supabase + Ethers.js

## Security Features

- JWT-based authentication
- Secure storage for tokens
- One vote per voter enforcement
- Blockchain hash verification
- Role-based access control

## State Management

The app uses Riverpod for state management, providing:
- Reactive UI updates
- Dependency injection
- Error handling
- Loading states

## Navigation

Go Router is used for navigation with:
- Route-based navigation
- Authentication guards
- Deep linking support

## Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Add tests if applicable
5. Submit a pull request

## License

This project is licensed under the MIT License.
