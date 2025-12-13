# Flutter Task 10

## Summary
This repository contains **integration tests** for the **Flutter App**, written in **Dart** using **Flutter Integration Test** and the **Page Object Model (POM)** pattern.  
The tests cover multiple flows including **Login**, **Home Page**, **Counter Page**, **Long List Page**, **Products Page**, and **Checkout flow**.  

---

## Requirements  

Before running the tests, make sure you have the following installed:

- **Flutter 3.x+**  
- **Dart SDK** (comes with Flutter)  
- **Git**  
- **Android Emulator** (or iOS Simulator)  
- **Allure CLI** (for generating test reports)

---

## Installation Steps  

**Clone the repository:**
```bash
git clone https://github.com/alinapurtova/flutter_task10.git
cd flutter_task10
```


**Install Flutter dependencies:**
```bash
flutter pub get
```

**Launch your emulator:**
```bash
flutter emulator
flutter emulators --launch <emulator_name>
```

## Running Integration Tests

**Run all integration tests:**
```bash
flutter test integration_test/tests/
```

**Run specific test file:**
```bash
flutter test integration_test/tests/counter_page_test.dart
```
```bash
flutter test integration_test/tests/list_page_test.dart
```
```bash
flutter test integration_test/tests/login_page_test.dart
```
```bash
flutter test integration_test/tests/products_page_test.dart
```

## Generate Allure Report

**Step 1: Run tests and generate raw results**
```bash
dart run test_reporter -- flutter integration_test/tests/
```

**Step 2: Generate Allure report**
```bash
allure generate ./allure-results ./allure-report
```

**Step 3: Open Allure report locally**
```bash
allure open ./allure-report
```

## Test Summary

**Counter Page Tests**
| Test ID    | Description                                                         |
| ---------- | ------------------------------------------------------------------- |
| **TC-001** | Enter text into Counter text field                                  |
| **TC-002** | Display snackbar when Submit button is tapped                       |
| **TC-003** | Display delayed text after 2 seconds                                |
| **TC-004** | Remove temporary text when Remove Text button is tapped             |
| **TC-011** | Increment counter correctly when Add button is tapped               |
| **TC-012** | Counter text reset after page reopening                             |

**List Page Tests**
| Test ID    | Description                                                              |
| ---------- | ------------------------------------------------------------------------ |
| **TC-005** | Scroll list until the target item becomes visible                        |
| **TC-013** | Render list items correctly after navigating back and reopening the list |

**Login Tests**
| Test ID    | Description                                               |
| ---------- | --------------------------------------------------------- |
| **TC-006** | Log in successfully with valid credentials                |
| **TC-007** | Log in with invalid password and showing an error         |
| **TC-008** | Log out successfully and return to Login page             |
| **TC-009** | Log in with empty fields and showing an error             |

**Products Page Tests**
| Test ID    | Description                                                                     |
| ---------- | ------------------------------------------------------------------------------- |
| **TC-010** | Complete checkout flow successfully                                             |
| **TC-014** | Navigate back from Products page to Home page                                   |
| **TC-015** | Cart badge persists after checkout and back navigation |
