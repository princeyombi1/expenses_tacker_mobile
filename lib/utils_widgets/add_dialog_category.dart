import 'package:flutter/material.dart';

class AddDialogCategory extends StatefulWidget {
  const AddDialogCategory({super.key});

  @override
  State<AddDialogCategory> createState() => _AddDialogCategoryState();
}

class _AddDialogCategoryState extends State<AddDialogCategory> {
  final TextEditingController _nameController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text("Add Category"),
      content: TextField(
        controller: _nameController,
        decoration: InputDecoration(
          label: Text("Category Name")
        ),
      ),
      actions: [
        TextButton(
            onPressed: (){
              Navigator.of(context).pop();
            },
            child: Text("Cancel")
        ),
        ElevatedButton(
            onPressed: (){
              final categoryName = _nameController.text;
              if(categoryName.isNotEmpty){
                //Add Logic
                Navigator.of(context).pop(categoryName);
              }
            }, 
            child: Text("Add")
        )
      ],
    );
  }
}
