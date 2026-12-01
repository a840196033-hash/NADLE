import 'dart:convert';
import 'dart:io';
import 'package:mysql_client/mysql_client.dart';

class NadleMySqlDriver {
  static String get _host => Platform.isAndroid ? '10.0.2.2' : '127.0.0.1';
  static const int _port = 3306;
  static const String _user = 'root';
  static const String _dbName = 'nadle_db';

  static Future<MySQLConnection> _open(String password) async {
    final conn = await MySQLConnection.createConnection(
      host: _host,
      port: _port,
      userName: _user,
      password: password,
      databaseName: _dbName,
      secure: false,
    );
    await conn.connect();
    return conn;
  }

  static Future<List> getCatalogoIdiomas(String password) async {
    final conn = await _open(password);
    try {
      final res = await conn.execute('SELECT * FROM catalogo_idiomas ORDER BY id ASC');
      return res.rows.map((r) {
        final m = r.assoc();
        return {
          'id': int.tryParse(m['id'] ?? '0') ?? 0,
          'pais': m['pais'] ?? '',
          'bandera_emoji': m['bandera_emoji'] ?? '🌐',
          'idioma_nombre': m['idioma_nombre'] ?? '',
          'codigo_iso': m['codigo_iso'] ?? 'es',
          'codigo_tts': m['codigo_tts'] ?? 'es-MX',
        };
      }).toList();
    } finally {
      await conn.close();
    }
  }

  static Future getUiLabels(String codigoIso, String password) async {
    final conn = await _open(password);
    try {
      var res = await conn.execute(
        'SELECT etiquetas_json FROM ui_traducciones WHERE codigo_iso = :iso LIMIT 1',
        {'iso': codigoIso},
      );
      if (res.rows.isEmpty) {
        res = await conn.execute("SELECT etiquetas_json FROM ui_traducciones WHERE codigo_iso = 'es' LIMIT 1");
      }
      return jsonDecode(res.rows.first.assoc()['etiquetas_json'] ?? '{}') as Map;
    } finally {
      await conn.close();
    }
  }

  static Future<void> saveUser(Map data, String password) async {
    final conn = await _open(password);
    try {
      await conn.execute(
        'INSERT INTO usuarios (nombre, contacto, password_hash, pais_origen, idioma_preferido, codigo_iso, codigo_tts, modo_accesible, region_actual) '
        'VALUES (:n, :c, :p, :po, :ip, :iso, :tts, :acc, :reg)',
        {
          'n': data['nombre'],
          'c': data['contacto'],
          'p': data['passwordHash'],
          'po': data['paisOrigen'],
          'ip': data['idiomaPreferido'],
          'iso': data['codigoIso'],
          'tts': data['codigoTts'],
          'acc': data['modoAccesible'],
          'reg': data['regionActual'],
        },
      );
    } finally {
      await conn.close();
    }
  }

  static Future getActiveUser(String password) async {
    final conn = await _open(password);
    try {
      final res = await conn.execute('SELECT * FROM usuarios ORDER BY id DESC LIMIT 1');
      return res.rows.first.assoc();
    } finally {
      await conn.close();
    }
  }

  static Future<List> getRecursosMapa({String? categoria, String? query, required String password}) async {
    final conn = await _open(password);
    try {
      IResultSet res;
      if (categoria != null && categoria.isNotEmpty) {
        res = await conn.execute('SELECT * FROM recursos_mapa WHERE categoria = :cat', {'cat': categoria});
      } else if (query != null && query.isNotEmpty) {
        res = await conn.execute(
          'SELECT * FROM recursos_mapa WHERE nombre LIKE :q OR direccion LIKE :q',
          {'q': '%$query%'},
        );
      } else {
        res = await conn.execute('SELECT * FROM recursos_mapa');
      }
      return res.rows.map((r) {
        final m = r.assoc();
        m['distancia_texto'] = '550m | 7 min';
        return m;
      }).toList();
    } finally {
      await conn.close();
    }
  }

  static Future getGuideForCenter(Map recurso, String password) async {
    final conn = await _open(password);
    try {
      final gRes = await conn.execute('SELECT * FROM guias_generadas ORDER BY id DESC LIMIT 1');
      final g = gRes.rows.first.assoc();
      final gid = int.tryParse(g['id'] ?? '1') ?? 1;
      final pRes = await conn.execute(
        'SELECT * FROM pasos_checklist WHERE guia_id = :gid ORDER BY numero_paso ASC',
        {'gid': gid},
      );
      return {
        'guia': {
          'id': gid,
          'titulo_guia': g['titulo_guia'] ?? recurso['nombre'],
          'resumen_tts': g['resumen_tts'] ?? '',
          'documentos': jsonDecode(g['documentos_json'] ?? '[]') as List,
        },
        'pasos': pRes.rows.map((r) {
          final p = r.assoc();
          return {
            'id': int.tryParse(p['id'] ?? '0') ?? 0,
            'numero_paso': int.tryParse(p['numero_paso'] ?? '1') ?? 1,
            'descripcion': p['descripcion'] ?? '',
            'completado': int.tryParse(p['completado'] ?? '0') ?? 0,
          };
        }).toList(),
      };
    } finally {
      await conn.close();
    }
  }

  static Future<void> togglePasoChecklist(int pasoId, int nextState, String password) async {
    final conn = await _open(password);
    try {
      await conn.execute('UPDATE pasos_checklist SET completado = :e WHERE id = :id', {'e': nextState, 'id': pasoId});
    } finally {
      await conn.close();
    }
  }
}