import 'package:flutter_architech/domain/entities/post.dart';
import 'package:flutter_architech/domain/repositories/post_repository.dart';
import 'package:injectable/injectable.dart';

@injectable
class GetPostsUseCase {
  final IPostRepository repository;

  GetPostsUseCase(this.repository);

  Future<List<PostEntity>> call() async {
    return await repository.getPosts();
  }
}
