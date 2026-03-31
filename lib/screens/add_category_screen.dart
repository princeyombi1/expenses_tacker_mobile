import 'package:expense_manager/models/expense_manager_models.dart';
import 'package:expense_manager/providers/expense_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class AddCategoryScreen extends StatefulWidget {
  @override
  State<AddCategoryScreen> createState() => _AddCategoryScreenState();
}

class _AddCategoryScreenState extends State<AddCategoryScreen> {


  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          backgroundColor: Theme.of(context).colorScheme.inversePrimary,
          title: Center(child: Text("Manage Category"),),
        ),
      body: Consumer<ExpenseProvider>(
          builder: (context, provider, child){
            return ListView.builder(
              itemCount: provider.categories.length,
                itemBuilder: (context, index){
                  final category = provider.categories[index];
                  return ListTile(
                    title: Text(category.name),
                    trailing: IconButton(
                        onPressed: (){
                          provider.removeCategory(category.id);
                        },
                        icon: Icon(Icons.delete)
                    ),
                  );
                }
            );
          }
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          _showAddCategoryDialog(context);
        },
        child: Icon(Icons.add),
        tooltip: 'Add Category',
      ),
    );
  }

  void _showAddCategoryDialog(BuildContext context){
    final TextEditingController _categoryNameController = TextEditingController();
    showDialog(
        context: context,
        builder: (context){
          return AlertDialog(
            title: Text("Add Category"),
            content: TextField(
              controller: _categoryNameController,
              decoration: InputDecoration(labelText: 'Category Name'),
            ),
            actions: [
              TextButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                child: Text('Cancel'),
              ),
              TextButton(
                onPressed: () {
                  final name = _categoryNameController.text.trim();
                  if (name.isNotEmpty) {
                    final category = Category(
                      id: DateTime.now().millisecondsSinceEpoch.toString(),
                      name: name,
                    );
                    Provider.of<ExpenseProvider>(context, listen: false).AddCategory(category);
                    Navigator.pop(context);
                  }
                },
                child: const Text('Add'),
              ),
            ],
          );
        }
    );
  }

}