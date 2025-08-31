import 'package:flutter/material.dart';
import 'package:flutter4_g3/model/constants.dart';
import 'package:flutter4_g3/utils/context_extension.dart';
import 'package:flutter4_g3/utils/string_extension.dart';

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: GridView.builder(
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            mainAxisSpacing: 10,
            crossAxisSpacing: 10,
            childAspectRatio: 0.8,
          ),
          itemBuilder: (context, index) => GestureDetector(
            onTap: () {
              context.showSnackbar(employees[index].name);
            },
            child: Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(3),
              ),
              elevation: 1,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CircleAvatar(
                    radius: 32,
                    backgroundColor: Colors.green[100],
                    backgroundImage: employees[index].image != null
                        ? NetworkImage(employees[index].image!)
                        : null,
                    child: employees[index].image == null
                        ? Text(
                            employees[index].name.firstLetters(),
                            style: TextStyle(color: Colors.white),
                          )
                        : null,
                  ),
                  SizedBox(height: 10),
                  Text(
                    employees[index].name,
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  Text(employees[index].position),
                  Text(employees[index].department),
                  SizedBox(height: 10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      IconButton(
                        onPressed: () {},
                        icon: Icon(Icons.call, color: Colors.green),
                      ),
                      IconButton(
                        onPressed: () {},
                        icon: Icon(Icons.email, color: Colors.red),
                      ),
                      IconButton(
                        onPressed: () {},
                        icon: Icon(Icons.location_on, color: Colors.blue),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          itemCount: employees.length,
        ),
      ),
    );
  }
}
