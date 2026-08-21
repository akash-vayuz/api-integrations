import 'package:api_integrations/components/error_veiw.dart';
import 'package:api_integrations/provider/user_provider.dart';
import 'package:api_integrations/veiw/users/add_user_screen.dart';
import 'package:api_integrations/veiw/users/users_details_screen.dart';
import 'package:api_integrations/veiw/users/widget/user_card.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class UserListScreen extends StatefulWidget {
  const UserListScreen({super.key});

  @override
  State<UserListScreen> createState() => _UserListScreenState();
}

class _UserListScreenState extends State<UserListScreen> {
  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<UserProvider>().fetchUsers();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Users'),
        actions: [
          // IconButton(onPressed: () {}, icon: const Icon(Icons.search_rounded)),
        ],
      ),

      body: Consumer<UserProvider>(
        builder: (context, provider, child) {
          switch (provider.status) {
            case UserStatus.initial:
            case UserStatus.loading:
              return const Center(child: CircularProgressIndicator());

            case UserStatus.error:
              return ErrorView(
                message: provider.errorMessage ?? 'Unable to load users.',
                onRetry: provider.fetchUsers,
              );

            case UserStatus.empty:
              return const Center(child: Text('No users found.'));

            case UserStatus.success:
              return RefreshIndicator(
                onRefresh: provider.fetchUsers,
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    final columns = constraints.maxWidth >= 700 ? 2 : 1;

                    return GridView.builder(
                      padding: const EdgeInsets.all(16),
                      physics: const AlwaysScrollableScrollPhysics(),
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: columns,
                        crossAxisSpacing: 12,
                        mainAxisSpacing: 12,
                        childAspectRatio: columns == 1 ? 2.2 : 1.45,
                      ),
                      itemCount: provider.users.length,
                      itemBuilder: (context, index) {
                        final user = provider.users[index];

                        return UserCard(
                          user: user,
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => UserDetailScreen(user: user),
                              ),
                            );
                          },
                        );
                      },
                    );
                  },
                ),
              );
          }
        },
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => AddUserScreen()),
          );
        },
        child: const Icon(Icons.add_rounded),
      ),
    );
  }
}
