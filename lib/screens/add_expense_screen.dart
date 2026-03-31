import 'package:expense_manager/models/expense_manager_models.dart';
import 'package:expense_manager/providers/expense_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class AddExpenseScreen extends StatefulWidget {
  @override
  State<AddExpenseScreen> createState() => _AddExpenseScreenState();
}

class _AddExpenseScreenState extends State<AddExpenseScreen> {
  final TextEditingController _amountController = TextEditingController();
  String?  _categoryId;
  final TextEditingController _payeeController = TextEditingController();
  final TextEditingController _noteController = TextEditingController();
  DateTime _dateTime = DateTime.now();
  String? _tagId;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          backgroundColor: Theme.of(context).colorScheme.inversePrimary,
          title: Center(child: Text("Add Expense"),),
        ),
      body: Padding(
          padding: EdgeInsets.all(16.0),
          child: Column(
            children: [
              TextField(
                controller: _amountController,
                decoration: InputDecoration(labelText: 'Amount', border: OutlineInputBorder()),
                keyboardType: TextInputType.number,
              ),
              SizedBox(height: 20),
              TextField(
                controller: _payeeController,
                decoration: InputDecoration(labelText: 'Payee', border: OutlineInputBorder()),
              ),
              SizedBox(height: 20),
              TextField(
                controller: _noteController,
                decoration: InputDecoration(labelText: 'Note', border: OutlineInputBorder()),
              ),
              SizedBox(height: 20),
              ListTile(
                title: Text("Date : ${_dateTime.toLocal().toString().split(' ')[0]}"),
                trailing: Icon(Icons.calendar_today),
                onTap: () async{
                 final DateTime? picked = await showDatePicker(
                     context: context,
                     initialDate: _dateTime,
                     firstDate: DateTime(1900),
                     lastDate: DateTime.now()
                 );
                 if(picked !=null && picked != _dateTime){
                   setState(() {
                     _dateTime = picked;
                   });
                 }
                },
              ),
              SizedBox(height: 20),
              Consumer<ExpenseProvider>(
                  builder: (context, provider, child){
                    return DropdownButtonFormField(
                        value: _categoryId,
                        decoration: InputDecoration(
                          border: OutlineInputBorder(),
                          label: Text("Category")
                        ),
                        isExpanded: true,
                        items: provider.categories.map((Category category){
                          return DropdownMenuItem<String>(
                              value: category.id,
                              child: Text(category.name)
                          );
                        }).toList(),
                        onChanged: (String? newValue){
                          setState(() {
                            _categoryId = newValue!;
                          });
                        }
                    );
                  }
              ),
              SizedBox(height: 20),
              Consumer<ExpenseProvider>(
                  builder: (context, provider, child){
                    return DropdownButtonFormField(
                        decoration: InputDecoration(
                          label: Text("Tag"),
                          border: OutlineInputBorder()
                        ),
                        value: _tagId,
                        items: provider.tags.map((Tag tag){
                          return DropdownMenuItem(
                              value: tag.id,
                              child: Text(tag.name)
                          );
                        }).toList(),
                        onChanged: (String? newTag){
                          setState(() {
                            _tagId = newTag;
                          });
                        }
                    );
                  }
              ),
              SizedBox(height: 20),
              SizedBox(height: 250),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Theme.of(context).colorScheme.inversePrimary,
                ),
                onPressed: () => _saveExpense(context),
                child: Text('Save Expense'),
              ),
            ],
          ),
      ),
    );
  }

  void _saveExpense(BuildContext context){
    final expense = Expense(
        id: DateTime.now().microsecondsSinceEpoch.toString(),
        amount: double.parse(_amountController.text),
        categoryId: _categoryId!,
        payee: _payeeController.text,
        note: _noteController.text,
        date: _dateTime,
        tag: _tagId!
    );

    Provider.of<ExpenseProvider>(context, listen: false).addExpense(expense);
    Navigator.of(context).pop();
  }
}