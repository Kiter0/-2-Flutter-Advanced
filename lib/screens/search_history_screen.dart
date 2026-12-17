import 'package:flutter/material.dart';
import '../services/search_history_service.dart';

class SearchHistoryScreen extends StatefulWidget {
  final SearchHistoryService? service;

  const SearchHistoryScreen({super.key, this.service});

  @override
  State<SearchHistoryScreen> createState() => _SearchHistoryScreenState();
}

class _SearchHistoryScreenState extends State<SearchHistoryScreen> {
  late final SearchHistoryService _service;
  final TextEditingController _controller = TextEditingController();
  List<String> _history = [];

  @override
  void initState() {
    super.initState();
    _service = widget.service ?? SearchHistoryService();
    _loadHistory();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _loadHistory() async {
    final items = await _service.getAll();
    if (!mounted) return;
    setState(() => _history = items);
  }

  Future<void> _submitQuery() async {
    final text = _controller.text;
    await _service.add(text);
    _controller.clear();
    await _loadHistory();
  }

  Future<void> _removeItem(String query) async {
    await _service.remove(query);
    await _loadHistory();
  }

  Future<void> _clearAll() async {
    await _service.clear();
    await _loadHistory();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Історія пошуку'),
        actions: [
          if (_history.isNotEmpty)
            IconButton(
              icon: const Icon(Icons.delete_sweep),
              tooltip: 'Очистити все',
              onPressed: _clearAll,
            ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _controller,
                    decoration: const InputDecoration(
                      labelText: 'Введіть пошуковий запит',
                      border: OutlineInputBorder(),
                    ),
                    onSubmitted: (_) => _submitQuery(),
                  ),
                ),
                const SizedBox(width: 8),
                ElevatedButton(
                  onPressed: _submitQuery,
                  child: const Text('Пошук'),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Expanded(
              child: _history.isEmpty
                  ? const Center(child: Text('Історія порожня'))
                  : ListView.builder(
                      itemCount: _history.length,
                      itemBuilder: (context, index) {
                        final item = _history[index];
                        return ListTile(
                          leading: const Icon(Icons.history),
                          title: Text(item),
                          trailing: IconButton(
                            icon: const Icon(Icons.close),
                            onPressed: () => _removeItem(item),
                          ),
                          onTap: () {
                            _controller.text = item;
                          },
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}