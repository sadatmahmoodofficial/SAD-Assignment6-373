import 'package:flutter/material.dart';
import 'package:assignment6/profile_page.dart';
import 'package:assignment6/messages_page.dart';
import 'package:assignment6/settings_page.dart';

class HomePage extends StatelessWidget {
  final Function(ThemeMode)? onThemeChanged;

  const HomePage({super.key, this.onThemeChanged});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("HomePage"),
        backgroundColor: Colors.blueGrey,
      ),

      endDrawer: Drawer(
        child: ListView(
          children: [
            const UserAccountsDrawerHeader(
              decoration: BoxDecoration(color: Colors.blueGrey),
              accountName: Text("Name"),
              accountEmail: Text("Email"),
            ),
            ListTile(
              leading: const Icon(Icons.home),
              title: const Text("Homepage"),
              onTap: () {
                // Close the drawer first
                Navigator.of(context).pop();
                // If not already on the home page, you could navigate to it.
                // Here we just ensure the drawer closes and remain on HomePage.
              },
            ),
            const Divider(),
            ListTile(
              leading: const Icon(Icons.person),
              title: const Text("Profile"),
              onTap: () {
                // Close the drawer then navigate to ProfilePage
                Navigator.of(context).pop();
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const ProfilePage(),
                  ),
                );
              },
            ),
          ],
        ),
      ),

      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.blueGrey,
        onPressed: () {},
        child: const Icon(Icons.add),
      ),

      body: Column(
        children: [
          const SizedBox(height: 20),
          SizedBox(
            height: 200,
            child: Image(
              image: AssetImage("assets/images/flutter.png"),
            ),
          ),

          const SizedBox(height: 10),
          const Text(
            "Homepage",
            style: TextStyle(
              fontSize: 25,
              color: Colors.blueGrey,
              fontStyle: FontStyle.italic,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 20),

          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.brown,
                  foregroundColor: Colors.white,
                  fixedSize: const Size(150, 40),
                ),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const ProfilePage(),
                    ),
                  );
                },
                child: const Text("View Profile"),
              ),

              const SizedBox(width: 20),

              ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const MessagesPage(),
                    ),
                  );
                },
                child: const Text("Messages"),
              ),

              const SizedBox(width: 20),

              OutlinedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => SettingsPage(onThemeChanged: onThemeChanged),
                    ),
                  );
                },
                child: const Text("Settings"),
              ),

              const SizedBox(width: 10),

              TextButton(
                onPressed: () async {
                  final messenger = ScaffoldMessenger.of(context);
                  final confirmed = await showDialog<bool>(
                    context: context,
                    builder: (context) => AlertDialog(
                      title: const Text('Confirm Logout'),
                      content: const Text('Are you sure you want to logout?'),
                      actions: [
                        TextButton(
                          onPressed: () => Navigator.of(context).pop(false),
                          child: const Text('Cancel'),
                        ),
                        TextButton(
                          onPressed: () => Navigator.of(context).pop(true),
                          child: const Text('Logout'),
                        ),
                      ],
                    ),
                  );

                  if (confirmed == true) {
                    messenger.showSnackBar(
                      const SnackBar(content: Text('Logged out')),
                    );
                  }
                },
                child: const Text("Logout"),
              ),
            ],
          )
        ],
      ),
    );
  }
}
