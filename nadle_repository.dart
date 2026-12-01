import 'mysql_connector_stub.dart'
    if (dart.library.io) 'mysql_connector_io.dart';

class NadleRepository {
  // false = Funciona autónomo ahora mismo (Chrome o Android).
  // true  = Conecta directo a tu base de datos 'nadle_db' de MySQL Workbench (Android).
  static const bool useMySql = false;
  static const String mysqlPassword = ''; // <-- Pon aquí tu clave de MySQL Workbench al final

  static final NadleRepository instance = NadleRepository._init();
  NadleRepository._init();

  final List _idiomas = [
    {'id': 1, 'pais': 'Haití', 'codigo_pais': 'HT', 'bandera_emoji': '🇭🇹', 'idioma_nombre': 'Kreyòl ayisyen', 'codigo_iso': 'ht', 'codigo_tts': 'fr-FR'},
    {'id': 2, 'pais': 'México', 'codigo_pais': 'MX', 'bandera_emoji': '🇲🇽', 'idioma_nombre': 'Español', 'codigo_iso': 'es', 'codigo_tts': 'es-MX'},
    {'id': 3, 'pais': 'Venezuela', 'codigo_pais': 'VE', 'bandera_emoji': '🇻🇪', 'idioma_nombre': 'Español', 'codigo_iso': 'es', 'codigo_tts': 'es-MX'},
    {'id': 4, 'pais': 'Brasil', 'codigo_pais': 'BR', 'bandera_emoji': '🇧🇷', 'idioma_nombre': 'Português', 'codigo_iso': 'pt', 'codigo_tts': 'pt-BR'},
  ];

  final Map _ui = {
    'ht': {
      'welcome_title': 'Byenveni nan NADLE',
      'subtitle_lang': 'Navigasyon Èd Lang',
      'origin_country': 'Peyi Orijin ak Lang',
      'current_region': 'Rejyon Aktyèl',
      'continue_btn': 'Kontinye',
      'create_account': 'Kreye Kont ou',
      'full_name': 'Non konplè',
      'contact': 'Imèl oswa Telefòn',
      'password': 'Modpas',
      'reading_level': 'Nivo lekti senp (Gemini)',
      'register_btn': 'Kreye Kont',
      'welcome_user': 'Byenveni',
      'cat_comunitario': 'Jwenn Sant Sipò',
      'cat_mapa': 'Kat Entèaktif',
      'cat_salud': 'Sante',
      'cat_migratorio': 'Asistans Legal / Migratorio',
      'nav_home': 'Akèy',
      'nav_profile': 'Pwofil',
      'detailed_guide': 'Gid Detaye Gemini',
      'checklist_title': 'Etap pou swiv (Checklist)',
      'ask_gemini_hint': 'Poze Gemini yon kesyon...',
      'start_navigation': 'Kòmanse Navigasyon GPS',
      'support_map': 'Kat Sant Sipò',
      'search_service': 'Chèche sèvis oswa adrès...',
      'all_filter': 'Tout',
      'navigation_title': 'Navigasyon an Dirèk',
      'next_step_btn': 'Pwochen etap wout la',
      'cancel_navigation': 'Anile Navigasyon',
    },
    'es': {
      'welcome_title': 'Bienvenido a NADLE',
      'subtitle_lang': 'Navegación de Ayuda de Lenguaje',
      'origin_country': 'País de Origen e Idioma',
      'current_region': 'Región Actual',
      'continue_btn': 'Continuar',
      'create_account': 'Crea tu Cuenta',
      'full_name': 'Nombre completo',
      'contact': 'Correo o Teléfono',
      'password': 'Contraseña',
      'reading_level': 'Lectura paso a paso sencilla (Gemini)',
      'register_btn': 'Crear Cuenta',
      'welcome_user': 'Bienvenido',
      'cat_comunitario': 'Centros de Apoyo Comunitario',
      'cat_mapa': 'Mapa Interactivo',
      'cat_salud': 'Salud',
      'cat_migratorio': 'Asistencia Legal y Migratoria',
      'nav_home': 'Inicio',
      'nav_profile': 'Perfil',
      'detailed_guide': 'Guía Detallada Gemini',
      'checklist_title': 'Pasos a seguir (Checklist)',
      'ask_gemini_hint': 'Pregunta algo a Gemini...',
      'start_navigation': 'Iniciar Navegación GPS',
      'support_map': 'Mapa de Centros de Apoyo',
      'search_service': 'Buscar servicio o dirección...',
      'all_filter': 'Todos',
      'navigation_title': 'Navegación en Vivo',
      'next_step_btn': 'Simular siguiente giro',
      'cancel_navigation': 'Cancelar Navegación',
    },
    'pt': {
      'welcome_title': 'Bem-vindo ao NADLE',
      'subtitle_lang': 'Navegação de Ajuda de Idioma',
      'origin_country': 'País de Origem e Idioma',
      'current_region': 'Região Atual',
      'continue_btn': 'Continuar',
      'create_account': 'Crie sua Conta',
      'full_name': 'Nome completo',
      'contact': 'E-mail ou Telefone',
      'password': 'Senha',
      'reading_level': 'Leitura passo a passo simples (Gemini)',
      'register_btn': 'Criar Conta',
      'welcome_user': 'Bem-vindo',
      'cat_comunitario': 'Centros de Apoio Comunitário',
      'cat_mapa': 'Mapa Interativo',
      'cat_salud': 'Saúde',
      'cat_migratorio': 'Assistência Legal e Migratória',
      'nav_home': 'Início',
      'nav_profile': 'Perfil',
      'detailed_guide': 'Guia Detalhado Gemini',
      'checklist_title': 'Passos a seguir (Checklist)',
      'ask_gemini_hint': 'Pergunte ao Gemini...',
      'start_navigation': 'Iniciar Navegação GPS',
      'support_map': 'Mapa de Centros de Apoio',
      'search_service': 'Buscar serviço ou endereço...',
      'all_filter': 'Todos',
      'navigation_title': 'Navegação ao Vivo',
      'next_step_btn': 'Simular próxima curva',
      'cancel_navigation': 'Cancelar Navegação',
    },
  };

