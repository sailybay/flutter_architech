import 'dart:io';
import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as p;
import 'package:injectable/injectable.dart';
import 'package:flutter_architech/data/models/post_model.dart';

part 'app_database.g.dart';

class PostsTable extends Table {
  IntColumn get id => integer()();
  IntColumn get userId => integer()();
  TextColumn get title => text()();
  TextColumn get body => text()();

  @override
  Set<Column> get primaryKey => {id};
}

@DriftDatabase(tables: [PostsTable])
@lazySingleton
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());

  @override
  int get schemaVersion => 1;

  Future<void> insertPosts(List<PostModel> posts) async {
    await batch((batch) {
      batch.insertAll(
        postsTable,
        posts
            .map(
              (post) => PostsTableCompanion.insert(
                id: Value(post.id),
                userId: post.userId,
                title: post.title,
                body: post.body,
              ),
            )
            .toList(),
        mode: InsertMode.insertOrReplace,
      );
    });
  }

  Future<List<PostModel>> getAllPosts() async {
    final records = await select(postsTable).get();
    return records
        .map(
          (record) => PostModel(
            id: record.id,
            userId: record.userId,
            title: record.title,
            body: record.body,
          ),
        )
        .toList();
  }
}

LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    final dbFolder = await getApplicationDocumentsDirectory();
    final file = File(p.join(dbFolder.path, 'db.sqlite'));
    return NativeDatabase.createInBackground(file);
  });
}
