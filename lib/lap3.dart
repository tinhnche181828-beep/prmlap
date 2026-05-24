import 'dart:async';
import 'dart:convert';

// =====================================================
// LAB 3 – Advanced Dart Practice Exercises
// =====================================================

Future<void> main() async {
  print("================================================");
  print("EXERCISE 1 - PRODUCT MODEL & REPOSITORY");
  print("================================================");
  await exercise1();

  print("\n================================================");
  print("EXERCISE 2 - USER REPOSITORY WITH JSON");
  print("================================================");
  await exercise2();

  print("\n================================================");
  print("EXERCISE 3 - ASYNC + MICROTASK DEBUGGING");
  print("================================================");
  await exercise3();

  print("\n================================================");
  print("EXERCISE 4 - STREAM TRANSFORMATION");
  print("================================================");
  await exercise4();

  print("\n================================================");
  print("EXERCISE 5 - FACTORY CONSTRUCTOR & CACHE");
  print("================================================");
  exercise5();
}

// =====================================================
// EXERCISE 1 – Product Model & Repository
// =====================================================

// Product model
class Product {
  int id;
  String name;
  double price;

  Product(this.id, this.name, this.price);

  @override
  String toString() {
    return "Product(id: $id, name: $name, price: $price)";
  }
}

// Repository class
class ProductRepository {
  // Fake database
  final List<Product> _products = [
    Product(1, "Laptop", 1200),
    Product(2, "Mouse", 25),
  ];

  // Stream controller
  final StreamController<Product> _controller =
      StreamController<Product>.broadcast();

  // Future method
  Future<List<Product>> getAll() async {
    await Future.delayed(Duration(seconds: 1));
    return _products;
  }

  // Stream method
  Stream<Product> liveAdded() {
    return _controller.stream;
  }

  // Add new product
  void addProduct(Product product) {
    _products.add(product);
    _controller.add(product);
  }
}

Future<void> exercise1() async {
  ProductRepository repo = ProductRepository();

  // Get all products
  List<Product> products = await repo.getAll();

  print("Initial Products:");
  for (var p in products) {
    print(p);
  }

  // Listen to stream
  repo.liveAdded().listen((product) {
    print("New Product Added: $product");
  });

  // Add new product
  repo.addProduct(Product(3, "Keyboard", 50));

  await Future.delayed(Duration(seconds: 1));
}

// =====================================================
// EXERCISE 2 – User Repository with JSON
// =====================================================

// User model
class User {
  String name;
  String email;

  User(this.name, this.email);

  // fromJson constructor
  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      json["name"],
      json["email"],
    );
  }

  @override
  String toString() {
    return "User(name: $name, email: $email)";
  }
}

// Simulate API repository
class UserRepository {
  Future<List<User>> fetchUsers() async {
    await Future.delayed(Duration(seconds: 1));

    // Fake JSON data
    String jsonData = '''
    [
      {"name": "Tinh", "email": "tinh@gmail.com"},
      {"name": "John", "email": "john@gmail.com"}
    ]
    ''';

    // Decode JSON
    List<dynamic> data = jsonDecode(jsonData);

    // Convert to User list
    return data.map((json) => User.fromJson(json)).toList();
  }
}

Future<void> exercise2() async {
  UserRepository repo = UserRepository();

  List<User> users = await repo.fetchUsers();

  print("Users from JSON:");

  for (var user in users) {
    print(user);
  }
}

// =====================================================
// EXERCISE 3 – Async + Microtask Debugging
// =====================================================

Future<void> exercise3() async {
  print("Program Start");

  // Event queue
  Future(() {
    print("Future Event Executed");
  });

  // Microtask queue
  scheduleMicrotask(() {
    print("Microtask Executed");
  });

  print("Program End");

  // Wait to allow async tasks finish
  await Future.delayed(Duration(seconds: 1));

  /*
    Expected Order:
    1. Program Start
    2. Program End
    3. Microtask Executed
    4. Future Event Executed

    Reason:
    Microtasks always execute before event queue tasks.
  */
}

// =====================================================
// EXERCISE 4 – Stream Transformation
// =====================================================

Future<void> exercise4() async {
  // Stream of numbers
  Stream<int> numberStream =
      Stream.fromIterable([1, 2, 3, 4, 5]);

  // Transform stream
  Stream<int> transformedStream = numberStream
      .map((number) => number * number) // square
      .where((number) => number % 2 == 0); // even only

  print("Squared Even Numbers:");

  await for (var value in transformedStream) {
    print(value);
  }
}

// =====================================================
// EXERCISE 5 – Factory Constructors & Cache
// =====================================================

class Settings {
  // Singleton instance
  static final Settings _instance = Settings._internal();

  // Private constructor
  Settings._internal();

  // Factory constructor
  factory Settings() {
    return _instance;
  }
}

void exercise5() {
  Settings a = Settings();
  Settings b = Settings();

  print("Are both instances identical?");
  print(identical(a, b));

  /*
    Expected Output:
    true

    Because factory constructor always
    returns the same singleton instance.
  */
}