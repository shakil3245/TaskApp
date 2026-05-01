import 'package:get/get.dart';
import '../../../../core/db/database_helper.dart';

class NotesController extends GetxController {
  var notes = [].obs;

  @override
  void onInit() {
    fetchNotes();
    super.onInit();
  }

  Future<void> fetchNotes() async {
    final db = await DatabaseHelper.instance.database;
    notes.value = await db.query('notes');
  }

  Future<void> addNote(String title, String desc) async {
    final db = await DatabaseHelper.instance.database;

    await db.insert('notes', {
      'title': title,
      'description': desc,
    });

    fetchNotes();
  }

  // ✅ DELETE NOTE (ADD THIS)
  Future<void> deleteNote(int id) async {
    final db = await DatabaseHelper.instance.database;

    await db.delete(
      'notes',
      where: 'id = ?',
      whereArgs: [id],
    );

    fetchNotes();
  }
}