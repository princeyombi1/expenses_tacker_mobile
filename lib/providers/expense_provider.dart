import 'dart:convert';

import 'package:expense_manager/models/expense_manager_models.dart';
import 'package:flutter/material.dart';
import 'package:localstorage/localstorage.dart';

class ExpenseProvider with ChangeNotifier{
  final LocalStorage storage;

  List<Expense> _expenses = [];
  List<Expense> get expenses => _expenses;

  ExpenseProvider(this.storage){
    _loadExpenseFromStorage();
  }
  //RECUPERATION DE EXPENSE EN LOCAL
  void _loadExpenseFromStorage() {
    var storageExpense = storage.getItem('expenses');
    if(storageExpense != null){
      _expenses = List<Expense>.from(
          (storageExpense as List).map((item) => Expense.fromJson(item))
      );
    }
    notifyListeners();
  }
  //SAUVEGARDE EXPENSE EN LOCAL
  void _saveExpenseToLocalStorage(){
    storage.setItem('expenses', jsonEncode(_expenses.map((e) => e.toJson()).toList()));
  }

  //AJOUTER DEPENSE
  void addExpense(Expense expense){
    _expenses.add(expense);
    _saveExpenseToLocalStorage();
    notifyListeners();
  }
  //SUPPRIMER DEPENSE
  void removeExpense(String id){
    _expenses.removeWhere((item) => item.id == id);
    _saveExpenseToLocalStorage();
    notifyListeners();
  }
  //METTER A JOUUR DEPENSE
  void updateExpense(Expense updatedExpense){
    final index = _expenses.indexWhere((item) => item.id == updatedExpense.id);
    if(index != -1){
      _expenses[index] = updatedExpense;
    }else{
      _expenses.add(updatedExpense);
    }
    _saveExpenseToLocalStorage();
    notifyListeners();
  }

}