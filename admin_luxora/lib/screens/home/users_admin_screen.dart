import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/admin_data_store.dart';
import '../../core/app_colors.dart';
import '../../widgets/app_background.dart';

class UsersAdminScreen extends StatefulWidget {
  const UsersAdminScreen({super.key});

  @override
  State<UsersAdminScreen> createState() => _UsersAdminScreenState();
}

class _UsersAdminScreenState extends State<UsersAdminScreen> {
  final TextEditingController _search = TextEditingController();

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  Future<void> _confirmDelete(BuildContext context, AdminUser user) async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Delete user'),
        content: Text('Remove ${user.name} permanently?'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx, false), child: const Text('Cancel')),
          FilledButton(onPressed: () => Navigator.pop(ctx, true), child: const Text('Delete')),
        ],
      ),
    );
    if (ok == true && context.mounted) {
      context.read<AdminDataStore>().deleteUser(user);
    }
  }

  void _showAddUserSheet(BuildContext context) {
    final nameCtrl = TextEditingController();
    final emailCtrl = TextEditingController();

    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (ctx) {
        return Padding(
          padding: EdgeInsets.only(
            left: 20,
            right: 20,
            top: 20,
            bottom: MediaQuery.of(ctx).viewInsets.bottom + 20,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                'Add user',
                style: Theme.of(ctx).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16),
              TextField(
                controller: nameCtrl,
                decoration: const InputDecoration(labelText: 'Name'),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: emailCtrl,
                decoration: const InputDecoration(labelText: 'Email'),
                keyboardType: TextInputType.emailAddress,
              ),
              const SizedBox(height: 20),
              FilledButton(
                onPressed: () {
                  final name = nameCtrl.text.trim();
                  final email = emailCtrl.text.trim();
                  if (name.isEmpty || email.isEmpty) return;
                  context.read<AdminDataStore>().addUser(name: name, email: email);
                  Navigator.pop(ctx);
                },
                child: const Text('Add'),
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return AppBackground(
      child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
              child: Row(
                children: [
                  Text(
                    'Users',
                    style: theme.textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: AppColors.primary,
                    ),
                  ),
                  const Spacer(),
                  IconButton.filledTonal(
                    onPressed: () => _showAddUserSheet(context),
                    icon: const Icon(Icons.person_add_outlined),
                    tooltip: 'Add user',
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: TextField(
                controller: _search,
                decoration: const InputDecoration(
                  hintText: 'Search by name or email',
                  prefixIcon: Icon(Icons.search),
                ),
                onChanged: (_) => setState(() {}),
              ),
            ),
            const SizedBox(height: 8),
            Expanded(
              child: Consumer<AdminDataStore>(
                builder: (context, store, _) {
                  final list = store.searchUsers(_search.text);
                  if (list.isEmpty) {
                    return Center(
                      child: Text(
                        'No users match your search.',
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: theme.colorScheme.onSurfaceVariant,
                        ),
                      ),
                    );
                  }
                  final bottomInset =
                      MediaQuery.of(context).padding.bottom + kBottomNavigationBarHeight;
                  return ListView.builder(
                    padding: EdgeInsets.fromLTRB(12, 8, 12, 8 + bottomInset),
                    itemCount: list.length,
                    itemBuilder: (context, i) {
                      final u = list[i];
                      return Card(
                        child: ListTile(
                          leading: CircleAvatar(
                            child: Text(u.name.isNotEmpty ? u.name[0].toUpperCase() : '?'),
                          ),
                          title: Text(u.name),
                          isThreeLine: u.blocked,
                          subtitle: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(u.email),
                              if (u.blocked)
                                Text(
                                  'Blocked',
                                  style: TextStyle(
                                    color: theme.colorScheme.error,
                                    fontWeight: FontWeight.w600,
                                    fontSize: 12,
                                  ),
                                ),
                            ],
                          ),
                          trailing: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              if (u.blocked)
                                IconButton(
                                  icon: Icon(
                                    Icons.task_alt,
                                    color: theme.colorScheme.primary,
                                  ),
                                  tooltip: 'Unblock',
                                  onPressed: () => store.setUserBlocked(u, false),
                                )
                              else
                                IconButton(
                                  icon: Icon(
                                    Icons.block,
                                    color: theme.colorScheme.onSurfaceVariant,
                                  ),
                                  tooltip: 'Block',
                                  onPressed: () => store.setUserBlocked(u, true),
                                ),
                              IconButton(
                                icon: Icon(
                                  Icons.delete_outline,
                                  color: theme.colorScheme.error,
                                ),
                                tooltip: 'Delete',
                                onPressed: () => _confirmDelete(context, u),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
