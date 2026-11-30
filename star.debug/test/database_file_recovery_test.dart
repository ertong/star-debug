import 'dart:convert';
import 'dart:io';

import 'package:drift/drift.dart' show DatabaseConnection;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:star_debug/db/database.dart';
import 'package:star_debug/db/database_holder.dart';

void main() {
  late Directory dir;
  late String path;

  setUp(() {
    dir = Directory.systemTemp.createTempSync('star_debug_db_');
    path = '${dir.path}/sqlite.db';
  });

  tearDown(() => dir.deleteSync(recursive: true));

  test('missing and empty files are left alone', () {
    expect(DatabaseHolder.moveAsideIfNotDatabase(path), isFalse);
    File(path).writeAsBytesSync([]);
    expect(DatabaseHolder.moveAsideIfNotDatabase(path), isFalse);
    expect(File(path).existsSync(), isTrue);
  });

  test('a valid database is left alone', () async {
    final db = Database.connect(DatabaseConnection(NativeDatabase(File(path))));
    await db.customSelect('PRAGMA user_version').get();
    await db.close();

    expect(DatabaseHolder.moveAsideIfNotDatabase(path), isFalse);
    expect(File('$path.corrupt').existsSync(), isFalse);
  });

  test('a non-SQLite file is moved aside and the database reopens', () async {
    File(path).writeAsBytesSync(List.filled(4096, 0));
    File('$path-wal').writeAsStringSync('stale');
    File('$path.corrupt').writeAsStringSync('older copy');

    expect(DatabaseHolder.moveAsideIfNotDatabase(path), isTrue);
    expect(File(path).existsSync(), isFalse);
    expect(File('$path-wal').existsSync(), isFalse);
    expect(File('$path.corrupt').lengthSync(), 4096);

    final db = Database.connect(DatabaseConnection(NativeDatabase(File(path))));
    final rows = await db.customSelect('PRAGMA user_version').get();
    expect(rows.single.read<int>('user_version'), db.schemaVersion);
    await db.close();
  });

  test('a short text file is not a database', () {
    File(path).writeAsBytesSync(utf8.encode('SQLite'));
    expect(DatabaseHolder.moveAsideIfNotDatabase(path), isTrue);
  });
}
