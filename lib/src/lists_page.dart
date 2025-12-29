import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'auth_service.dart';
import 'lists_repository.dart';

class ListsPage extends StatelessWidget {
  const ListsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final repo = ListsRepository();
    final auth = AuthService();
    final user = FirebaseAuth.instance.currentUser;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Minhas Listas'),
        actions: [
          IconButton(
            tooltip: 'Sair',
            onPressed: () async => auth.signOut(),
            icon: const Icon(Icons.logout),
          ),
        ],
      ),
      body: StreamBuilder(
        stream: repo.watchLists(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          final docs = snapshot.data!.docs;

          if (docs.isEmpty) {
            return Center(
              child: Text(
                'Olá, ${user?.displayName ?? user?.email ?? ''}!\n\nNenhuma lista ainda.\nCrie a primeira no botão +',
                textAlign: TextAlign.center,
              ),
            );
          }

          return ListView.separated(
            itemCount: docs.length,
            separatorBuilder: (_, __) => const Divider(height: 1),
            itemBuilder: (context, i) {
              final doc = docs[i];
              final name = (doc.data()['name'] ?? '').toString();

              return ListTile(
                title: Text(name.isEmpty ? '(sem nome)' : name),
                trailing: IconButton(
                  icon: const Icon(Icons.delete_outline),
                  onPressed: () async {
                    final ok = await showDialog<bool>(
                      context: context,
                      builder: (_) => AlertDialog(
                        title: const Text('Excluir lista?'),
                        content: Text('“$name” será removida.'),
                        actions: [
                          TextButton(onPressed: () => Navigator.pop(context, false), child: const Text('Cancelar')),
                          ElevatedButton(onPressed: () => Navigator.pop(context, true), child: const Text('Excluir')),
                        ],
                      ),
                    );
                    if (ok == true) {
                      await repo.deleteListCascade(doc.id);
                    }
                  },
                ),
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        tooltip: 'Nova lista',
        onPressed: () async {
          final controller = TextEditingController();
          final ok = await showDialog<bool>(
            context: context,
            builder: (_) => AlertDialog(
              title: const Text('Nova lista'),
              content: TextField(
                controller: controller,
                decoration: const InputDecoration(labelText: 'Nome da lista'),
              ),
              actions: [
                TextButton(onPressed: () => Navigator.pop(context, false), child: const Text('Cancelar')),
                ElevatedButton(onPressed: () => Navigator.pop(context, true), child: const Text('Criar')),
              ],
            ),
          );

          if (ok == true) {
            final name = controller.text.trim();
            if (name.isNotEmpty) {
              await repo.createList(name);
            }
          }
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
