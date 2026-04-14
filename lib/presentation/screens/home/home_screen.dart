import 'package:flutter/material.dart';
import 'package:flutter_desafio_login_grid_stats/core/di/injection_container.dart';
import 'package:flutter_desafio_login_grid_stats/core/routes/app_routes.dart';
import 'package:flutter_desafio_login_grid_stats/core/theme/ds_spacing.dart';
import 'package:flutter_desafio_login_grid_stats/domain/entities/grid_item.dart';
import 'package:flutter_desafio_login_grid_stats/presentation/design_system/components/ds_card.dart';
import 'package:flutter_desafio_login_grid_stats/presentation/design_system/components/ds_text_field.dart';
import 'package:flutter_desafio_login_grid_stats/presentation/stores/grid_store.dart';
import 'package:flutter_mobx/flutter_mobx.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key, this.store});

  final GridStore? store;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late final GridStore _store;
  final TextEditingController _draftController = TextEditingController();
  int _navIndex = 0;

  @override
  void initState() {
    super.initState();
    _store = widget.store ?? sl<GridStore>();
    _store.load();
  }

  @override
  void dispose() {
    _draftController.dispose();
    super.dispose();
  }

  Future<void> _submitDraft(String raw) async {
    final String text = raw.trim();
    if (text.isEmpty) {
      return;
    }
    await _store.add(text);
    if (mounted) {
      _draftController.clear();
    }
  }

  Future<void> _openEditor({GridItem? item}) async {
    final TextEditingController controller = TextEditingController(
      text: item?.text ?? '',
    );
    final String? result = await showDialog<String>(
      context: context,
      builder: (BuildContext ctx) {
        return AlertDialog(
          title: Text(item == null ? 'Novo item' : 'Editar item'),
          content: TextField(
            controller: controller,
            decoration: const InputDecoration(hintText: 'Texto'),
            maxLines: 3,
            autofocus: true,
          ),
          actions: <Widget>[
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: const Text('Cancelar'),
            ),
            FilledButton(
              onPressed: () => Navigator.pop(ctx, controller.text.trim()),
              child: const Text('Salvar'),
            ),
          ],
        );
      },
    );
    if (result == null || result.isEmpty) {
      return;
    }
    if (item == null) {
      await _store.add(result);
    } else {
      await _store.update(item.id, result);
    }
  }

  Future<void> _confirmDelete(GridItem item) async {
    final bool? ok = await showDialog<bool>(
      context: context,
      builder: (BuildContext ctx) {
        return AlertDialog(
          title: const Text('Excluir?'),
          content: const Text('Esta ação não pode ser desfeita.'),
          actions: <Widget>[
            TextButton(
              onPressed: () => Navigator.pop(ctx, false),
              child: const Text('Cancelar'),
            ),
            FilledButton(
              onPressed: () => Navigator.pop(ctx, true),
              child: const Text('Excluir'),
            ),
          ],
        );
      },
    );
    if (ok == true) {
      await _store.delete(item.id);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('The Emerald Editorial')),
      body: Padding(
        padding: const EdgeInsets.all(DsSpacing.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            DsTextField(
              label: 'Digite seu texto',
              icon: Icons.send,
              controller: _draftController,
              onSubmitted: _submitDraft,
            ),
            const SizedBox(height: DsSpacing.md),
            Expanded(
              child: Observer(
                builder: (_) {
                  if (_store.errorMessage != null) {
                    return Center(child: Text(_store.errorMessage!));
                  }
                  if (_store.items.isEmpty) {
                    return const Center(
                      child: Text(
                        'Nenhum item. Escreva acima e toque em enviar.',
                      ),
                    );
                  }
                  return ListView.separated(
                    itemCount: _store.items.length,
                    separatorBuilder: (BuildContext context, int index) =>
                        const SizedBox(height: DsSpacing.sm),
                    itemBuilder: (BuildContext context, int index) {
                      final GridItem item = _store.items[index];
                      return DsCard(
                        text: item.text,
                        subtitle: 'Edições: ${item.editCount}',
                        onEdit: () => _openEditor(item: item),
                        onDelete: () => _confirmDelete(item),
                      );
                    },
                  );
                },
              ),
            ),
            const SizedBox(height: DsSpacing.sm),
            const Text(
              'PRIVACY POLICY\nTHE EMERALD EDITORIAL © 2024',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 12),
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _navIndex,
        onTap: (int index) {
          if (index == 1) {
            Navigator.of(context).pushNamed(AppRoutes.details);
            return;
          }
          setState(() => _navIndex = index);
          if (index == 2) {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(const SnackBar(content: Text('Perfil em breve.')));
          }
        },
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            icon: Icon(Icons.dashboard_outlined),
            label: 'Dashboard',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.analytics_outlined),
            label: 'Analytics',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}