  Map _user = {
    'id': 1,
    'nombre': 'Jean-Pierre Baptiste',
    'contacto': 'jean@correo.com',
    'pais_origen': 'Haití',
    'idioma_preferido': 'Kreyòl ayisyen',
    'codigo_iso': 'ht',
    'codigo_tts': 'fr-FR',
    'nivel_lectura': 'Paso a paso muy sencillo',
    'modo_accesible': 1,
    'region_actual': 'Ciudad de México',
  };

  final List _recursos = [
    {'id': 1, 'nombre': 'Klinik Kominotè Reforma', 'categoria': 'salud', 'direccion': 'Av. Reforma 123, Centro, CDMX', 'horario': '08:00 - 20:00', 'idiomas_apoyo': 'Español, Kreyòl, Français', 'distancia_texto': '550m | 7 min'},
    {'id': 2, 'nombre': 'Oficina Migratoria COMAR', 'categoria': 'migratorio', 'direccion': 'Calle Versalles 49, Juárez, CDMX', 'horario': '09:00 - 17:00', 'idiomas_apoyo': 'Español, Kreyòl, English', 'distancia_texto': '850m | 11 min'},
    {'id': 3, 'nombre': 'Centro Comunitario CDMX', 'categoria': 'comunitario', 'direccion': 'Av. Hidalgo 88, Guerrero, CDMX', 'horario': '24 horas', 'idiomas_apoyo': 'Español, Kreyòl, Português', 'distancia_texto': '1.1km | 14 min'},
  ];

  final List _pasos = [
    {'id': 1, 'numero_paso': 1, 'ht': 'Rive nan Klinik Kominotè epi mande yon fich.', 'es': 'Llega al centro y pide un turno en recepción.', 'completado': 1},
    {'id': 2, 'numero_paso': 2, 'ht': 'Esplike sentòm ou yo ak tradiktè NADLE.', 'es': 'Explica lo que necesitas usando el audio NADLE.', 'completado': 0},
    {'id': 3, 'numero_paso': 3, 'ht': 'Resevwa sèvis ak dokiman gratis ou yo.', 'es': 'Recibe tu atención y constancia gratuita.', 'completado': 0},
  ];

