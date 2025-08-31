import 'package:flutter/material.dart';
import 'package:flutter4_g3/common_widgets/common_text_field.dart';
import 'package:flutter4_g3/model/constants.dart';
import 'package:flutter4_g3/model/product.dart';

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  double total = 0.0;
  Product? selectedProduct;
  Set<Product> selectedProducts = {};
  final List<String> colsNames = const [
    "Name",
    "Price",
    "Stock",
    "Category",
    "",
    "",
  ];

  final TextEditingController _nameController = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: Container(
        padding: EdgeInsets.all(15),
        height: 100,
        decoration: BoxDecoration(
          boxShadow: [
            BoxShadow(spreadRadius: 1, color: Colors.grey, blurRadius: 3),
          ],
          color: Colors.white,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(20),
            topRight: Radius.circular(20),
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Text('Total selected products:'),
                Spacer(),
                Text('${selectedProducts.length}'),
              ],
            ),
            Row(
              children: [
                Text('Total price:}'),
                Spacer(),
                Text('\$ ${total.toStringAsFixed(2)}'),
              ],
            ),
          ],
        ),
      ),

      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              Text('Select a product:'),
              DropdownButton<Product>(
                isExpanded: true,
                value: selectedProduct,
                items: products
                    .map((e) => DropdownMenuItem(value: e, child: Text(e.name)))
                    .toList(),
                onChanged: (value) {
                  setState(() {
                    selectedProduct = value;
                    selectedProducts.add(value!);
                    total += value.price;
                  });
                },
              ),
              SizedBox(height: 20),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: DataTable(
                  columns: colsNames
                      .map((e) => DataColumn(label: Text(e)))
                      .toList(),
                  rows: selectedProducts
                      .map(
                        (e) => DataRow(
                          cells: [
                            DataCell(Text(e.name)),
                            DataCell(Text(e.price.toString())),
                            DataCell(Text(e.stockQuantity.toString())),
                            DataCell(Text(e.category)),
                            DataCell(
                              IconButton(
                                onPressed: () {
                                  setState(() {
                                    selectedProducts.remove(e);
                                    total -= e.price;
                                  });
                                },
                                icon: Icon(Icons.delete, color: Colors.red),
                              ),
                            ),
                            DataCell(
                              IconButton(
                                onPressed: () {
                                  _showEditDialog(context, e);
                                },
                                icon: Icon(Icons.edit, color: Colors.green),
                              ),
                            ),
                          ],
                        ),
                      )
                      .toList(),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showEditDialog(BuildContext context, Product e) {
    _nameController.text = e.name;
    List<Product> list = selectedProducts.toList();
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Edit'),
        content: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              CommonTextField(
                icon: Icons.edit,
                field: 'Product Name',
                controller: _nameController,
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () {
              if (_formKey.currentState!.validate()) {
                setState(() {
                  var i = list.indexOf(e);
                  list.remove(e);
                  Product updatedProduct = e.copyWith(
                    name: _nameController.text,
                  );

                  list.insert(i, updatedProduct);
                  selectedProducts = list.toSet();
                });
                Navigator.pop(context);
              }
            },
            child: Text('Update'),
          ),
        ],
      ),
    );
  }
}

/*
Alert Dialog
Simple Dialog
About Dialog
Custom Dialog
 */
