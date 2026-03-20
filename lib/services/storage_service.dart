import 'dart:convert';
import 'dart:typed_data';

import 'package:firebase_storage/firebase_storage.dart';

import '../models/storage_item.dart';

class StorageService {
  StorageService({FirebaseStorage? storage})
      : _storage = storage ?? FirebaseStorage.instance;

  final FirebaseStorage _storage;
  static const String _folder = 'menu-notes';

  Future<List<StorageItem>> listItems() async {
    final result = await _storage.ref(_folder).listAll();
    final items = <StorageItem>[];

    for (final ref in result.items) {
      final url = await ref.getDownloadURL();
      items.add(StorageItem(path: ref.fullPath, name: ref.name, downloadUrl: url));
    }

    return items;
  }

  Future<void> createItem({
    required String fileName,
    required String content,
  }) async {
    final ref = _storage.ref('$_folder/$fileName.txt');
    final bytes = Uint8List.fromList(utf8.encode(content));
    await ref.putData(bytes, SettableMetadata(contentType: 'text/plain'));
  }

  Future<void> updateItem({
    required String path,
    required String content,
  }) async {
    final ref = _storage.ref(path);
    final bytes = Uint8List.fromList(utf8.encode(content));
    await ref.putData(bytes, SettableMetadata(contentType: 'text/plain'));
  }

  Future<String> readItem(String path) async {
    final ref = _storage.ref(path);
    final bytes = await ref.getData();
    return utf8.decode(bytes ?? Uint8List(0));
  }

  Future<void> deleteItem(String path) async {
    await _storage.ref(path).delete();
  }
}