  Future getCatalogoIdiomas() async {
    if (!useMySql) return _idiomas;
    return await NadleMySqlDriver.getCatalogoIdiomas(mysqlPassword);
  }

  Future getUiLabels(String codigoIso) async {
    if (!useMySql) return _ui[codigoIso] ?? _ui['es'];
    return await NadleMySqlDriver.getUiLabels(codigoIso, mysqlPassword);
  }

  Future saveUser({
    required String nombre,
    required String contacto,
    required String passwordHash,
    required String paisOrigen,
    required String idiomaPreferido,
    required String codigoIso,
    required String codigoTts,
    required String regionActual,
    required int modoAccesible,
  }) async {
    if (!useMySql) {
      _user = {
        'id': 1,
        'nombre': nombre.isEmpty ? 'Jean-Pierre Baptiste' : nombre,
        'contacto': contacto.isEmpty ? 'jean@correo.com' : contacto,
        'pais_origen': paisOrigen,
        'idioma_preferido': idiomaPreferido,
        'codigo_iso': codigoIso,
        'codigo_tts': codigoTts,
        'nivel_lectura': 'Paso a paso muy sencillo',
        'modo_accesible': modoAccesible,
        'region_actual': regionActual,
      };
      return;
    }
    await NadleMySqlDriver.saveUser({
      'nombre': nombre,
      'contacto': contacto,
      'passwordHash': passwordHash,
      'paisOrigen': paisOrigen,
      'idiomaPreferido': idiomaPreferido,
      'codigoIso': codigoIso,
      'codigoTts': codigoTts,
      'modoAccesible': modoAccesible,
      'regionActual': regionActual,
    }, mysqlPassword);
  }

  Future getActiveUser() async {
    if (!useMySql) return _user;
    return await NadleMySqlDriver.getActiveUser(mysqlPassword);
  }

  Future getRecursosMapa({String? categoria, String? query}) async {
    if (!useMySql) {
      return _recursos.where((item) {
        final okCat = categoria == null || categoria.isEmpty || item['categoria'] == categoria;
        final q = (query ?? '').toLowerCase();
        final okQ = q.isEmpty || item['nombre'].toString().toLowerCase().contains(q) || item['direccion'].toString().toLowerCase().contains(q);
        return okCat && okQ;
      }).toList();
    }
    return await NadleMySqlDriver.getRecursosMapa(categoria: categoria, query: query, password: mysqlPassword);
  }

  Future getGuideForCenter(Map recurso, String codigoIso) async {
    if (!useMySql) {
      final isHt = codigoIso == 'ht';
      final nombre = recurso['nombre'] ?? 'Klinik Kominotè';
      return {
        'guia': {
          'id': 1,
          'titulo_guia': nombre,
          'resumen_tts': isHt
              ? 'Gemini: Konsiltasyon gratis nan $nombre. Pa gen okenn dokiman obligatwa pou ijans.'
              : 'Gemini: Atención gratuita en $nombre. No necesitas documentos migratorios para ser atendido.',
          'documentos': isHt ? ['Pyès idantite (opsyonèl)', 'Adrès aktyèl'] : ['Identificación (opcional)', 'Referencia'],
        },
        'pasos': _pasos.map((p) => {
          'id': p['id'],
          'numero_paso': p['numero_paso'],
          'descripcion': isHt ? p['ht'] : p['es'],
          'completado': p['completado'],
        }).toList(),
      };
    }
    return await NadleMySqlDriver.getGuideForCenter(recurso, mysqlPassword);
  }

  Future togglePasoChecklist(int pasoId, int currentState) async {
    final next = currentState == 1 ? 0 : 1;
    if (!useMySql) {
      final idx = _pasos.indexWhere((p) => p['id'] == pasoId);
      if (idx != -1) _pasos[idx]['completado'] = next;
      return;
    }
    await NadleMySqlDriver.togglePasoChecklist(pasoId, next, mysqlPassword);
  }
}