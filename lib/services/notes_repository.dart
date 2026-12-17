import 'dart:convert';
import 'dart:io';
import 'package:path_provider/path_provider.dart';
import '../models/note.dart';

class NotesStorageException implements Exception {
  final String message;
  NotesStorageException(this.message);

  @override
  String toString() => message;
}

class NotesRepository {
  static const String _fileName = 'notes.json';

  Future<File> get _file async {
    final dir = await getApplicationDocumentsDirectory();
    return File('${dir.path}/$_fileName');
  }

  Future<List<Note>> load() async {
    final file = await _file;
    if (!await file.exists()) {
      return [];
    }

    try {
      final content = await file.readAsString();
      if (content.trim().isEmpty) return [];

      final decoded = jsonDecode(content);
      if (decoded is! List) {
        throw NotesStorageException('Файл нотаток пошкоджено: очікувався список.');
      }

      return decoded
          .map((item) => Note.fromJson(item as Map<String, dynamic>))
          .toList()
        ..sort((a, b) => b.updatedAt.compareTo(a.updatedAt));
    } on FormatException {
      throw NotesStorageException(
        'Помилка читання файлу нотаток: пошкоджений формат JSON.',
      );
    } catch (e) {
      if (e is NotesStorageException) rethrow;
      throw NotesStorageException('Не вдалося завантажити нотатки: $e');
    }
  }

  Future<void> save(Note note) async {
    final notes = await load();
    final index = notes.indexWhere((n) => n.id == note.id);

    if (index >= 0) {
      notes[index] = note;
    } else {
      notes.add(note);
    }

    await _writeToFile(notes);
  }

  Future<void> delete(String id) async {
    final notes = await load();
    notes.removeWhere((n) => n.id == id);
    await _writeToFile(notes);
  }

  Future<void> _writeToFile(List<Note> notes) async {
    final file = await _file;
    final jsonString = jsonEncode(notes.map((n) => n.toJson()).toList());
    await file.writeAsString(jsonString);
  }
}