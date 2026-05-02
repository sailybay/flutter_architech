import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:flutter_architech/data/models/post_model.dart';

abstract class ApiClient {
  Future<List<PostModel>> fetchPosts();
}

@LazySingleton(as: ApiClient)
class ApiClientImpl implements ApiClient {
  final Dio dio;

  ApiClientImpl(this.dio);

  @override
  Future<List<PostModel>> fetchPosts() async {
    final response = await dio.get(
      'https://jsonplaceholder.typicode.com/posts',
    );
    if (response.statusCode == 200) {
      final List data = response.data;
      return data.map((json) => PostModel.fromJson(json)).toList();
    } else {
      throw Exception('Failed to load posts');
    }
  }
}
