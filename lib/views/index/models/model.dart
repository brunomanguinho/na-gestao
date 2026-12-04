enum TipoPendencia { pagamento, reembolso, hora, medicao };

class Home {
  Home(this.Tipo, this.Descricao, this.Quantidade);

  final TipoPendencia Tipo;
  final String Descricao;
  final int Quantidade;
}

class ViewHome {
  ViewHome();

  List<Home> home = [];

  List<Home> getPendencias(){
    return home;
  }
}