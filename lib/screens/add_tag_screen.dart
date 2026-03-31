import 'package:expense_manager/models/expense_manager_models.dart';
import 'package:expense_manager/providers/expense_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class AddTagScreen extends StatefulWidget {
  @override
  State<AddTagScreen> createState() => _AddTagScreenState();
}

class _AddTagScreenState extends State<AddTagScreen> {


  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          backgroundColor: Theme.of(context).colorScheme.inversePrimary,
          title: Center(child: Text("Manage Tag"),),
        ),
      body: Consumer<ExpenseProvider>(
          builder: (context, provider, child){
            return ListView.builder(
              itemCount: provider.tags.length,
                itemBuilder: (context, index){
                  final tag = provider.tags[index];
                  return ListTile(
                    title: Text(tag.name),
                    trailing: IconButton(
                        onPressed: (){
                          provider.removeCategory(tag.id);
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
          _showAddTagDialog(context);
        },
        child: Icon(Icons.add),
        tooltip: 'Add Category',
      ),
    );
  }

  void _showAddTagDialog(BuildContext context){
    final TextEditingController _tagNameController = TextEditingController();
    showDialog(
        context: context,
        builder: (context){
          return AlertDialog(
            title: Text("Add Tag"),
            content: TextField(
              controller: _tagNameController,
              decoration: InputDecoration(labelText: 'Tag Name'),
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
                  final name = _tagNameController.text.trim();
                  if (name.isNotEmpty) {
                    final tag = Tag(
                      id: DateTime.now().millisecondsSinceEpoch.toString(),
                      name: name,
                    );
                    Provider.of<ExpenseProvider>(context, listen: false).AddTag(tag);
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