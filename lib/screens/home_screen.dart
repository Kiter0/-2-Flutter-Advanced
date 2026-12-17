import 'package:flutter/material.dart';
import 'search_history_screen.dart';
import 'notes_screen.dart';
import 'users_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Модульний контроль 2')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            child: ListTile(
              leading: const Icon(Icons.history),
              title: const Text('Завдання 1: Історія пошуку'),
              subtitle: const Text('SharedPreferences'),
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const SearchHistoryScreen()),
              ),
            ),
          ),
          Card(
            child: ListTile(
              leading: const Icon(Icons.note),
              title: const Text('Завдання 2: Нотатки у файлі'),
              subtitle: const Text('path_provider + JSON'),
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const NotesScreen()),
              ),
            ),
          ),
          Card(
            child: ListTile(
              leading: const Icon(Icons.people),
              title: const Text('Завдання 3: Користувачі'),
              subtitle: const Text('HTTP + таймаут + офлайн-кеш'),
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const UsersScreen()),
              ),
            ),
          ),
        ],
      ),
    );
  }
}