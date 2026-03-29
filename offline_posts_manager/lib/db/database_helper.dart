import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';
import '../models/post.dart';

class DatabaseHelper {
  DatabaseHelper._internal();

  static final DatabaseHelper instance = DatabaseHelper._internal();
  static Database? _database;

  /// Get database instance safely.
  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initializeDatabase();
    return _database!;
  }

  /// Initialize SQLite database.
  Future<Database> _initializeDatabase() async {
    try {
      final dbPath = await getDatabasesPath();
      final path = join(dbPath, 'offline_posts_manager.db');

      return await openDatabase(path, version: 1, onCreate: _createDatabase);
    } catch (e) {
      throw Exception('Database initialization failed: $e');
    }
  }

  /// Create posts table when database is first created.
  Future<void> _createDatabase(Database db, int version) async {
    await db.execute('''
      CREATE TABLE posts (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        title TEXT NOT NULL,
        content TEXT NOT NULL,
        author TEXT NOT NULL,
        created_at TEXT NOT NULL
      )
    ''');
  }

  /// Insert a new post.
  Future<int> insertPost(Post post) async {
    try {
      final db = await database;
      return await db.insert(
        'posts',
        post.toMap(),
        conflictAlgorithm: ConflictAlgorithm.replace,
      );
    } catch (e) {
      throw Exception('Failed to insert post: $e');
    }
  }

  /// Get all posts ordered by newest first.
  Future<List<Post>> getAllPosts() async {
    try {
      final db = await database;
      final result = await db.query('posts', orderBy: 'id DESC');

      return result.map((row) => Post.fromMap(row)).toList();
    } catch (e) {
      throw Exception('Failed to fetch posts: $e');
    }
  }

  /// Get one post by ID.
  Future<Post?> getPostById(int id) async {
    try {
      final db = await database;
      final result = await db.query(
        'posts',
        where: 'id = ?',
        whereArgs: [id],
        limit: 1,
      );

      if (result.isEmpty) return null;
      return Post.fromMap(result.first);
    } catch (e) {
      throw Exception('Failed to fetch post details: $e');
    }
  }

  /// Update an existing post.
  Future<int> updatePost(Post post) async {
    try {
      final db = await database;
      return await db.update(
        'posts',
        post.toMap(),
        where: 'id = ?',
        whereArgs: [post.id],
      );
    } catch (e) {
      throw Exception('Failed to update post: $e');
    }
  }

  /// Delete a post.
  Future<int> deletePost(int id) async {
    try {
      final db = await database;
      return await db.delete('posts', where: 'id = ?', whereArgs: [id]);
    } catch (e) {
      throw Exception('Failed to delete post: $e');
    }
  }
}
