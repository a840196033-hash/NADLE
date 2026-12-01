class NadleMySqlDriver {
  static Future<List> getCatalogoIdiomas(String password) async => [];
  static Future getUiLabels(String codigoIso, String password) async => {};
  static Future<void> saveUser(Map data, String password) async {}
  static Future getActiveUser(String password) async => {};
  static Future<List> getRecursosMapa({String? categoria, String? query, required String password}) async => [];
  static Future getGuideForCenter(Map recurso, String password) async => {};
  static Future<void> togglePasoChecklist(int pasoId, int nextState, String password) async {}
}