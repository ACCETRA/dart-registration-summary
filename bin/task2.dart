import 'dart:io';

void main() {
  // 1. Take name and age
  stdout.write("Enter your name: ");
  String? name = stdin.readLineSync();

  // Handle null or empty name
  if (name == null || name.trim().isEmpty) {
    print("Invalid name input.");
    return;
  }
  name = name.trim();

  stdout.write("Enter your age: ");
  String? ageInput = stdin.readLineSync();

  // Handle age input
  if (ageInput == null || ageInput.trim().isEmpty) {
    print("Invalid age input.");
    return;
  }

  int? age;
  try {
    age = int.parse(ageInput.trim());
  } catch (e) {
    print("Invalid age input. Please enter a valid number.");
    return;
  }

  // Check eligibility
  if (age < 18) {
    print("Sorry $name, you are not eligible to register.");
    return;
  }

  // 2. Ask how many numbers
  stdout.write("How many numbers do you want to enter? ");
  String? nInput = stdin.readLineSync();

  if (nInput == null || nInput.trim().isEmpty) {
    print("Invalid input.");
    return;
  }

  int? n;
  try {
    n = int.parse(nInput.trim());
    if (n <= 0) {
      print("Please enter a positive number.");
      return;
    }
  } catch (e) {
    print("Invalid input. Please enter a valid number.");
    return;
  }

  // 3. Take number inputs
  List<int> numbers = [];

  for (int i = 0; i < n; i++) {
    stdout.write("Enter number ${i + 1}: ");
    String? numInput = stdin.readLineSync();

    if (numInput == null || numInput.trim().isEmpty) {
      print("Invalid number input.");
      return;
    }

    try {
      int num = int.parse(numInput.trim());
      numbers.add(num);
    } catch (e) {
      print("Invalid number input. Please enter a valid number.");
      return;
    }
  }

  // 4. Calculate results
  int evenSum = 0;
  int oddSum = 0;
  int largest = numbers[0];
  int smallest = numbers[0];

  for (int number in numbers) {
    // Calculate even/odd sums
    if (number % 2 == 0) {
      evenSum += number;
    } else {
      oddSum += number;
    }

    // Find largest and smallest
    if (number > largest) {
      largest = number;
    }
    if (number < smallest) {
      smallest = number;
    }
  }

  // 5. Print results
  print("\n--- Results ---");
  print("Numbers entered: $numbers");
  print("Sum of even numbers: $evenSum");
  print("Sum of odd numbers: $oddSum");
  print("Largest number: $largest");
  print("Smallest number: $smallest");
}