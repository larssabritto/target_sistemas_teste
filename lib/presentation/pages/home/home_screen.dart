import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:prova_conceito_target_sistemas/app/dependency_injection/injection_container.dart';
import 'package:prova_conceito_target_sistemas/core/components/ds_bottom_nav.dart';
import 'package:prova_conceito_target_sistemas/core/theme/ds_colors.dart';
import 'package:prova_conceito_target_sistemas/core/theme/ds_spacing.dart';
import 'package:prova_conceito_target_sistemas/core/theme/ds_typography.dart';
import 'package:prova_conceito_target_sistemas/domain/entities/grid_item_entity.dart';
import 'package:prova_conceito_target_sistemas/presentation/pages/home/home_controller.dart';
import 'package:prova_conceito_target_sistemas/presentation/pages/home/home_strings.dart';
import 'package:prova_conceito_target_sistemas/presentation/pages/home/widgets/home_composer.dart';
import 'package:prova_conceito_target_sistemas/presentation/pages/home/widgets/home_footer.dart';
import 'package:prova_conceito_target_sistemas/presentation/pages/home/widgets/home_information_card.dart';
import 'package:prova_conceito_target_sistemas/presentation/viewmodels/grid_view_model.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key, this.viewModel});

  final GridViewModel? viewModel;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late final GridViewModel _modeloVisao;
  final ControladorHome _controlador = ControladorHome();
  final TextEditingController _controladorRascunho = TextEditingController();

  @override
  void initState() {
    super.initState();
    _modeloVisao = widget.viewModel ?? serviceLocator<GridViewModel>();
    _modeloVisao.carregar();
  }

  @override
  void dispose() {
    _controladorRascunho.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final ColorScheme scheme = Theme.of(context).colorScheme;
    return Scaffold(
      backgroundColor: DsColors.primary,
      body: Column(
        children: [
          const SizedBox(height: DsSpacing.xl),
          Text(
            HomeStrings.screenTitle,
            textAlign: TextAlign.center,
            style: DsTypography.titleLarge(
              scheme,
            ).copyWith(color: DsColors.onPrimary),
          ),
          const SizedBox(height: DsSpacing.lg),
          Observer(
            builder: (_) {
              final GridItemEntity? item = _modeloVisao.itens.isNotEmpty
                  ? _modeloVisao.itens.last
                  : null;
              final String contentText = _modeloVisao.itens
                  .map((GridItemEntity e) => e.text)
                  .join('\n');
              return HomeInformationCard(
                item: item,
                contentText: contentText,
                errorMessage: _modeloVisao.mensagemErro,
                onEdit: () => _controlador.onEdit(context, _modeloVisao),
                onDelete: item == null
                    ? null
                    : () => _controlador.onDelete(context, _modeloVisao, item),
              );
            },
          ),
          const SizedBox(height: DsSpacing.md),
          HomeComposer(
            controller: _controladorRascunho,
            onSubmit: (_) =>
                _controlador.enviarRascunho(_controladorRascunho, _modeloVisao),
          ),
          const Spacer(),
          const HomeFooter(),
          const SizedBox(height: DsSpacing.lg),
        ],
      ),
      bottomNavigationBar: DsBottomNav(
        index: 1,
        onTap: (int index) => _controlador.onBottomNavTap(context, index),
      ),
    );
  }
}
