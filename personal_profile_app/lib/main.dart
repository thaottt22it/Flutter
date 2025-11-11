import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  ThemeMode _themeMode = ThemeMode.system;

  void _toggleTheme(bool isDarkMode) {
    setState(() {
      _themeMode = isDarkMode ? ThemeMode.dark : ThemeMode.light;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Personal Profile',
      theme: ThemeData(
        brightness: Brightness.light,
        primarySwatch: Colors.blue,
      ),
      darkTheme: ThemeData(
        brightness: Brightness.dark,
        primarySwatch: Colors.blue,
      ),
      themeMode: _themeMode,
      home: ProfileScreen(onThemeChanged: _toggleTheme),
    );
  }
}

class ProfileScreen extends StatelessWidget {
  final Function(bool) onThemeChanged;

  const ProfileScreen({super.key, required this.onThemeChanged});

  @override
  Widget build(BuildContext context) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Personal Profile'),
        actions: [
          Switch(
            value: isDarkMode,
            onChanged: onThemeChanged,
          )
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const CircleAvatar(
              radius: 50,
              backgroundImage: NetworkImage('https://res.cloudinary.com/dehvr55kl/image/upload/v1761814965/549561089_122246127518221485_9202685970832438180_n_w14ues.jpg'), // Placeholder image
            ),
            const SizedBox(height: 16),
            const Text(
              'Xuan Duc',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const Text(
              'Flutter Developer',
              style: TextStyle(fontSize: 16, color: Colors.grey),
            ),
            const SizedBox(height: 24),
            Card(
              elevation: 4,
              margin: const EdgeInsets.symmetric(vertical: 8),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'About Me',
                      style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'I am a passionate Flutter developer with experience in building beautiful and functional mobile applications. I love learning new technologies and contributing to open source projects.',
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            Card(
              elevation: 4,
              margin: const EdgeInsets.symmetric(vertical: 8),
              child: Column(
                children: [
                  const ListTile(
                    title: Text(
                      'Skills',
                      style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                    ),
                  ),
                  const Divider(),
                  const ListTile(
                    leading: Icon(Icons.code),
                    title: Text('Flutter & Dart'),
                  ),
                  const ListTile(
                    leading: Icon(Icons.build),
                    title: Text('Firebase'),
                  ),
                   const ListTile(
                    leading: Icon(Icons.storage),
                    title: Text('REST APIs & State Management'),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Card(
              elevation: 4,
              margin: const EdgeInsets.symmetric(vertical: 8),
              child: Column(
                children: [
                  const ListTile(
                    title: Text(
                      'Social Links',
                      style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                    ),
                  ),
                  const Divider(),
                  ListTile(
                    leading: const Icon(Icons.link),
                    title: const Text('GitHub'),
                    onTap: () {
                      // Add URL launcher logic here
                    },
                  ),
                  ListTile(
                    leading: const Icon(Icons.link),
                    title: const Text('LinkedIn'),
                    onTap: () {
                      // Add URL launcher logic here
                    },
                  ),
                   ListTile(
                    leading: const Icon(Icons.link),
                    title: const Text('Twitter'),
                    onTap: () {
                      // Add URL launcher logic here
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
