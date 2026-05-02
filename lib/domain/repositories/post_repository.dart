import 'package:flutter_architech/domain/entities/post.dart';

abstract class IPostRepository {
  Future<List<PostEntity>> getPosts();
}
