import 'package:expense_manager/models/expense_manager_models.dart';
import 'package:expense_manager/providers/expense_provider.dart';
import 'package:expense_manager/screens/add_category_screen.dart';
import 'package:expense_manager/screens/add_expense_screen.dart';
import 'package:expense_manager/screens/add_tag_screen.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});
  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
        length: 2,
        child: Scaffold(
          drawer: Drawer(
            child: ListView(
              children: [
                DrawerHeader(
                    child: Text("Menu")
                ),
                ListTile(
                  leading: Icon(Icons.category),
                  title: Text("Manage Categories"),
                  onTap: (){
                    Navigator.push(context,
                      MaterialPageRoute(builder: (context) => AddCategoryScreen())
                    );
                  },
                ),
                ListTile(
                  leading: Icon(Icons.tag),
                  title: Text("Manage Tags"),
                  onTap: (){
                    Navigator.push(context,
                        MaterialPageRoute(builder: (context) => AddTagScreen())
                    );
                  },
                ),
              ],
            ),
          ),
          appBar: AppBar(
            backgroundColor: Theme.of(context).colorScheme.inversePrimary,
            title: Center(child: Text(widget.title),),
            bottom: TabBar(
                tabs: [
                  Tab(text: "By Date",),
                  Tab(text: "By Category",),
                ]
            ),
          ),
          body: TabBarView(
              children: [
                // À l'intérieur du TabBarView, pour le premier enfant (Date Content) :
                Consumer<ExpenseProvider>(
                  builder: (context, provider, child) {
                    final allExpenses = provider.expenses; // Récupère toutes les dépenses
                    final categories = provider.categories;

                    // Trier par date décroissante (plus récent en haut)
                    allExpenses.sort((a, b) => b.date.compareTo(a.date));

                    // Groupement
                    Map<String, List<Expense>> expensesByDate = {};
                    final DateFormat formatter = DateFormat.yMMMMd('fr_FR');
                    for (var expense in allExpenses) {
                      String formattedDate = formatter.format(expense.date);

                      if (expensesByDate[formattedDate] == null) {
                        expensesByDate[formattedDate] = [];
                      }
                      expensesByDate[formattedDate]!.add(expense);
                    }

                    final dateKeys = expensesByDate.keys.toList();

                    if (dateKeys.isEmpty) {
                      return const Center(child: Text("Aucune dépense pour le moment"));
                    }

                    return ListView.builder(
                      itemCount: dateKeys.length,
                      itemBuilder: (context, index) {
                        String date = dateKeys[index];
                        List<Expense> dayExpenses = expensesByDate[date]!;
                        double dayTotal = dayExpenses.fold(0, (sum, e) => sum + e.amount);

                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // En-tête du Jour
                            Container(
                              width: double.infinity,
                              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                              color: Colors.blueGrey.withOpacity(0.1),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    date,
                                    style: const TextStyle(fontWeight: FontWeight.bold),
                                  ),
                                  Text(
                                    "${dayTotal.toStringAsFixed(0)} FCFA",
                                    style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.blue),
                                  ),
                                ],
                              ),
                            ),
                            // Liste des dépenses du jour avec Dismissible
                            ...dayExpenses.map((expense) {
                              return Dismissible(
                                key: Key(expense.id),
                                direction: DismissDirection.endToStart,
                                background: Container(
                                  alignment: Alignment.centerRight,
                                  padding: const EdgeInsets.symmetric(horizontal: 20),
                                  color: Colors.red,
                                  child: const Icon(Icons.delete, color: Colors.white),
                                ),
                                child: ListTile(
                                  title: Text(expense.payee),

                                  subtitle: Text(
                                    'Categorie : ${categories.firstWhere((cat) =>
                                    cat.id == expense.categoryId).name}'
                                  ),
                                  trailing: Text("${expense.amount.toStringAsFixed(0)} FCFA"),
                                ),
                              );
                            }),
                            const Divider(), // Ligne de séparation entre les jours
                          ],
                        );
                      },
                    );
                  },
                ),
                Consumer<ExpenseProvider>(
                    builder: (context, provider, child) {
                      final categories = provider.categories;
                      Map<String, List<Expense>> expensesByCategory = {};
                      for(var category in categories){
                        final list = provider.getExpenseByCategrories(category.id);
                        if(list.isNotEmpty){
                          expensesByCategory[category.name] = list;
                        }
                      }
                      final categoryKeys = expensesByCategory.keys.toList();
                      double totalExpenses = expensesByCategory.values.expand((list) => list)
                          .fold(0.0, (sum, expense) => sum + expense.amount);

                      return Column(
                        children: [
                          Expanded(
                              child: ListView.builder(
                                itemCount: categoryKeys.length,
                                itemBuilder: (context, index) {
                                  String categoryName = categoryKeys[index];
                                  final expenses = expensesByCategory[categoryName] ?? [];
                                  double subTotal = expenses.fold(0.0, (sum, item) => sum + item.amount);
                                  return Column(
                                    children: [
                                      Padding(
                                        padding: const EdgeInsets.all(16.0),
                                        child: Text(
                                          '${categoryName.toUpperCase()} - Total : ${subTotal}',
                                          style: const TextStyle(
                                            fontSize: 18,
                                            fontWeight: FontWeight.bold,
                                            color: Colors.blueGrey,
                                          ),
                                        ),
                                      ),
                                      ...(expenses ?? []).map((expense){
                                        return Dismissible(
                                            key: Key(expense.id),
                                            direction: DismissDirection.endToStart,
                                            background: Container(
                                              alignment: Alignment.centerRight,
                                              padding: const EdgeInsets.symmetric(horizontal: 20),
                                              color: Colors.red,
                                              child: const Icon(Icons.delete, color: Colors.white),
                                            ),
                                            onDismissed: (direction){
                                              provider.removeExpense(expense.id);
                                              ScaffoldMessenger.of(context).showSnackBar(
                                                SnackBar(content: Text("${expense.payee} supprimé")),
                                              );
                                            },
                                            child: ListTile(
                                              leading: CircleAvatar(child: Icon(Icons.monetization_on_sharp),),
                                              title: Text(expense.payee),
                                              subtitle: Text("${expense.date.day}/${expense.date.month}/${expense.date.year}"),
                                              trailing: Text(
                                                "${expense.amount} FCFA",
                                                style: const TextStyle(fontWeight: FontWeight.w600),
                                              ),
                                            )
                                        );
                                      }),
                                    ],
                                  );
                                },
                              )
                          ),
                          Container(
                            width: double.infinity,
                            margin: const EdgeInsets.all(16),
                            padding: const EdgeInsets.all(20),
                            decoration: BoxDecoration(
                              color: Theme.of(context).colorScheme.primaryContainer,
                              borderRadius: BorderRadius.circular(15),
                            ),
                            child: Column(
                              children: [
                                const Text("Dépenses Totales", style: TextStyle(fontSize: 16)),
                                Text(
                                  "${totalExpenses.toStringAsFixed(0)} FCFA",
                                  style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                                ),
                              ],
                            ),
                          ),
                        ],
                      );
                    }
                )
              ]
          ),
          floatingActionButton: FloatingActionButton(
              onPressed: (){
                Navigator.push(context,
                    MaterialPageRoute(builder: (context) => AddExpenseScreen())
                );
              },
              child: Icon(Icons.add),
          ),
        )
    );
  }
}