import 'package:injectable/injectable.dart';
import 'package:flutter_architech/domain/entities/post.dart';
import 'package:flutter_architech/domain/repositories/post_repository.dart';
import 'package:flutter_architech/data/datasources/remote/api_client.dart';
import 'package:flutter_architech/data/datasources/local/app_database.dart';

@LazySingleton(as: IPostRepository)
class PostRepositoryImpl implements IPostRepository {
  final ApiClient apiClient;
  final AppDatabase database;

  PostRepositoryImpl(this.apiClient, this.database);

  @override
  Future<List<PostEntity>> getPosts() async {
    try {
      // Fetch from remote
      final remotePosts = await apiClient.fetchPosts();
      // Cache locally
      await database.insertPosts(remotePosts);
      return remotePosts;
    } catch (e) {
      // Return cached if remote fails
      final localPosts = await database.getAllPosts();
      if (localPosts.isNotEmpty) {
        return localPosts;
      } else {
        throw Exception('Failed to load posts and no cached data available');
      }
    }
  }
}
