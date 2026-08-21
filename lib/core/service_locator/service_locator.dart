import 'package:api_integrations/core/network/dio_client.dart';
import 'package:api_integrations/services/comment_services.dart';
import 'package:api_integrations/services/post_services.dart';
import 'package:api_integrations/services/product_services.dart';
import 'package:api_integrations/services/todo_services.dart';
import 'package:api_integrations/services/user_services.dart';
import 'package:get_it/get_it.dart';

final sl = GetIt.instance;

Future<void> setupServices() async {
  // dio client
  final dioClient = DioClient();
  sl.registerSingleton<DioClient>(dioClient);

  // post setup
  final postService = PostService(sl<DioClient>());

  sl.registerSingleton<PostService>(postService);

  // users setup
  final userService = UserService(sl<DioClient>());
  sl.registerSingleton<UserService>(userService);

  // Todo
  final todoService = TodoService(sl<DioClient>());
  sl.registerSingleton<TodoService>(todoService);

  // comments
  final commentService = CommentService(sl<DioClient>());
  sl.registerSingleton<CommentService>(commentService);


  // Product api and services
  final productApi = ProductApi();
  sl.registerSingleton<ProductApi>(productApi);
  final productService = ProductService(sl<ProductApi>());
  sl.registerSingleton<ProductService>(productService);

  
}
