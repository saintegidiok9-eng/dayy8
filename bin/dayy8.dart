import 'dart:io';

void main() {
  print("Password Strength Checker");

  stdout.write("Enter a password: ");
  String password = stdin.readLineSync()!;

  bool hasUpper = false;
  bool hasLower = false;
  bool hasDigit = false;

  for (int i = 0; i < password.length; i++) {
    String char = password[i];

    if (char.codeUnitAt(0) >= 65 && char.codeUnitAt(0) <= 90) {
      hasUpper = true;
    } else if (char.codeUnitAt(0) >= 97 && char.codeUnitAt(0) <= 122) {
      hasLower = true;
    } else if (char.codeUnitAt(0) >= 48 && char.codeUnitAt(0) <= 57) {
      hasDigit = true;
    }
  }

  print("\nPassword Analysis:");

  if (password.length >= 8 && hasUpper && hasLower && hasDigit) {
    print("Strong password");
  } else {
    print("Weak password");
    print("Requirements:");
    print("- At least 8 characters");
    print("- Uppercase letter");
    print("- Lowercase letter");
    print("- Number");
  }
}
