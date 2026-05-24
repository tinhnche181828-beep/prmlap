

import 'dart:async';

Future<void> main() async {
  print("=================================================");
  print("EXERCISE 1 - BASIC SYNTAX & DATA TYPES");
  print("=================================================");
  exercise1();

  print("\n=================================================");
  print("EXERCISE 2 - COLLECTIONS & OPERATORS");
  print("=================================================");
  exercise2();

  print("\n=================================================");
  print("EXERCISE 3 - CONTROL FLOW & FUNCTIONS");
  print("=================================================");
  exercise3();

  print("\n=================================================");
  print("EXERCISE 4 - INTRO TO OOP");
  print("=================================================");
  exercise4();

  print("\n=================================================");
  print("EXERCISE 5 - ASYNC, NULL SAFETY & STREAMS");
  print("=================================================");
  await exercise5();
}

// ======================================================
// EXERCISE 1 – Basic Syntax & Data Types
// ======================================================

void exercise1() {
  // Declare variables
  int age = 20;
  double height = 1.75;
  String name = "Tinh";
  bool isStudent = true;

  // Print values using string interpolation
  print("Name: $name");
  print("Age: $age");
  print("Height: $height meters");
  print("Student Status: $isStudent");

  // Expression inside interpolation
  print("Next year age: ${age + 1}");
}

// ======================================================
// EXERCISE 2 – Collections & Operators
// ======================================================

void exercise2() {
  // Create a List
  List<int> numbers = [1, 2, 3, 4, 5];

  print("Original List: $numbers");

  // Add element
  numbers.add(6);
  print("After add(): $numbers");

  // Remove element
  numbers.remove(3);
  print("After remove(): $numbers");

  // Access element by index
  print("Element at index 2: ${numbers[2]}");

  // Operators
  int a = 10;
  int b = 5;

  print("Addition: ${a + b}");
  print("Subtraction: ${a - b}");
  print("Equal: ${a == b}");
  print("AND operator: ${(a > b) && (b > 0)}");

  // Ternary operator
  String result = (a > b) ? "a is greater" : "b is greater";
  print(result);

  // Set (unique values only)
  Set<String> fruits = {"Apple", "Banana", "Apple"};
  print("Set values: $fruits");

  // Map (key-value pair)
  Map<String, dynamic> student = {
    "name": "Tinh",
    "age": 20,
    "major": "Software Engineering"
  };

  print("Student Map: $student");
  print("Student name: ${student["name"]}");
}

// ======================================================
// EXERCISE 3 – Control Flow & Functions
// ======================================================

void exercise3() {
  // If/Else example
  int score = 85;

  if (score >= 90) {
    print("Grade: A");
  } else if (score >= 80) {
    print("Grade: B");
  } else if (score >= 70) {
    print("Grade: C");
  } else {
    print("Grade: F");
  }

  // Switch case
  String day = "Monday";

  switch (day) {
    case "Monday":
      print("Start of the week");
      break;

    case "Friday":
      print("Almost weekend");
      break;

    default:
      print("Normal day");
  }

  // Loop using for
  print("\nFor loop:");
  for (int i = 1; i <= 5; i++) {
    print("Count: $i");
  }

  // Loop using for-in
  List<String> colors = ["Red", "Green", "Blue"];

  print("\nFor-in loop:");
  for (String color in colors) {
    print(color);
  }

  // Loop using forEach()
  print("\nforEach loop:");
  colors.forEach((color) {
    print(color);
  });

  // Call functions
  int sumResult = addNumbers(5, 7);
  print("\nNormal Function Result: $sumResult");

  int multiplyResult = multiplyNumbers(4, 3);
  print("Arrow Function Result: $multiplyResult");
}

// Normal function
int addNumbers(int x, int y) {
  return x + y;
}

// Arrow function
int multiplyNumbers(int x, int y) => x * y;

// ======================================================
// EXERCISE 4 – Intro to OOP
// ======================================================

// Parent class
class Car {
  String brand;

  // Constructor
  Car(this.brand);

  // Named constructor
  Car.named(String customBrand) : brand = customBrand;

  // Method
  void displayInfo() {
    print("Car brand: $brand");
  }
}

// Child class
class ElectricCar extends Car {
  int batteryLevel;

  ElectricCar(String brand, this.batteryLevel) : super(brand);

  // Override method
  @override
  void displayInfo() {
    print("Electric Car brand: $brand");
    print("Battery Level: $batteryLevel%");
  }
}

void exercise4() {
  // Create Car object
  Car car1 = Car("Toyota");
  car1.displayInfo();

  // Create object using named constructor
  Car car2 = Car.named("Honda");
  car2.displayInfo();

  // Create ElectricCar object
  ElectricCar tesla = ElectricCar("Tesla", 90);
  tesla.displayInfo();
}

// ======================================================
// EXERCISE 5 – Async, Future, Null Safety & Streams
// ======================================================

Future<void> exercise5() async {
  // Async/Await example
  print("Loading data...");

  String data = await fetchData();

  print("Received: $data");

  // Null Safety
  String? nullableName;

  // Using ??
  print("Nullable value: ${nullableName ?? "Default Name"}");

  // Using !
  String nonNullName = "Dart";
  print("Non-null value length: ${nonNullName!.length}");

  // Stream example
  print("\nStream values:");

  Stream<int> numberStream = countStream();

  await for (int value in numberStream) {
    print("Stream emits: $value");
  }
}

// Future function
Future<String> fetchData() async {
  await Future.delayed(Duration(seconds: 2));
  return "Data loaded successfully";
}

// Stream function
Stream<int> countStream() async* {
  for (int i = 1; i <= 5; i++) {
    await Future.delayed(Duration(seconds: 1));
    yield i;
  }
}