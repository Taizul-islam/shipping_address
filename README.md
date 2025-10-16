# 📦 Shipping Address App

![Flutter](https://img.shields.io/badge/Flutter-3.13-blue?logo=flutter)
![Dart](https://img.shields.io/badge/Dart-3.1-blue?logo=dart)
![License](https://img.shields.io/badge/License-MIT-green)

A Flutter application to manage **shipping addresses** with add, edit, and delete functionality. Built using **GetX** for state management and easy reactive UI updates.

---

## 🏁 Getting Started

This project is a starting point for a Flutter application that allows users to manage their shipping addresses. It’s designed to be **clean, responsive, and easy to extend**.

### Prerequisites

- Flutter SDK >= 3.0
- Dart >= 3.0
- Android Studio / VSCode or any IDE of your choice
- Device or emulator for testing

---

## 📂 Features

- Add, edit, and delete shipping addresses
- Set a default address
- Reactive UI using **GetX**
- Custom reusable widgets for text fields, dropdowns, and switches
- Server integration for storing addresses
- Form validation for user inputs
- Pull-to-refresh address list

---

## ⚡ Project Structure

lib/
├── controllers/ # GetX controllers
├── models/ # Data models (AddressModel, CountryModel)
├── pages/ # Pages (AddressFormPage, AddressListPage)
├── repository/ # API / Data repository
├── widgets/ # Custom reusable widgets (TextField, Dropdown, Switch)
└── main.dart # Entry point
