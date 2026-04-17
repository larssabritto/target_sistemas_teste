import 'package:flutter/material.dart';
import 'package:prova_conceito_target_sistemas/domain/entities/grid_item_entity.dart';
import 'package:prova_conceito_target_sistemas/presentation/pages/home/home_strings.dart';

class HomeDialogs {
  static Future<String?> showItemEditor(
    BuildContext context, {
    GridItemEntity? item,
  }) async {
    String draft = item?.text ?? '';

    final String? result = await showDialog<String>(
      context: context,
      builder: (BuildContext ctx) {
        return AlertDialog(
          title: Text(
            item == null
                ? HomeStrings.editorNewTitle
                : HomeStrings.editorEditTitle,
          ),
          content: TextFormField(
            initialValue: draft,
            onChanged: (String value) => draft = value,
            decoration: const InputDecoration(hintText: HomeStrings.editorHint),
            maxLines: 3,
            autofocus: true,
          ),
          actions: <Widget>[
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: const Text(HomeStrings.cancelAction),
            ),
            FilledButton(
              onPressed: () => Navigator.pop(ctx, draft),
              child: const Text(HomeStrings.saveAction),
            ),
          ],
        );
      },
    );

    return result;
  }

  static Future<bool> showDeleteConfirmation(BuildContext context) async {
    final bool? ok = await showDialog<bool>(
      context: context,
      builder: (BuildContext ctx) {
        return AlertDialog(
          title: const Text(HomeStrings.deleteTitle),
          content: const Text(HomeStrings.deleteMessage),
          actions: <Widget>[
            TextButton(
              onPressed: () => Navigator.pop(ctx, false),
              child: const Text(HomeStrings.cancelAction),
            ),
            FilledButton(
              onPressed: () => Navigator.pop(ctx, true),
              child: const Text(HomeStrings.deleteAction),
            ),
          ],
        );
      },
    );

    return ok == true;
  }

  static Future<GridItemEntity?> showItemPicker(
    BuildContext context,
    List<GridItemEntity> items,
    {
    String title = HomeStrings.pickItemToEditTitle,
    IconData trailingIcon = Icons.edit,
  }) async {
    if (items.isEmpty) {
      return null;
    }

    return showModalBottomSheet<GridItemEntity>(
      context: context,
      builder: (BuildContext ctx) {
        return SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              const SizedBox(height: 8),
              Text(title),
              const SizedBox(height: 8),
              Flexible(
                child: ListView.builder(
                  shrinkWrap: true,
                  itemCount: items.length,
                  itemBuilder: (BuildContext context, int index) {
                    final GridItemEntity item = items[index];
                    return ListTile(
                      title: Text(
                        item.text,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      trailing: Icon(trailingIcon),
                      onTap: () => Navigator.pop(ctx, item),
                    );
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
