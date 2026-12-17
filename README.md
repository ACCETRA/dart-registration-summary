# Task 2: Registration and Number Summary

A Dart command-line program for a mobile application development assignment.

1. Asks for your name and age. Anyone under 18 is told they are not eligible
   to register.
2. Asks how many numbers you want to enter, then reads each one.
3. Prints the sum of the even numbers, the sum of the odd numbers, and the
   largest and smallest values.

Empty or non-numeric input is rejected with a message instead of crashing.

## Run it

```bash
dart pub get
dart run bin/task2.dart
```

Example:

```
Enter your name: Ali
Enter your age: 20
How many numbers do you want to enter? 4
Enter number 1: 3
Enter number 2: 8
Enter number 3: -5
Enter number 4: 10

--- Results ---
Numbers entered: [3, 8, -5, 10]
Sum of even numbers: 18
Sum of odd numbers: -2
Largest number: 10
Smallest number: -5
```
