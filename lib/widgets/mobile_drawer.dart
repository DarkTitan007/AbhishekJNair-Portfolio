import 'package:flutter/material.dart';

class MobileDrawer extends StatelessWidget {
  const MobileDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        children: const [
          DrawerHeader(
            child: Text(
              "Abhishek J Nair",
            ),
          ),
          ListTile(
            title: Text("About"),
          ),
          ListTile(
            title: Text("Projects"),
          ),
          ListTile(
            title: Text("Experience"),
          ),
          ListTile(
            title: Text("Skills"),
          ),
          ListTile(
            title: Text("Contact"),
          ),
        ],
      ),
    );
  }
}