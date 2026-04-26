import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Profile")),
      body: LayoutBuilder(
        builder: (context, constraints) {
          final isWide = constraints.maxWidth >= 600;

          final avatar = const CircleAvatar(
            radius: 70,
            backgroundImage: NetworkImage('https://api.dicebear.com/7.x/avataaars/png?seed=Felix'),
          );

          final details = ListView(
            shrinkWrap: true,
            children: const [
              ListTile(leading: Icon(Icons.person), title: Text("Alex User")),
              ListTile(leading: Icon(Icons.email), title: Text("alex@example.com")),
              ListTile(leading: Icon(Icons.settings), title: Text("Preferences")),
            ],
          );

          return isWide
              ? Row(children: [
                  Expanded(child: Center(child: avatar)),
                  const VerticalDivider(),
                  Expanded(flex: 2, child: details),
                ])
              : Column(children: [
                  const SizedBox(height: 30),
                  avatar,
                  const SizedBox(height: 30),
                  Expanded(child: details),
                ]);
        },
      ),
    );
  }
}