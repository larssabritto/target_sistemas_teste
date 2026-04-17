import 'package:flutter/material.dart';
import 'package:prova_conceito_target_sistemas/core/navigation/app_tab_navigator.dart';
import 'package:prova_conceito_target_sistemas/domain/entities/grid_item_entity.dart';
import 'package:prova_conceito_target_sistemas/presentation/pages/home/home_dialogs.dart';
import 'package:prova_conceito_target_sistemas/presentation/pages/home/home_strings.dart';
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
      await _criarNovoItem(context, modeloVisao);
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
  ) async {
    final GridItemEntity? selecionado = await HomeDialogs.showItemPicker(
      context,
      modeloVisao.itens,
      title: HomeStrings.pickItemToDeleteTitle,
      trailingIcon: Icons.delete_outline,
    );
    if (!context.mounted || selecionado == null) {
      return;
    }

    final bool confirmou = await HomeDialogs.showDeleteConfirmation(context);
    if (confirmou) {
      await modeloVisao.remover(selecionado.id);
    }
  }

  void onBottomNavTap(BuildContext context, int indice) {
    AppTabNavigator.navigate(context, indice, 1);
  }

  Future<void> _criarNovoItem(
    BuildContext context,
    GridViewModel modeloVisao,
  ) async {
    final String? criado = await HomeDialogs.showItemEditor(context);
    if (criado != null) {
      await modeloVisao.adicionar(criado);
    }
  }
}
