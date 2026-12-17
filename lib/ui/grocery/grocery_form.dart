import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:grocery_project/models/grocery.dart';
import 'package:grocery_project/ui/grocery/grocery_screen.dart';
import '../../service/grocery_service.dart';

class GroceryForm extends StatefulWidget {
  const GroceryForm({super.key});

  @override
  State<GroceryForm> createState() => _GroceryFormState();
}

class _GroceryFormState extends State<GroceryForm> {
  // ============================ Title ============================
  String itenName = "";
  bool get showMessage => itenName.isNotEmpty;
  bool get isValueValid => itenName.length >= 5 && itenName.contains("ronan");
  String get messageText => isValueValid ? "Valid" : "5 chars min and should contain ronan";
  Color get messageColor => isValueValid ? Colors.green : Colors.red;

  // ============================ Quantity ============================
  int quantity = 0;
  bool showQuantityMessage = false;
  bool get isQuantityValid => quantity >= 5 && quantity <= 10;
  String get quantityWarning => isQuantityValid ? "Valid" : "Quantity must be between 5-10";
  Color get quantityColor => isQuantityValid? Colors.green : Colors.red;

  // TODO Task 2.1 : add the quantity state + its validation (between 5 and 10)
  void addQuantity(String newQuantity){
    setState(() {
      quantity = int.tryParse(newQuantity) ?? 0;
      showQuantityMessage = newQuantity.isNotEmpty;
    });
  }

  // TODO Task 2.2 : add the selected category state
  GroceryCategory category = GroceryCategory.fruit;

  // TODO Task 2.3 : add a getter isFormValid
  bool get isFormValid => (isValueValid && isQuantityValid);

  void onCreate() {
    // TODO Task 2.4 :
    //  1 - Create a grocery with the name, quantity and category
    Grocery newGrocery = Grocery(name: itenName, quantity: quantity, category: category);
    //  2 - Send it back to the GroceryScreen and close the form
    Navigator.pop<Grocery>(context, newGrocery);
  }

  void onCancel() {
    // Close the modal
    Navigator.pop(context);
  }

  void onNameChanged(String newValue) {
    setState(() {
      itenName = newValue;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text("Add a new item", style: TextStyle(fontSize: 20)),
          TextField(
            decoration: InputDecoration(label: Text("Title")),
            onChanged: onNameChanged,
          ),
          if (showMessage)
            Text(messageText, style: TextStyle(color: messageColor)),

          // TODO Task 2.1 : add the quantity TextField (digits only) + its message
          TextField(
            decoration: InputDecoration(label: Text("Quantity")),
            onChanged: addQuantity,
            inputFormatters: [FilteringTextInputFormatter.digitsOnly],
          ),
          if (showQuantityMessage) Text(quantityWarning, style:  TextStyle(color: quantityColor)),

          // TODO Task 2.2 : add the category DropdownButton
          DropdownButton<GroceryCategory>(
            value: category,
            items: [
              for(int i = 0; i < GroceryCategory.values.length; i++)
                DropdownMenuItem(
                  value: GroceryCategory.values[i],
                  child:  Row(
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(10),
                        child: SizedBox.square(
                          dimension: 20,
                          child: ColoredBox(color: GroceryCategory.values[i].color),
                        ),
                      ),

                      Text(GroceryCategory.values[i].label),
                    ],
                  )
                )
            ],
            onChanged: (value) {
              setState(() {
                category = value!;
              });
            },
          ),

          Spacer(),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              ElevatedButton(onPressed: onCancel, child: Text("Cancel")),
              SizedBox(width: 10),
              // TODO Task 2.3 : disable this button when the form is invalid
              ElevatedButton(onPressed: isFormValid ? onCreate : null, child: Text("Create")),
            ],
          ),
        ],
      ),
    );
  }
}
