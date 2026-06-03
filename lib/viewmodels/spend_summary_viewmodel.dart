import 'package:flutter/material.dart';
import '../models/transaction.dart';
import '../models/category.dart';

class SpendSummaryViewModel extends ChangeNotifier {
  final List<Category> _categories = [
    Category(
      id: 'c1',
      name: 'Food',
      icon: Icons.fastfood,
      color: Colors.orange,
      amount: 250.00,
    ),
    Category(
      id: 'c2',
      name: 'Travel',
      icon: Icons.flight,
      color: Colors.blue,
      amount: 430.50,
    ),
    Category(
      id: 'c3',
      name: 'Shopping',
      icon: Icons.shopping_bag,
      color: Colors.purple,
      amount: 150.99,
    ),
    Category(
      id: 'c4',
      name: 'Health',
      icon: Icons.local_hospital,
      color: Colors.red,
      amount: 85.00,
    ),
    Category(
      id: 'c5',
      name: 'Bills',
      icon: Icons.receipt,
      color: Colors.green,
      amount: 320.00,
    ),
  ];

  final List<Transaction> _transactions = [
    Transaction(
      id: 't1',
      title: 'Groceries',
      amount: 45.50,
      date: DateTime.now().subtract(const Duration(days: 1)),
      categoryId: 'c1',
    ),
    Transaction(
      id: 't2',
      title: 'Flight Ticket',
      amount: 250.00,
      date: DateTime.now().subtract(const Duration(days: 2)),
      categoryId: 'c2',
    ),
    Transaction(
      id: 't3',
      title: 'New Shoes',
      amount: 89.99,
      date: DateTime.now().subtract(const Duration(days: 3)),
      categoryId: 'c3',
    ),
    Transaction(
      id: 't4',
      title: 'Pharmacy',
      amount: 25.00,
      date: DateTime.now().subtract(const Duration(days: 4)),
      categoryId: 'c4',
    ),
    Transaction(
      id: 't5',
      title: 'Electric Bill',
      amount: 120.00,
      date: DateTime.now().subtract(const Duration(days: 5)),
      categoryId: 'c5',
    ),
    Transaction(
      id: 't6',
      title: 'Restaurant',
      amount: 65.20,
      date: DateTime.now().subtract(const Duration(days: 6)),
      categoryId: 'c1',
    ),
    Transaction(
      id: 't7',
      title: 'Uber',
      amount: 15.00,
      date: DateTime.now().subtract(const Duration(days: 7)),
      categoryId: 'c2',
    ),
  ];

  double get totalSpentThisMonth {
    double total = 0.0;
    for (var item in _transactions) {
      total += item.amount;
    }
    return total;
  }

  double get percentageChange => -12.5; // Dummy percentage change

  List<Category> get categories => [..._categories];

  List<Transaction> get recentTransactions => [..._transactions];

  Category getCategoryById(String id) {
    return _categories.firstWhere((cat) => cat.id == id);
  }
}
