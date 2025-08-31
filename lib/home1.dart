import 'package:flutter/material.dart';
import 'package:flutter4_g3/ui_model/ui_constants.dart';

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: drawerItems[selectedIndex].route,
      drawer: Drawer(
        child: Column(
          children: [
            DrawerHeader(
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: NetworkImage(
                    'https://img.freepik.com/premium-vector/abstract-vector-art-gradient-colorful-background_1020765-3836.jpg?semt=ais_hybrid&w=740&q=80',
                  ),
                  fit: BoxFit.cover,
                ),
              ),
              child: SizedBox(
                width: double.infinity,
                child: Column(
                  children: [
                    CircleAvatar(
                      radius: 40,
                      backgroundImage: NetworkImage(
                        'https://avatars.githubusercontent.com/u/99846249?v=4',
                      ),
                    ),
                    SizedBox(height: 10),
                    Text(
                      'John Doe',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            ListView.separated(
              shrinkWrap: true,
              separatorBuilder: (context, index) =>
                  index == 3 ? Divider(endIndent: 30, indent: 30) : SizedBox(),
              itemBuilder: (context, index) => ListTile(
                selectedTileColor: selectedIndex == drawerItems[index].index
                    ? Colors.red[100]
                    : null,
                selected: selectedIndex == drawerItems[index].index,
                selectedColor: Colors.red,
                onTap: () {
                  setState(() {
                    selectedIndex = drawerItems[index].index;
                  });
                  Navigator.pop(context);
                },
                leading: Icon(drawerItems[index].icon),
                title: Text(drawerItems[index].title),
                trailing: Icon(Icons.arrow_forward_ios, size: 15),
              ),
              itemCount: drawerItems.length - 1,
            ),
            Spacer(),
            ListTile(
              contentPadding: EdgeInsets.only(bottom: 30, left: 20),
              onTap: () {},
              leading: Icon(drawerItems[drawerItems.length - 1].icon),
              title: Text(drawerItems[drawerItems.length - 1].title),
            ),
          ],
        ),
      ),
    );
  }
}
