import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:review/models/transaction.dart';
import 'package:review/Widgets/new_transaction.dart';
import 'package:review/Widgets/transaction_list.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  runApp(const ExpenseApp());
}

class ExpenseApp extends StatelessWidget {
  const ExpenseApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Expense Tracker',
      theme: ThemeData(
        scaffoldBackgroundColor: Colors.grey.shade100,
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.deepPurple,
            padding: const EdgeInsets.symmetric(
              horizontal: 24,
              vertical: 14,
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
          ),
        ),
      ),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<Transaction> expenses = [];

  @override
  void initState() {
    super.initState();
    loadTransactions();
  }

  Future<void> loadTransactions() async {
    final prefs = await SharedPreferences.getInstance();

    final data = prefs.getString('transactions');

    if (data != null) {
      final List decodedData = jsonDecode(data);

      setState(() {
        expenses = decodedData
            .map((item) => Transaction.fromMap(item))
            .toList();
      });
    }
  }

  Future<void> saveTransactions() async {
    final prefs = await SharedPreferences.getInstance();

    final data = expenses
        .map((transaction) => transaction.toMap())
        .toList();

    await prefs.setString(
      'transactions',
      jsonEncode(data),
    );
  }

  Future<void> openTransactionForm() async {
    await showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(20),
        ),
      ),
      builder: (_) {
        return NewTransaction(
          items: expenses,
        );
      },
    );

    await saveTransactions();

    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Expense Tracker',
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: Colors.deepPurple,
        actions: [
          IconButton(
            onPressed: openTransactionForm,
            icon: const Icon(Icons.add),
            color: Colors.white,
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.amber,
        onPressed: openTransactionForm,
        child: const Icon(Icons.add),
      ),
      body: Padding(
        padding: const EdgeInsets.only(top: 15),
        child: TransactionList(
          items: expenses,
        ),
      ),
    );
  }
}