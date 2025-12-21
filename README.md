# 🛒 i_store — Flutter E-Commerce Application

### (Machine Test – Extended Implementation)

`i_store` is a **Flutter-based e-commerce mobile application** developed as part of a **machine test assignment**.  
Although the original task requirement was limited to **three screens**, the project was deliberately **extended** to demonstrate a deeper understanding of **real-world Flutter application architecture, scalability, and best practices**.

This project focuses on **clean code**, **maintainable architecture**, and **production-style implementation** rather than only fulfilling minimal functional requirements.

---

## 🎯 Objective of the Project

- Implement a functional e-commerce flow using Flutter
- Follow industry-standard architecture patterns
- Demonstrate proper state management and dependency injection
- Integrate third-party services like Firebase and Razorpay
- Handle real-world concerns such as notifications, payments, and persistence

---

## ✨ Key Features

### 📱 Platform Support

- Android
- iOS

### 🔐 Authentication

- Email & Password login
- User registration
- Forgot password flow
- Profile image upload
- Firebase Authentication (no custom backend)

### 🛍️ Product Management

- Products fetched from **FakeStore API**
- Product listing screen
- Product detail screen
- Category-based filtering
- Wishlist feature
- Wishlist persistence using **Firebase Firestore**

### 🛒 Cart Management

- Add / remove products
- Update product quantity
- Cart persistence using Firestore
- Cart scoped to authenticated user
- Real-time total price calculation

### 📦 Orders

- Order creation after successful payment
- Order listing (My Orders)
- Order detail screen with purchased items
- Order status lifecycle:
  - Processing
  - Shipped
  - Delivered
  - Cancelled
- Orders stored and retrieved from Firestore
- Order status updates reflected across UI

### 💳 Payment Integration

- Razorpay Flutter SDK
- Razorpay Order created before payment initiation
- Secure payment handling
- Payment success and failure handling
- Centralized payment service for scalability

### 🔔 Local Notifications

- Local notifications (no FCM)
- Triggered when:
  - Order is placed
  - Order status changes
- Custom notification sounds per order status
- Image-based notifications (Big Picture style)
- Separate Android notification channels for each order state
- Notification tap navigates to **My Orders** screen
- Works in foreground, background, and terminated states

---

## 🧩 Additional Enhancements

### 🧵 String Extensions
- Implemented **custom Dart String extensions** to improve code readability and consistency.
- Used for capitalizing text, formatting order statuses, and cleaning UI labels.

### 🚀 Onboarding Experience
- Added a **dedicated onboarding screen** for first-time users.
- Introduces app purpose and key features.
- Onboarding state is persisted so it appears **only once**.

---

## 🧱 Architecture

The project follows **Clean Architecture** combined with a **feature-first folder structure**.

### Architectural Layers

```
Presentation Layer
 └── UI, Bloc, Events, States

Domain Layer
 └── Entities, UseCases, Repository Interfaces

Data Layer
 └── Repository Implementations, Data Sources (API / Firebase)
```

### Folder Structure

```
lib/
├── core/
│   ├── di/                # Dependency injection setup
│   ├── network/           # Dio client and API handling
│   ├── navigation/        # Global navigation service
│   ├── notification/      # Local notification handling
│   ├── error/             # Failure & exception mapping
│   └── utils/             # Helpers, extensions, mappers
│
├── features/
│   ├── Auth/
│   ├── Product/
│   ├── Cart/
│   ├── Order/
│   └── Checkout/
```

### Why This Architecture?

- Clear separation of concerns
- Easy testing and maintenance
- Scalable for adding new features
- Industry-accepted Flutter architecture

---

## ⚙️ State Management

- **flutter_bloc** for predictable state handling
- **bloc_concurrency** used where required to:
  - Prevent race conditions
  - Handle rapid user actions safely
- Immutable states using `equatable`
- Event-driven UI updates

---

## 🌍 Environment & Flavors

- Staging & Production flavors
- Firebase configured per flavor
- Razorpay test keys used
- Managed using `flutter_flavorizr`

---

## 🛠️ Technology Stack

- Flutter (Dart 3)
- flutter_bloc / bloc_concurrency
- Firebase (Auth, Firestore, Storage)
- Dio (Networking)
- Razorpay Flutter SDK
- flutter_local_notifications
- get_it + injectable
- dartz (Either / Failure pattern)

---

## 🚀 Setup & Installation

### 1️⃣ Clone Repository

```bash
git clone <repository-url>
cd i_store
```

### 2️⃣ Install Dependencies

```bash
flutter pub get
```

### 3️⃣ Generate Dependency Injection Files

```bash
flutter pub run build_runner build --delete-conflicting-outputs
```

### 4️⃣ Firebase Setup

- Create a Firebase project
- Add Android and iOS apps
- Download configuration files:
  - `google-services.json`
  - `GoogleService-Info.plist`
- Enable:
  - Firebase Authentication
  - Firestore Database
  - Firebase Storage

---

## 🔊 Notification Sound Setup

### Android

```
android/app/src/main/res/raw/
├── order_success.mp3
├── order_shipped.mp3
├── order_delivered.mp3
├── order_cancelled.mp3
```

> ⚠️ App must be uninstalled after modifying notification channels.

### iOS

```
ios/Runner/
├── order_success.wav
├── order_shipped.wav
├── order_delivered.wav
├── order_cancelled.wav
```

Ensure files are added to **Copy Bundle Resources** in Xcode.

---

## ▶️ Running the App

```bash
flutter run --flavor staging
```

or

```bash
flutter run --flavor production
```

---

## 🧠 Key Learnings & Considerations

- Clean Architecture improves long-term maintainability
- Bloc ensures predictable state flow
- Firebase simplifies backend needs for MVP-style apps
- Payment and notification flows require careful lifecycle handling
- Feature-first structure improves team scalability

---

## ✅ Conclusion

Although implemented as a **machine test**, this project was treated as a **real-world application**.  
The focus was on **clean architecture**, **scalability**, and **production-quality code**, rather than only satisfying minimal functional requirements.

This application reflects practical Flutter development skills suitable for production environments.
