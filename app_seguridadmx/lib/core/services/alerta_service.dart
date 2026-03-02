class AlertaService {

  Future<void> enviarAlerta({
    required int tipoAlerta,
    required double lat,
    required double lng,
  }) async {
    // Aquí irá la llamada HTTP o Firebase
    print("Enviando alerta tipo $tipoAlerta en $lat,$lng");
  }

  Future<void> cancelarAlerta() async {
    // Aquí irá la llamada HTTP o Firebase
    print("Cancelando alerta");
  }

  Future<bool> verificarAlertaActiva() async {
    // Aquí consultará al backend
    return false;
  }
}