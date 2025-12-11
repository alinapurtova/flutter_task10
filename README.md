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
| Test ID    | Description                                                     |
| ---------- | --------------------------------------------------------------- |
| **TC-001** | Should enter text into Counter text field                       |
| **TC-002** | Should show snackbar when Submit button is tapped               |
| **TC-003** | Should display delayed text after 2 seconds                     |
| **TC-004** | Should remove temporary text when Remove Text button is tapped  |
| **TC-011** | Should increment counter correctly when add-button is tapped    |
| **TC-012** | Text entered in Counter should reset after navigating back and reopening Counter page |

**List Page Tests**
| Test ID    | Description                                                  |
| ---------- | ------------------------------------------------------------ |
| **TC-005** | Should scroll list until the target item becomes visible     |
| **TC-013** | List items should render correctly after navigating back and reopening the list |

**Login Tests**
| Test ID    | Description                                              |
| ---------- | -------------------------------------------------------- |
| **TC-006** | Should login successfully with valid credentials         |
| **TC-007** | Should show error when logging in with invalid password  |
| **TC-008** | Should logout successfully and return to login page      |
| **TC-009** | Should show error when trying to login with empty fields |

**Products Page Tests**
| Test ID    | Description                                               |
| ---------- | --------------------------------------------------------- |
| **TC-010** | Should complete checkout flow successfully                |
| **TC-014** | Should navigate back from products to home page   |
| **TC-015** | Cart badge should persist after navigating to checkout and returning to products page |
