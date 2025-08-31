import 'package:flutter/material.dart';
import 'package:flutter4_g3/model/constants.dart';
import 'package:flutter4_g3/model/employee.dart';
import 'package:flutter4_g3/utils/string_extension.dart';

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  bool isChecked = false;
  Employee? groupValue;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            Visibility(
              visible: isChecked,
              maintainSize: true,
              maintainAnimation: true,
              maintainState: true,
              child: Image.network(
                'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTPCnjtYHR-JqDzR0UHJduZ_pHI9LveRmtYug&s',
              ),
            ),
            CheckboxListTile(
              title: Text('show/hide image'),
              subtitle: Text('click to show/hide image'),
              controlAffinity: ListTileControlAffinity.leading,
              value: isChecked,
              checkColor: Colors.blue,
              // fillColor: WidgetStateProperty.resolveWith<Color>((states) {
              //   if (states.contains(WidgetState.selected)) {
              //     return Colors.blue;
              //   } else {
              //     return Colors.white;
              //   }
              // }),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
              side: BorderSide(color: Colors.blue, width: 2),
              onChanged: (value) {
                setState(() {
                  isChecked = value!;
                });
              },
            ),
            Divider(),
            ListView.builder(physics: NeverScrollableScrollPhysics(),
              shrinkWrap: true,
              itemBuilder: (context, index) => RadioListTile<Employee>(title: Text(employees[index].name),
                subtitle: Text(employees[index].position),
                secondary: CircleAvatar(
                  radius: 20,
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
                value: employees[index],
                groupValue: groupValue,
                onChanged: (value) {
                  setState(() {
                    groupValue =value;
                  });
                },
              ),
              itemCount: employees.length,
            ),
          ],
        ),
      ),
    );
  }
}
