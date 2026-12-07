import 'package:flutter/material.dart';
import 'package:gestao/data/sys_current.dart';
import 'package:gestao/services/api.dart';
import 'package:gestao/services/exceptions.dart';
import 'package:gestao/services/http_package.dart';

enum TipoPendencia {
  none(0),
  pagamento(1),
  reembolso(2),
  hora(3),
  medicao(4);

  const TipoPendencia(this.id);

  final int id;

  static TipoPendencia fromId(int id) {
    return TipoPendencia.values.firstWhere(
      (tipo) => tipo.id == id,
      orElse: () => TipoPendencia.none,
    );
  }
}

class Home {
  factory Home.fromMap(Map<String, dynamic> data) {
    final TipoPendencia tipo = TipoPendencia.fromId(data["Tipo"] as int);
    final String descricao = data["Descricao"];
    final int quantidade = data["Quantidade"];

    return Home._internal(
      Tipo: tipo,
      Descricao: descricao,
      Quantidade: quantidade,
    );
  }

  Home._internal({
    required this.Tipo,
    required this.Descricao,
    required this.Quantidade,
  });

  final TipoPendencia Tipo;
  final String Descricao;
  final int Quantidade;

  IconData get icon => switch (Tipo) {
    TipoPendencia.pagamento => Icons.payment,
    TipoPendencia.reembolso => Icons.monetization_on,
    TipoPendencia.hora => Icons.alarm,
    TipoPendencia.medicao => Icons.document_scanner,
    TipoPendencia.none => Icons.abc,
  };

  Color get color => switch (Tipo) {
    TipoPendencia.pagamento => Colors.indigo,
    TipoPendencia.reembolso => Colors.amber,
    TipoPendencia.hora => Colors.redAccent,
    TipoPendencia.medicao => Colors.deepPurple,
    TipoPendencia.none => Colors.white,
  };

  String get subtitle =>
      Quantidade > 0 ? 'Aguardando aprovação' : 'Sem ações a realizar';
}

class ViewHome {
  ViewHome();

  Future<List<Home>> getPendencias() async {
    Map<String, dynamic> params = <String, dynamic>{};

    params["Gestor_ID"] = SysCurrent.userId.toString();

    final Map<String, dynamic> response = await API.GET(
      "/gestao/searchPendencias",
      params,
    );

    HttpPackage<Home> httpPackage = HttpPackage.fromList(
      response,
      Home.fromMap,
    );

    if (!httpPackage.success) {
      throw ApiCodeException(code: httpPackage.error!.code);
    }

    return httpPackage.data as List<Home>;
  }
}
