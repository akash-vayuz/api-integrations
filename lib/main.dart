import 'package:api_integrations/core/service_locator/service_locator.dart';
import 'package:api_integrations/core/theme/app_theme.dart';
import 'package:api_integrations/provider/comment_provider.dart';
import 'package:api_integrations/provider/post_provider.dart';
import 'package:api_integrations/provider/product_provider.dart';
import 'package:api_integrations/provider/todo_provider.dart';
import 'package:api_integrations/provider/user_provider.dart';
import 'package:api_integrations/services/comment_services.dart';
import 'package:api_integrations/services/post_services.dart';
import 'package:api_integrations/services/product_services.dart';
import 'package:api_integrations/services/todo_services.dart';
import 'package:api_integrations/services/user_services.dart';
import 'package:api_integrations/veiw/home/dashboard_screen.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await setupServices();

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => PostProvider(sl<PostService>())),
        ChangeNotifierProvider(create: (_) => UserProvider(sl<UserService>())),
        ChangeNotifierProvider(create: (_) => TodoProvider(sl<TodoService>())),
        ChangeNotifierProvider(create: (_) => CommentProvider(sl<CommentService>())),
        ChangeNotifierProvider(create: (_) => ProductProvider(sl<ProductService>())),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Api Integrations',
      theme: AppTheme.lightTheme,
      debugShowCheckedModeBanner: false,
      home: const DashboardScreen(),
    );
  }
}
