class CuentaBancaria {
  // ignore: prefer_final_fields
  int _numerocuenta;
  // ignore: prefer_final_fields
  String _titular;
  double _saldo;

  CuentaBancaria(this._numerocuenta, this._titular, this._saldo, double d);

  int get numerocuenta => _numerocuenta;
  String get titular => _titular;
  double get saldo => _saldo;

  void depositar(double monto) {
    if (monto > 0) {
      _saldo += monto;
      print("deposito reallizado: $monto");
    } else {
      print("el monto debe ser mayor de 0");
    }
  }

  void retirar(double monto) {
    if (monto <= _saldo) {
      _saldo -= monto;
      print("retiro realizado: $monto");
    } else {
      print("fondos insuficientes");
    }
  }

  void mostrar() {
    print("titular..... : $titular");
    print("numerocuenta : $numerocuenta");
    print("saldo....... : $saldo");
  }
}
