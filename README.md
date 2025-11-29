# Animated Login & Auth App 🔐

A fully functional authentication UI built with **Flutter**, featuring smooth animations, form validation, and local data persistence. This app demonstrates a seamless transition between "Sign In" and "Sign Up" modes without leaving the screen.

## ✨ Key Features

- **Smooth Animations:** Utilizes `AnimatedContainer` and `AnimatedSwitcher` to create a fluid transition between Login and Signup forms.
- **Local Persistence:** Uses `shared_preferences` to store user credentials locally (simulating a backend database).
- **Form Validation:**
  - Ensures email ends with `@gmail.com`.
  - Enforces minimum password length (8 characters).
  - Checks for empty fields.
- **Password Management:**
  - Toggle password visibility (Eye icon).
  - **Forget Password:** Logic to update stored credentials.
  - **Mock Credential Retrieval:** A dialog to remind the user of their stored password (for testing purposes).
- **Dynamic Greeting:** Extracts the username from the email to display a personalized "Hello" message on the home screen.
- **Social Login UI:** Stylish buttons for Facebook, Google, and Twitter login integration.

## 📸 Screenshots

|                      Login Mode                      |                      Signup Mode                      |                    Hello Screen                     |
| :--------------------------------------------------: | :---------------------------------------------------: | :-------------------------------------------------: |
| <img src="assets/screenshots/login.png" width="250"> | <img src="assets/screenshots/signup.png" width="250"> | <img src="assets/screenshots/home.png" width="250"> |

## 🛠️ Tech Stack & Packages

- **Framework:** [Flutter](https://flutter.dev/)
- **Language:** [Dart](https://dart.dev/)
- **State Management:** `setState` (Ephemeral state).
- **Storage:** `shared_preferences` (For storing Email/Password locally).
- **Icons:** `line_icons` (For modern social media icons).

## 📂 Project Structure

```text
lib/
├── colors/
│   └── color.dart       # App color palette (Black, White, LightGreen)
├── pages/
│   ├── login_screen.dart # Main Auth Screen (Login & Signup Logic)
│   ├── hello_screen.dart # Home Screen (After successful login)
│   └── forget_screen.dart# Password Reset Screen
└── main.dart            # Entry point
```
