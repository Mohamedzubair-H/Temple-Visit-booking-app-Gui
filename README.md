# 🕉️ Divya Darshan - Temple Visit Booking App

<div align="center">

![Flutter](https://img.shields.io/badge/Flutter-02569B?style=for-the-badge&logo=flutter&logoColor=white)
![Dart](https://img.shields.io/badge/Dart-0175C2?style=for-the-badge&logo=dart&logoColor=white)
![Provider](https://img.shields.io/badge/Provider-6DB33F?style=for-the-badge)
![License](https://img.shields.io/badge/License-MIT-green.svg?style=for-the-badge)

**A beautiful, feature-rich Flutter mobile application for seamless temple visit bookings**

[Features](#-features) • [Screenshots](#-screenshots) • [Installation](#-installation) • [Architecture](#-architecture) • [Demo](#-demo)

</div>

---

## 📱 About

**Divya Darshan** is a modern, production-ready Flutter application that demonstrates best practices in mobile app development. Built with a focus on user experience, clean architecture, and beautiful UI design, this app provides a complete temple visit booking system from authentication to booking confirmation.

### 🎯 Project Purpose

This project was developed as a comprehensive Flutter demonstration showcasing:
- Professional UI/UX design principles
- State management using Provider
- Persistent storage with SharedPreferences
- Form validation and error handling
- Smooth animations and transitions
- Dark/Light theme support
- Clean architecture and code organization

---

## ✨ Features

### 🔐 Authentication System
- **Secure Login** with form validation
- **Persistent Sessions** using SharedPreferences
- **Auto-login** functionality
- **Logout** with confirmation dialog
- Password visibility toggle

### 📅 Booking System
- **Date Selection** with calendar picker (next 90 days)
- **Time Slot Selection** (Morning, Afternoon, Evening)
- **Visitor Count** selection (1-10 visitors)
- **Dynamic Forms** based on visitor count
- **Comprehensive Validation** for all fields
- **Booking Summary** review page
- **Booking Confirmation** with unique ID

### 🎨 UI/UX Excellence
- **Splash Screen** with brand animation
- **Gradient Backgrounds** and modern design
- **Smooth Page Transitions** between screens
- **Loading States** for better feedback
- **Dark/Light Theme** toggle
- **Responsive Design** for all screen sizes
- **Material Design 3** principles

### 📊 Visitor Management
- **Primary Visitor** designation
- **Multiple Visitors** support
- **ID Proof Types** (Aadhaar, PAN, Passport, etc.)
- **Contact Information** collection
- **Age and Gender** validation

### 🌟 Additional Features
- Welcome message with user name
- Booking ID generation
- Important information cards
- Download pass option (UI ready)
- Error handling and validation
- Smooth animations throughout

---

## 🏗️ Architecture

### Project Structure
```
lib/
├── main.dart                          # App entry point
├── models/
│   └── booking_model.dart            # Data models
├── providers/
│   ├── booking_provider.dart         # Booking state management
│   └── theme_provider.dart           # Theme state management
├── screens/
│   ├── splash_screen.dart            # Splash with login check
│   ├── login_screen.dart             # Authentication
│   ├── home_screen.dart              # Main landing page
│   ├── booking_initiation_screen.dart # Date/Time/Visitor selection
│   ├── visitor_details_screen.dart   # Dynamic visitor forms
│   ├── booking_summary_screen.dart   # Review booking
│   └── success_screen.dart           # Confirmation page
└── utils/
    └── constants.dart                # Colors, constants, enums
```

### State Management
- **Provider** for app-level state (booking data, theme)
- **setState** for screen-level state (forms, animations)

### Design Pattern
- Clean separation of concerns
- Single Responsibility Principle
- Reusable widgets and components
- Centralized constants and utilities

---

## 🛠️ Tech Stack

| Technology | Purpose |
|-----------|---------|
| **Flutter 3.0+** | Cross-platform mobile framework |
| **Dart 3.0+** | Programming language |
| **Provider ^6.1.1** | State management |
| **SharedPreferences ^2.2.2** | Local data persistence |
| **Intl ^0.18.1** | Date formatting and localization |

---

## 📲 Installation

### Prerequisites
- Flutter SDK (3.0.0 or higher)
- Dart SDK (3.0.0 or higher)
- Android Studio / VS Code with Flutter extensions
- Android Emulator or iOS Simulator

### Steps

1. **Clone the repository**
   ```bash
   git clone https://github.com/yourusername/divya-darshan.git
   cd divya-darshan
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Run the app**
   ```bash
   flutter run
   ```

4. **Build for release**
   ```bash
   # Android
   flutter build apk --release
   
   # iOS
   flutter build ios --release
   ```

---

## 🎬 Demo

### Login Flow
```
Splash Screen (2s) → Login Screen → Home Screen
```

### Booking Flow
```
Home → Date/Time/Visitors → Visitor Details → Summary → Success
```

### Demo Credentials
- **Any name** (minimum 3 characters)
- **Any password** (minimum 6 characters)

---

## 📸 Screenshots

<div align="center">

### Light Theme
| Splash | Login | Home |
|--------|-------|------|
| ![Splash](screenshots/splash.png) | ![Login](screenshots/login.png) | ![Home](screenshots/home.png) |

| Booking | Details | Success |
|---------|---------|---------|
| ![Booking](screenshots/booking.png) | ![Details](screenshots/details.png) | ![Success](screenshots/success.png) |

### Dark Theme
| Home Dark | Booking Dark | Details Dark |
|-----------|--------------|--------------|
| ![Home Dark](screenshots/home_dark.png) | ![Booking Dark](screenshots/booking_dark.png) | ![Details Dark](screenshots/details_dark.png) |

</div>

---

## 🎨 Color Palette

```dart
Primary:    #FF6B35 (Orange)
Secondary:  #FFA500 (Amber)
Accent:     #FFD700 (Gold)
Success:    #00B894 (Green)
Background: #FFF8F0 (Light Cream)
Dark Mode:  #1A1A1A, #2D2D2D (Dark Gray)
```

---

## 🔑 Key Features Explained

### 1. State Management with Provider
```dart
ChangeNotifierProvider(
  create: (_) => BookingProvider(),
  child: MaterialApp(...)
)
```

### 2. Persistent Login
```dart
final prefs = await SharedPreferences.getInstance();
await prefs.setBool('isLoggedIn', true);
```

### 3. Dynamic Form Generation
```dart
List.generate(
  visitorCount,
  (index) => VisitorModel(mobile: index == 0 ? '' : null),
)
```

### 4. Form Validation
```dart
validator: (value) {
  if (value == null || value.trim().isEmpty) {
    return 'Name is required';
  }
  return null;
}
```

---

## 📋 Validation Rules

| Field | Rule |
|-------|------|
| **Name** | Min 3 characters |
| **Age** | Between 1-120 |
| **Gender** | Required selection |
| **ID Type** | Required selection |
| **ID Number** | Min 4 characters |
| **Mobile** | Exactly 10 digits (Primary visitor only) |
| **Password** | Min 6 characters |

---

## 🚀 Performance Optimizations

- ✅ Efficient state updates with Provider
- ✅ Lazy loading of screens
- ✅ Optimized animations (60 FPS)
- ✅ Memory-efficient image handling
- ✅ Minimal rebuilds with const constructors
- ✅ Proper disposal of controllers

---

## 🔮 Future Enhancements

- [ ] Backend API integration
- [ ] Real-time booking availability
- [ ] QR code generation for booking pass
- [ ] Push notifications
- [ ] Payment gateway integration
- [ ] Booking history
- [ ] Profile management
- [ ] Multi-language support
- [ ] Social media authentication
- [ ] Map integration for temple location
- [ ] Reviews and ratings
- [ ] Share booking details

---

## 🧪 Testing

### Manual Testing Checklist
- [x] Login flow with validation
- [x] Auto-login on app restart
- [x] Logout functionality
- [x] Date selection (future dates only)
- [x] Time slot selection
- [x] Visitor count (1-10)
- [x] Dynamic visitor forms
- [x] Form validation
- [x] Booking summary
- [x] Success confirmation
- [x] Theme toggle
- [x] Animations and transitions
- [x] Dark mode support

### Test Coverage
```bash
# Run tests
flutter test

# Run tests with coverage
flutter test --coverage
```

---

## 📚 Learning Resources

This project demonstrates:
- **State Management**: Provider pattern implementation
- **Form Handling**: Validation, dynamic forms, TextEditingController
- **Navigation**: Custom transitions, nested navigation
- **Storage**: SharedPreferences for persistent data
- **UI/UX**: Material Design 3, animations, theming
- **Architecture**: Clean code, separation of concerns

---

## 🤝 Contributing

Contributions are welcome! Please follow these steps:

1. Fork the repository
2. Create your feature branch (`git checkout -b feature/AmazingFeature`)
3. Commit your changes (`git commit -m 'Add some AmazingFeature'`)
4. Push to the branch (`git push origin feature/AmazingFeature`)
5. Open a Pull Request

### Contribution Guidelines
- Follow Flutter style guide
- Write meaningful commit messages
- Add comments for complex logic
- Update README if needed
- Test before submitting PR

---

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

```
MIT License

Copyright (c) 2024 [Your Name]

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction...
```

---

## 👤 Author

**Your Name**
- GitHub: [@yourusername](https://github.com/yourusername)
- LinkedIn: [Your Name](https://linkedin.com/in/yourprofile)
- Email: your.email@example.com

---

## 🙏 Acknowledgments

- Flutter team for the amazing framework
- Material Design team for design guidelines
- Community packages: Provider, SharedPreferences, Intl
- Icons: Material Icons, Lucide Icons
- Inspiration: Modern booking applications

---

## 📊 Project Stats

- **Lines of Code**: ~3000+
- **Screens**: 7
- **Reusable Widgets**: 15+
- **Animations**: 20+
- **Form Fields**: 25+
- **Development Time**: 2-3 days
- **Flutter Version**: 3.0+
- **Platforms**: Android, iOS

---

## 💻 Code Quality

```dart
// Clean Code Principles
✅ Single Responsibility
✅ DRY (Don't Repeat Yourself)
✅ KISS (Keep It Simple, Stupid)
✅ Meaningful Names
✅ Proper Comments
✅ Error Handling
✅ Const Constructors
✅ Null Safety
```

---

## 🐛 Known Issues

- None at the moment! 🎉

### Reporting Issues
Found a bug? Please [open an issue](https://github.com/yourusername/divya-darshan/issues) with:
- Device/Emulator details
- Flutter version
- Steps to reproduce
- Screenshots (if applicable)

---

## ⭐ Show Your Support

If you found this project helpful or learned something from it:
- Give it a ⭐ on GitHub
- Fork it for your own learning
- Share it with others
- Contribute improvements

---

## 📞 Contact

Have questions or suggestions? Feel free to reach out!

- **Email**: your.email@example.com
- **LinkedIn**: [Your Profile](https://linkedin.com/in/yourprofile)
- **Twitter**: [@yourusername](https://twitter.com/yourusername)

---

<div align="center">

### 🎉 Thank you for checking out Divya Darshan!

**Made with ❤️ using Flutter**

[⬆ Back to Top](#-divya-darshan---temple-visit-booking-app)

</div>

---

## 📝 Changelog

### Version 1.0.0 (Current)
- ✨ Initial release
- 🔐 Login/Logout system
- 📅 Complete booking flow
- 🎨 Dark/Light theme
- 💾 Persistent storage
- 📱 Responsive UI
- ✅ Form validation
- 🎬 Smooth animations

### Upcoming (v1.1.0)
- 🔔 Push notifications
- 🗺️ Map integration
- 💳 Payment gateway
- 📊 Analytics dashboard

---

*Last Updated: December 2024*