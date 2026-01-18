# 🏥 Intelligent Appointment Scheduling System

A modern, feature-rich hospital appointment scheduling application built with Flutter, featuring AI-powered slot recommendations, real-time queue tracking, and smart priority handling.

![Flutter](https://img.shields.io/badge/Flutter-3.7.0-02569B?logo=flutter)
![Dart](https://img.shields.io/badge/Dart-3.0-0175C2?logo=dart)
![License](https://img.shields.io/badge/License-MIT-green)

## ✨ Features

### 🎯 Core Features

#### 1. **Smart Appointment Booking**
- Real-time doctor availability tracking
- Interactive calendar for date selection
- Visual availability indicators
- Instant booking confirmation

#### 2. **AI-Based Slot Recommendation** 🤖
- Intelligent time slot scoring (0-100)
- Factors considered:
  - Current queue length
  - Time of day optimization
  - Historical wait times
  - Doctor availability patterns
- Visual indicators for best slots
- Personalized recommendations

#### 3. **Priority Handling** 🚨
- **Emergency** - Immediate attention, scheduled ahead
- **Urgent** - High priority placement
- **Normal** - Standard queue placement
- Automatic queue reordering based on priority
- Visual priority badges

#### 4. **Live Token & Queue System** 📊
- Real-time queue position tracking
- Token number assignment
- Live position updates
- Progress visualization
- Estimated wait time calculation
- Animated live tracking indicator

#### 5. **Automatic Rescheduling** 🔄
- Handles doctor cancellations
- Automatic slot reassignment
- Patient notifications
- Waitlist management integration

#### 6. **No-Show Prediction & Waitlist** 📈
- AI-based no-show probability calculation
- Automatic waitlist management
- Smart slot filling from waitlist
- Prediction-based reminders
- Probability scoring (0-100%)

#### 7. **Notification & Reminder System** 🔔
- Appointment confirmations
- Queue position updates
- Delay notifications
- Early availability alerts
- No-show warnings

## 🎨 UI/UX Highlights

### Modern Design Elements
- **Glassmorphism** - Frosted glass effects
- **Gradient Backgrounds** - Vibrant color schemes
- **Smooth Animations** - Flutter Animate integration
- **Micro-interactions** - Engaging user feedback
- **Material 3** - Latest design system
- **Google Fonts** - Professional typography (Inter)

### Color Palette
```dart
Primary: #6C5CE7 (Purple)
Accent: #00D4FF (Cyan)
Success: #34C759 (Green)
Warning: #FF9500 (Orange)
Error: #FF3B30 (Red)
```

### Key UI Components
- **Gradient Cards** - Eye-catching action cards
- **Stat Cards** - Quick statistics display
- **Priority Banners** - Color-coded urgency levels
- **Progress Indicators** - Visual queue tracking
- **Animated Navigation** - Smooth tab transitions

## 📱 Screens

### 1. Home Screen
- Welcome message
- Quick statistics (upcoming/completed)
- Quick action buttons
- Upcoming appointments preview
- Bottom navigation

### 2. Doctors List
- Search functionality
- Doctor cards with:
  - Profile images
  - Specialization
  - Experience & ratings
  - Current queue length
  - Estimated wait time
  - Availability status

### 3. Book Appointment
- Doctor information display
- Patient name input
- Priority level selection
- Interactive calendar
- AI-recommended time slots
- Slot scoring visualization
- Symptoms/reason input
- Success confirmation dialog

### 4. Appointments
- Tabbed interface:
  - Upcoming
  - Completed
  - All
- Detailed appointment cards
- Priority indicators
- Queue position display
- No-show warnings

### 5. Queue Tracker
- Live position tracking
- Large token number display
- Progress bar visualization
- Estimated wait time
- Scheduled time
- Live tracking indicator
- Priority-based coloring

## 🛠️ Technical Stack

### Dependencies
```yaml
# State Management
provider: ^6.1.1

# UI & Animations
flutter_animate: ^4.5.0
font_awesome_flutter: ^10.7.0
shimmer: ^3.0.0
google_fonts: ^6.1.0

# Date & Time
intl: ^0.19.0
table_calendar: ^3.0.9

# Charts
fl_chart: ^0.66.0

# Notifications
flutter_local_notifications: ^17.0.0

# Utils
uuid: ^4.3.3
```

### Architecture
- **Provider Pattern** - State management
- **Model-View-Provider** - Clean architecture
- **Reusable Widgets** - Component-based design
- **Constants** - Centralized theming

### Project Structure
```
lib/
├── constants/
│   └── app_theme.dart          # Colors, text styles, spacing
├── models/
│   ├── doctor.dart             # Doctor data model
│   ├── appointment.dart        # Appointment model with enums
│   └── time_slot.dart          # Time slot with AI scoring
├── providers/
│   └── appointment_provider.dart # State management & logic
├── screens/
│   ├── home_screen.dart        # Main dashboard
│   ├── doctors_list_screen.dart # Doctor browsing
│   ├── book_appointment_screen.dart # Booking interface
│   ├── appointments_screen.dart # Appointment history
│   └── queue_tracker_screen.dart # Live queue tracking
├── widgets/
│   ├── gradient_card.dart      # Reusable gradient card
│   ├── stat_card.dart          # Statistics display
│   └── upcoming_appointment_card.dart # Appointment card
└── main.dart                   # App entry point
```

## 🚀 Getting Started

### Prerequisites
- Flutter SDK (3.7.0 or higher)
- Dart SDK (3.0 or higher)
- Windows/macOS/Linux for desktop
- Android Studio / VS Code

### Installation

1. **Clone the repository**
```bash
git clone <repository-url>
cd appoinment
```

2. **Install dependencies**
```bash
flutter pub get
```

3. **Run the app**
```bash
# For Windows
flutter run -d windows

# For Android
flutter run -d android

# For iOS
flutter run -d ios

# For Web
flutter run -d chrome
```

## 🎯 How It Works

### AI Slot Recommendation Algorithm

The system uses a multi-factor scoring algorithm:

```dart
AI Score = 100
  - (Current Bookings / Max Capacity) × 30
  - Early/Late Time Penalty (15 points)
  + Optimal Time Bonus (10 points for 10-11 AM, 2-4 PM)
  - (Wait Time / 60) × 10
  + Random Variance (-5 to +5)
```

Scores are clamped between 0-100:
- **80-100**: Highly Recommended (Green)
- **60-79**: Recommended (Blue)
- **40-59**: Available (Orange)
- **0-39**: Not Recommended (Red)

### Priority Queue Management

Appointments are automatically sorted:
1. **Emergency** - Always first
2. **Urgent** - Before normal
3. **Normal** - Standard FIFO

Queue positions update automatically when:
- New appointments are booked
- Appointments are cancelled
- Priority levels change

### No-Show Prediction

Simple heuristic model:
- **Normal Priority**: 30% no-show probability
- **Urgent/Emergency**: 10% no-show probability

Predicted no-shows trigger:
- Warning notifications
- Waitlist activation
- Automatic slot filling

## 🎨 Customization

### Changing Colors
Edit `lib/constants/app_theme.dart`:
```dart
static const Color primary = Color(0xFF6C5CE7); // Your color
```

### Adding New Features
1. Create model in `lib/models/`
2. Update provider in `lib/providers/`
3. Create screen in `lib/screens/`
4. Add navigation in existing screens

### Modifying AI Algorithm
Edit `generateTimeSlots()` in `appointment_provider.dart`

## 📊 Sample Data

The app includes 5 sample doctors:
- Dr. Sarah Johnson (Cardiologist)
- Dr. Michael Chen (Neurologist)
- Dr. Emily Rodriguez (Pediatrician)
- Dr. James Wilson (Orthopedic Surgeon)
- Dr. Priya Sharma (Dermatologist)

## 🔮 Future Enhancements

- [ ] Backend integration (Firebase/Supabase)
- [ ] Push notifications
- [ ] Video consultations
- [ ] Medical records integration
- [ ] Payment gateway
- [ ] Multi-language support
- [ ] Dark mode
- [ ] Analytics dashboard
- [ ] Doctor-side app
- [ ] Admin panel

## 📝 License

This project is licensed under the MIT License.

## 👨‍💻 Developer

Built with ❤️ using Flutter

## 🙏 Acknowledgments

- Flutter team for the amazing framework
- Font Awesome for icons
- Google Fonts for typography
- Community packages contributors

---

**Note**: This is a demonstration app with sample data. For production use, integrate with a proper backend and implement security measures.
