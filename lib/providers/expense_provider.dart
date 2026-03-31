import 'dart:convert';

import 'package:expense_manager/models/expense_manager_models.dart';
import 'package:flutter/material.dart';
import 'package:localstorage/localstorage.dart';

class ExpenseProvider with ChangeNotifier{
  final LocalStorage storage;

  //INITIALISATION DES DONNES EN VIDE
  List<Expense> _expenses = [];
  List<Category> _categories = [];
  List<Tag> _tags = [];

  //LES ACCESSEURS
  List<Expense> get expenses => _expenses;
  List<Category> get categories => _categories;
  List<Tag> get tags => _tags;

  ExpenseProvider(this.storage){
    _loadExpenseFromStorage();
  }

  //RECUPERATION DE EXPENSE EN LOCAL
  void _loadExpenseFromStorage() {
    var storageExpense = storage.getItem('expenses');
    var storageCategory = storage.getItem('categories');
    var storageTag = storage.getItem('tags');

    if (storageExpense != null) {
      // 1. On décode le String JSON en une Liste
      final List<dynamic> decodedExpenses = jsonDecode(storageExpense);
      // 2. On transforme chaque Map en objet Expense
      _expenses = decodedExpenses.map((item) => Expense.fromJson(item)).toList();
    }
    if (storageCategory != null) {
      final List<dynamic> decodedCategories = jsonDecode(storageCategory);
      _categories = decodedCategories.map((item) => Category.fromJson(item)).toList();
    }
    if (storageTag != null) {
      final List<dynamic> decodedTags = jsonDecode(storageTag);
      _tags = decodedTags.map((item) => Tag.fromJson(item)).toList();
    }

    notifyListeners();
  }
  //SAUVEGARDE EXPENSE EN LOCAL
  void _saveExpenseToLocalStorage(){
    // On sauvegarde toujours, même si c'est vide, pour bien synchroniser les suppressions
    storage.setItem('expenses', jsonEncode(_expenses.map((e) => e.toJson()).toList()));
    storage.setItem('categories', jsonEncode(_categories.map((e) => e.toJson()).toList()));
    storage.setItem('tags', jsonEncode(_tags.map((e)=> e.toJson()).toList()));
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

  //AJOUTER CATEGORIE
  void AddCategory(Category category){
    _categories.add(category);
    _saveExpenseToLocalStorage();
    notifyListeners();
  }
  //SUPPRIMER CATEGORIE
  void removeCategory(String id){
    _categories.removeWhere((item) => item.id == id);
    _saveExpenseToLocalStorage();
    notifyListeners();
  }
  //METTER A JOUUR CATEGORIE
  void updateCategory(Category updatedCategory){
    final index = _categories.indexWhere((item) => item.id == updatedCategory.id);
    if(index != -1){
      _categories[index] = updatedCategory;
    }else{
      _categories.add(updatedCategory);
    }
    _saveExpenseToLocalStorage();
    notifyListeners();
  }

  //AJOUTER TAG
  void AddTag(Tag tag){
    _tags.add(tag);
    _saveExpenseToLocalStorage();
    notifyListeners();
  }
  //SUPPRIMER TAG
  void removeTag(String id){
    _tags.removeWhere((item) => item.id == id);
    _saveExpenseToLocalStorage();
    notifyListeners();
  }
  //METTER A JOUUR TAG
  void updateTag(Tag updatedTag){
    final index = _tags.indexWhere((item) => item.id == updatedTag.id);
    if(index != -1){
      _tags[index] = updatedTag;
    }else{
      _tags.add(updatedTag);
    }
    _saveExpenseToLocalStorage();
    notifyListeners();
  }

  List<Expense> getExpenseByCategrories(String category){
    return _expenses.where((expense) => expense.categoryId == category).toList();
  }

}