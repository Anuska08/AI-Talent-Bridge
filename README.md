# AI Talent Bridge

A Flutter-based job application platform that connects students/job seekers with employers. The app provides AI-powered tools for resume building, job discovery, resume scoring, and workforce analytics.

---

## 📱 Features

### 👨‍🎓 Student / Job Seeker
- **Build Resume** — Create a professional resume directly in the app using the guided resume builder form.
- **Discover & Apply for Jobs** — Browse job listings and submit applications seamlessly.
- **Resume Score** — Get AI-driven scoring and suggestions to improve your resume's effectiveness.
- **Career Insights** — Explore industry trends and career advice to make informed decisions.
- **Candidate Profile** — Manage and update your profile visible to employers.
- **Job Matches** — View curated job matches based on your skills and experience.

### 🏢 Employer
- **Post Jobs** — Create and publish job listings to attract qualified candidates.
- **Search Candidates** — Find and filter candidates based on skills, roles, and experience.
- **Manage Applications** — Review and manage incoming applications in one place.
- **Workforce Analytics** — Gain insights into hiring trends, platform usage, and applicant metrics.
- **Quick Stats Dashboard** — At-a-glance metrics including active job postings, candidate applications, platform usage, and new employer signups.

---

## 🗂️ Project Structure

```
lib/
├── main.dart                        # App entry point
├── screens/
│   ├── login_screen.dart            # Login screen (entry point for both roles)
│   ├── signup_screen.dart           # User registration
│   ├── student_dashboard.dart       # Student home dashboard
│   ├── employee_dashboard.dart      # Employer home dashboard
│   ├── build_resume_screen.dart     # Resume builder UI
│   ├── apply_job_screen.dart        # Job application screen
│   ├── resume_score_screen.dart     # Resume scoring & feedback
│   ├── career_insights_screen.dart  # Career trends & insights
│   ├── candidate_profile_screen.dart# Candidate profile management
│   ├── job_matches.dart             # Personalized job matches
│   ├── post_job_screen.dart         # Job posting form (employer)
│   ├── search_candidates_screen.dart# Candidate search (employer)
│   ├── manage_applications_screen.dart # Application management (employer)
│   └── workforce_analytics_screen.dart # Analytics dashboard (employer)
├── widgets/
│   ├── job_card.dart                # Reusable job listing card widget
│   └── resume_builder_form.dart     # Resume form widget
└── themes/
    └── theme.dart                   # App-wide theme configuration
```

---

## 🚀 Getting Started

### Prerequisites

- [Flutter SDK](https://docs.flutter.dev/get-started/install) `^3.6.0`
- Dart SDK `^3.6.0`
- Android Studio / VS Code with Flutter extension
- An emulator or a physical device

### Installation

1. **Clone the repository**
   ```bash
   git clone <repository-url>
   cd job_app
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Run the app**
   ```bash
   flutter run
   ```

---

## 🛠️ Tech Stack

| Technology | Purpose |
|---|---|
| Flutter | Cross-platform UI framework |
| Dart | Programming language |
| Material Design | UI components and theming |
| `cupertino_icons` | iOS-style icons |

---

## 📦 Dependencies

```yaml
dependencies:
  flutter: sdk: flutter
  cupertino_icons: ^1.0.8

dev_dependencies:
  flutter_test: sdk: flutter
  flutter_lints: ^5.0.0
```

---

## 🎨 Theme

The app uses an **indigo primary color** with `adaptivePlatformDensity` for a clean, professional look across all platforms.

- **Student Dashboard** — Blue Accent theme
- **Employer Dashboard** — Blue Grey dark theme with bottom navigation bar

---

## 🌍 Platform Support

| Platform | Supported |
|---|---|
| Android | ✅ |
| iOS | ✅ |
| Web | ✅ |
| Windows | ✅ |
| macOS | ✅ |
| Linux | ✅ |

---

## 📄 License

This project is private and not published to pub.dev.

---

## 🔗 Resources

- [Flutter Documentation](https://docs.flutter.dev/)
- [Flutter Cookbook](https://docs.flutter.dev/cookbook)
- [Dart Language Tour](https://dart.dev/guides/language/language-tour)
