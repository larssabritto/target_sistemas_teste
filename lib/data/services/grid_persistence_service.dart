import 'package:flutter/services.dart';
import 'package:prova_conceito_target_sistemas/core/errors/failures.dart';
import 'package:shared_preferences/shared_preferences.dart';

abstract class ServicoPersistenciaGrade {
  Future<List<String>> ler(String chave);
  Future<void> salvar(String chave, List<String> valores);
}

class ServicoPersistenciaGradeSharedPrefs implements ServicoPersistenciaGrade {
  @override
  Future<List<String>> ler(String chave) async {
    try {
      final SharedPreferences preferencias =
          await SharedPreferences.getInstance();
      return preferencias.getStringList(chave) ?? <String>[];
    } on MissingPluginException {
      return <String>[];
    } on Object {
      throw const FalhaCache();
    }
  }

  @override
  Future<void> salvar(String chave, List<String> valores) async {
    try {
      final SharedPreferences preferencias =
          await SharedPreferences.getInstance();
      await preferencias.setStringList(chave, valores);
    } on MissingPluginException {
      throw const FalhaCache();
    } on Object {
      throw const FalhaCache();
    }
  }
}
