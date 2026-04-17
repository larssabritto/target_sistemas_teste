import 'package:flutter/material.dart';
import 'package:prova_conceito_target_sistemas/core/routes/app_routes.dart';
import 'package:prova_conceito_target_sistemas/domain/entities/grid_item_entity.dart';
import 'package:prova_conceito_target_sistemas/presentation/pages/home/home_dialogs.dart';
import 'package:prova_conceito_target_sistemas/presentation/viewmodels/grid_view_model.dart';

class ControladorHome {
  Future<void> enviarRascunho(
    TextEditingController controladorTexto,
    GridViewModel modeloVisao,
  ) async {
    await modeloVisao.adicionar(controladorTexto.text);
    if (modeloVisao.mensagemErro == null) {
      controladorTexto.clear();
    }
  }

  Future<void> onEdit(BuildContext context, GridViewModel modeloVisao) async {
    if (modeloVisao.itens.isEmpty) {
      final String? criado = await HomeDialogs.showItemEditor(context);
      if (criado != null) {
        await modeloVisao.adicionar(criado);
      }
      return;
    }

    final GridItemEntity? selecionado = await HomeDialogs.showItemPicker(
      context,
      modeloVisao.itens,
    );
    if (!context.mounted || selecionado == null) {
      return;
    }

    final String? atualizado = await HomeDialogs.showItemEditor(
      context,
      item: selecionado,
    );
    if (atualizado != null) {
      await modeloVisao.atualizar(selecionado.id, atualizado);
    }
  }

  Future<void> onDelete(
    BuildContext context,
    GridViewModel modeloVisao,
    GridItemEntity item,
  ) async {
    final bool confirmou = await HomeDialogs.showDeleteConfirmation(context);
    if (confirmou) {
      await modeloVisao.remover(item.id);
    }
  }

  void onBottomNavTap(BuildContext context, int indice) {
    switch (indice) {
      case 0:
        Navigator.of(context).pushNamed(AppRoutes.dashboard);
        return;
      case 1:
        return;
      case 2:
        Navigator.of(context).pushNamed(AppRoutes.details);
        return;
    }
  }
}
