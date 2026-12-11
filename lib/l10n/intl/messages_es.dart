// DO NOT EDIT. This is code generated via package:intl/generate_localized.dart
// This is a library that provides messages for a es locale. All the
// messages from the main program should be duplicated here with the same
// function name.

// Ignore issues from commonly used lints in this file.
// ignore_for_file:unnecessary_brace_in_string_interps, unnecessary_new
// ignore_for_file:prefer_single_quotes,comment_references, directives_ordering
// ignore_for_file:annotate_overrides,prefer_generic_function_type_aliases
// ignore_for_file:unused_import, file_names, avoid_escaping_inner_quotes
// ignore_for_file:unnecessary_string_interpolations, unnecessary_string_escapes

import 'package:intl/intl.dart';
import 'package:intl/message_lookup_by_library.dart';

final messages = new MessageLookup();

typedef String MessageIfAbsent(String messageStr, List<dynamic> args);

class MessageLookup extends MessageLookupByLibrary {
  String get localeName => 'es';

  static String m0(count, skipped) =>
      "${count} por añadir, ${skipped} omitidos por ya existir";

  static String m1(path) => "Binario: ${path}";

  static String m2(detail) => "No se pudieron borrar los datos: ${detail}";

  static String m3(code) =>
      "Windows se negó a ejecutar VesselCore.exe (error ${code}). Una directiva de control de aplicaciones, como Smart App Control o AppLocker, bloquea los programas sin firmar; permite Vessel en esa directiva o desactívala e inténtalo de nuevo.";

  static String m4(core) => "${core} detenido";

  static String m5(restored) =>
      "El perfil no se pudo aplicar, por lo que ${restored} vuelve a estar en ejecución. Inténtalo de nuevo en un momento.";

  static String m6(detail) => "Mensaje original: ${detail}";

  static String m7(core) =>
      "El perfil actual no se puede convertir para ${core}, por lo que el cambio se canceló. Ajusta el perfil e inténtalo de nuevo.";

  static String m8(core) =>
      "${core} no se pudo iniciar. Revisa los registros e inténtalo de nuevo.";

  static String m9(core, restored) =>
      "${core} no se pudo iniciar, por lo que ${restored} vuelve a estar en ejecución. Inténtalo de nuevo en un momento.";

  static String m10(core) => "Iniciando ${core}…";

  static String m11(name) =>
      "La app no pudo terminar de iniciarse dos veces seguidas. Para romper el ciclo, se ha deseleccionado el perfil ${name} y se ha omitido la configuración automática. Puedes volver a seleccionarlo en cualquier momento.";

  static String m12(url) => "¿Quieres crear un perfil a partir de ${url}?";

  static String m13(message) =>
      "El núcleo no puede interpretar este proxy: ${message}";

  static String m14(proxy, target) =>
      "${proxy} marca a través de ${target}, que lleva de vuelta a ${proxy}, por lo que la marcación entra en bucle";

  static String m15(name) =>
      "El nombre ${name} ya lo usa otro proxy o grupo de proxies";

  static String m16(path) =>
      "Los grupos de proxies se referencian entre sí en bucle: ${path}";

  static String m17(name) =>
      "El respaldo si está vacío debe ser un proxy, pero ${name} no existe o es un grupo de proxies";

  static String m18(name, message) =>
      "${name} no es una expresión regular válida: ${message}";

  static String m19(name) => "El proxy de marcación ${name} no existe";

  static String m20(names) =>
      "Estos proveedores de proxies no existen: ${names}";

  static String m21(names) => "Estos proxies o políticas no existen: ${names}";

  static String m22(name) =>
      "${name} es un nombre de política integrada y no se puede usar aquí";

  static String m23(count) =>
      "${Intl.plural(count, one: 'hace 1 día', other: 'hace ${count} días')}";

  static String m24(count) => "${Intl.plural(count, other: 'hace ${count} d')}";

  static String m25(count) => " · ${count} fallos";

  static String m26(count) => "últimos ${count}";

  static String m27(label) =>
      "¿Seguro que quieres eliminar los elementos seleccionados (${label})?";

  static String m28(count) => "¿Eliminar ${count} SSID excluidos?";

  static String m29(label) =>
      "¿Seguro que quieres eliminar este elemento (${label})?";

  static String m30(label) => "Detalles de ${label}";

  static String m31(name) =>
      "La marcación a través de ${name} lleva de vuelta al proxy que lo usa, por lo que se detuvo la conexión";

  static String m32(base, route) => "${base} (vía ${route})";

  static String m33(label) => "${label} no puede estar vacío";

  static String m34(label) =>
      "${label} ya existe. Usa otro nombre o elimina primero el elemento existente y vuelve a intentarlo.";

  static String m35(count) => "${count} elementos fallaron";

  static String m36(label, message) => "${label}: ${message}";

  static String m37(name) => "${name} ya está actualizado";

  static String m38(name) => "${name} actualizado";

  static String m39(count) =>
      "${Intl.plural(count, one: 'hace 1 hora', other: 'hace ${count} horas')}";

  static String m40(count) => "${Intl.plural(count, other: 'hace ${count} h')}";

  static String m41(target) => "${target} no es una política válida";

  static String m42(ruleSet) => "${ruleSet} no es un conjunto de reglas válido";

  static String m43(subRule) => "${subRule} no es una SUB_RULE válida";

  static String m44(count) =>
      "${Intl.plural(count, one: '1 elemento', other: '${count} elementos')}";

  static String m45(line, message) => "Línea ${line}: ${message}";

  static String m46(appName) =>
      "1. Abre Ajustes del sistema > Privacidad y seguridad\n2. Elige Servicios de localización\n3. Busca ${appName} en la lista y márcalo\n\nCuando termines, vuelve a la app para continuar. Gracias por tu colaboración.";

  static String m47(count) =>
      "Captura activada por defecto. Se conservan las últimas ${count} entradas en memoria y se borran al reiniciar la app. Las credenciales se ocultan en la lista y en las exportaciones.";

  static String m48(label, max) =>
      "${label} debe tener como máximo ${max} caracteres";

  static String m49(count) =>
      "${Intl.plural(count, one: 'hace 1 minuto', other: 'hace ${count} minutos')}";

  static String m50(count) =>
      "${Intl.plural(count, other: 'hace ${count} min')}";

  static String m51(count) =>
      "${Intl.plural(count, one: 'hace 1 mes', other: 'hace ${count} meses')}";

  static String m52(count) => "${Intl.plural(count, other: 'hace ${count} m')}";

  static String m53(code) =>
      "El servidor denegó el acceso (HTTP ${code}). Puede que el enlace haya caducado o que las credenciales sean incorrectas";

  static String m54(code) =>
      "El servidor rechazó la solicitud (HTTP ${code}). Comprueba que el enlace y las credenciales son correctos, y vuelve a intentarlo.";

  static String m55(code) =>
      "No se encontró nada en esta dirección (HTTP ${code}). Comprueba que la URL sea correcta";

  static String m56(detail) => "Falló la solicitud de red: ${detail}";

  static String m57(code) =>
      "El servidor tuvo un problema (HTTP ${code}). Inténtalo de nuevo más tarde";

  static String m58(label) => "Aún no hay ningún elemento (${label})";

  static String m59(label, min, max) =>
      "${label} debe estar entre ${min} y ${max}";

  static String m60(label) => "${label} debe ser un número";

  static String m61(label) => "Se eliminó «${label}»";

  static String m62(label, nodes, rules) =>
      "Se importó «${label}»: ${nodes} nodo(s), ${rules} regla(s).";

  static String m63(label) =>
      "Se importó «${label}» (número de nodos y reglas desconocido).";

  static String m64(count) => "Se importaron ${count} perfil(es).";

  static String m65(name, count) => "${name} y otros (${count} proxies)";

  static String m66(count) => "Se depuraron ${count} archivos de caché.";

  static String m67(count) =>
      "${count} perfiles personalizados se convirtieron en perfiles normales (sus efectos están integrados en el archivo de perfil)";

  static String m68(path) =>
      "La instantánea previa a la restauración se guardó en ${path}.";

  static String m69(names) =>
      "No se pudieron convertir: ${names}. Se conservaron sin cambios y no se aplicaron.";

  static String m70(appName) => "${appName} (Modo seguro)";

  static String m71(count) =>
      "${Intl.plural(count, one: '1 segundo', other: '${count} segundos')}";

  static String m72(link) => "No se pudo leer ningún proxy de ${link}";

  static String m73(member) =>
      "El miembro ${member} no está disponible en sing-box y se eliminó. Para que esto surta efecto, cambia al núcleo mihomo.";

  static String m74(type) =>
      "El tipo de grupo ${type} no se traslada; solo select y url-test. Cambia el tipo de grupo a select o url-test y vuelve a importar, o cambia al núcleo mihomo.";

  static String m75(type) =>
      "El protocolo ${type} no es compatible con sing-box. Para que esto surta efecto, cambia al núcleo mihomo.";

  static String m76(count) =>
      "${count} reglas de la suscripción no se trasladaron; se aplica la plantilla integrada. Para aplicar las reglas de la suscripción, cambia al núcleo mihomo o ajusta la plantilla de enrutamiento.";

  static String m77(type) => "组类型 ${type} 未承接（契约只保留 select / url-test）";

  static String m78(member) => "成员 ${member} 在 sing-box 下不可用，已剪除";

  static String m79(type) => "协议 ${type} 不在 sing-box 渲染契约内";

  static String m80(count) => "共 ${count} 条订阅规则未移植，由内置模板替代";

  static String m81(count) => "${count} degradaciones de sing-box";

  static String m82(count) =>
      "${count} elementos de este perfil se degradan en sing-box; la lista nombra cada uno.";

  static String m83(seconds) =>
      "El proceso de sing-box sigue en ejecución, pero su canal de panel no respondió en ${seconds} segundos, así que este inicio se detuvo. Inténtalo de nuevo; si se repite, revisa los registros o cambia al núcleo mihomo.";

  static String m84(code) =>
      "sing-box se cerró poco después de iniciarse (código de salida ${code}).";

  static String m85(seconds) =>
      "sing-box está tardando en iniciarse y aún no está listo tras ${seconds} segundos. Espera un poco más; si sigue sin responder, revisa los registros.";

  static String m86(port) =>
      "El núcleo anterior no ha liberado el puerto ${port}; el cambio se canceló.";

  static String m87(routes) =>
      "No se pudo descargar sing-box: se probaron ${routes} por turnos y ninguno funcionó. Comprueba la red e inténtalo de nuevo.";

  static String m88(statusCode) =>
      "No se pudo descargar sing-box: el servidor devolvió ${statusCode}. Inténtalo más tarde. Si sigue fallando, comprueba la red y vuelve a descargar.";

  static String m89(arch) =>
      "Arquitectura de Windows no compatible: ${arch}. Usa una versión compatible con este equipo o sigue usando el núcleo mihomo.";

  static String m90(percent) => "Descargando sing-box… ${percent}%";

  static String m91(count) => "Tipos de grupo no compatibles ×${count}";

  static String m92(count) => "Grupos sin ningún miembro utilizable ×${count}";

  static String m93(count) => "Nodos no utilizables ×${count}";

  static String m94(count) => "Otros elementos no traducidos ×${count}";

  static String m95(entries) =>
      "Protocolos de nodo no compatibles con sing-box: ${entries}";

  static String m96(count) => "Miembros REJECT omitidos ×${count}";

  static String m97(count) => "Reglas no traducidas ×${count}";

  static String m98(version, path) =>
      "Binario gestionado por la aplicación (versión ${version}): ${path}";

  static String m99(code) => "Mensaje de sing-box desconocido (${code})";

  static String m100(port, pid) =>
      "El puerto ${port} sigue ocupado por un sing-box restante de la ejecución anterior (PID ${pid}); sing-box no se inició";

  static String m101(port, name, pid) =>
      "El puerto ${port} sigue ocupado por ${name} (PID ${pid}); sing-box no se inició";

  static String m102(port, pid) =>
      "El puerto ${port} sigue ocupado por el proceso del núcleo mihomo de esta aplicación (PID ${pid}); sing-box no se inició";

  static String m103(port) =>
      "El puerto ${port} sigue ocupado por otro programa (propietario no determinado); sing-box no se inició";

  static String m104(port, pid) =>
      "El puerto ${port} sigue ocupado por un programa desconocido (PID ${pid}); sing-box no se inició";

  static String m105(code) =>
      "sing-box se cerró inesperadamente (código de salida ${code})";

  static String m106(port) =>
      "sing-box está en ejecución, proxy del sistema 127.0.0.1:${port} (configuración nativa directa)";

  static String m107(port) =>
      "sing-box está en ejecución (Android TUN, configuración nativa directa, panel 127.0.0.1:${port})";

  static String m108(port) =>
      "sing-box está en ejecución, proxy del sistema 127.0.0.1:${port}";

  static String m109(port) =>
      "sing-box está en ejecución (Android TUN, panel 127.0.0.1:${port})";

  static String m110(port) =>
      "sing-box está en ejecución, proxy del sistema 127.0.0.1:${port}";

  static String m111(count) =>
      " (${count} reglas o nodos no se tradujeron; consulta las notas de exportación)";

  static String m112(label) => "${label} debe ser un solo elemento";

  static String m113(mbps) => "↓ ${mbps} Mbps · conexión única";

  static String m114(format, count) => "Detectado: ${format}, ${count} nodo(s)";

  static String m115(error) =>
      "La descarga de la suscripción falló: ${error}. Comprueba el enlace y la red, y vuelve a intentarlo.";

  static String m116(error) =>
      "La exportación falló: ${error}. Asegúrate de que el destino permite escritura y vuelve a intentarlo.";

  static String m117(uri) => "Configuración de sing-box guardada en ${uri}";

  static String m118(error) =>
      "La importación falló: ${error}. Comprueba la configuración y vuelve a intentarlo. Si sigue fallando, revisa los registros.";

  static String m119(error) =>
      "No se pudo leer el archivo: ${error}. Asegúrate de que el archivo no se ha movido ni está en uso, y vuelve a elegirlo.";

  static String m120(error) =>
      "No se pudo analizar: ${error}. Comprueba que el contenido está completo y en el formato correcto, y vuelve a intentarlo.";

  static String m121(items) => ", omitidos: ${items}";

  static String m122(items) => ", no compatibles: ${items}";

  static String m123(items) => ", sin traducir: ${items}";

  static String m124(label) => "${label} debe ser una URL";

  static String m125(count) =>
      "${Intl.plural(count, one: 'hace 1 año', other: 'hace ${count} años')}";

  static String m126(count) =>
      "${Intl.plural(count, other: 'hace ${count} a')}";

  final messages = _notInlinedMessages(_notInlinedMessages);
  static Map<String, Function> _notInlinedMessages(_) => <String, Function>{
    "about": MessageLookupByLibrary.simpleMessage("Acerca de"),
    "accessControl": MessageLookupByLibrary.simpleMessage("Control de acceso"),
    "accessControlAllowDesc": MessageLookupByLibrary.simpleMessage(
      "Solo las apps seleccionadas usan la VPN",
    ),
    "accessControlDisabledDesc": MessageLookupByLibrary.simpleMessage(
      "El control de acceso de apps está desactivado",
    ),
    "accessControlNotAllowDesc": MessageLookupByLibrary.simpleMessage(
      "Las apps seleccionadas quedan excluidas de la VPN",
    ),
    "accessControlSettings": MessageLookupByLibrary.simpleMessage(
      "Ajustes de control de acceso",
    ),
    "accessListOnlyNote": MessageLookupByLibrary.simpleMessage(
      "Afecta solo a la lista de aplicaciones de esta página.",
    ),
    "account": MessageLookupByLibrary.simpleMessage("Cuenta"),
    "action": MessageLookupByLibrary.simpleMessage("Acción"),
    "actionDelayTest": MessageLookupByLibrary.simpleMessage(
      "Probar la latencia de todos",
    ),
    "actionDelayTesting": MessageLookupByLibrary.simpleMessage(
      "Probando la latencia…",
    ),
    "actionDirectMode": MessageLookupByLibrary.simpleMessage("Modo directo"),
    "actionGlobalMode": MessageLookupByLibrary.simpleMessage("Modo global"),
    "actionMode": MessageLookupByLibrary.simpleMessage("Cambiar modo"),
    "actionProxy": MessageLookupByLibrary.simpleMessage("Proxy del sistema"),
    "actionRuleMode": MessageLookupByLibrary.simpleMessage("Modo regla"),
    "actionStart": MessageLookupByLibrary.simpleMessage("Iniciar/Detener"),
    "actionTun": MessageLookupByLibrary.simpleMessage("TUN"),
    "actionUpdateProfiles": MessageLookupByLibrary.simpleMessage(
      "Actualizar perfiles",
    ),
    "actionView": MessageLookupByLibrary.simpleMessage("Mostrar/Ocultar"),
    "add": MessageLookupByLibrary.simpleMessage("Añadir"),
    "addOverrideEntry": MessageLookupByLibrary.simpleMessage(
      "Añadir entrada de sobrescritura",
    ),
    "addProfile": MessageLookupByLibrary.simpleMessage("Añadir perfil"),
    "addRule": MessageLookupByLibrary.simpleMessage("Añadir regla"),
    "addSsid": MessageLookupByLibrary.simpleMessage("Añadir SSID"),
    "additionalParameters": MessageLookupByLibrary.simpleMessage(
      "Parámetros adicionales",
    ),
    "additionalPrefix": MessageLookupByLibrary.simpleMessage(
      "Prefijo del nombre",
    ),
    "additionalSuffix": MessageLookupByLibrary.simpleMessage(
      "Sufijo del nombre",
    ),
    "address": MessageLookupByLibrary.simpleMessage("Dirección"),
    "advanced": MessageLookupByLibrary.simpleMessage("Avanzado"),
    "ageEncryptedProfile": MessageLookupByLibrary.simpleMessage(
      "Perfil cifrado",
    ),
    "ageSecretKey": MessageLookupByLibrary.simpleMessage(
      "Clave secreta de age",
    ),
    "ageSecretKeyRequiredTip": MessageLookupByLibrary.simpleMessage(
      "Este perfil está cifrado con age y necesita una clave secreta de age para descifrarse",
    ),
    "agree": MessageLookupByLibrary.simpleMessage("Aceptar"),
    "allowBypass": MessageLookupByLibrary.simpleMessage(
      "Permitir que las apps eludan la VPN",
    ),
    "allowLan": MessageLookupByLibrary.simpleMessage("Permitir LAN"),
    "allowedIps": MessageLookupByLibrary.simpleMessage("IP permitidas"),
    "androidSingBoxRuntimeStatus": MessageLookupByLibrary.simpleMessage(
      "Tiempo de ejecución VPN de sing-box en Android",
    ),
    "answers": MessageLookupByLibrary.simpleMessage("Respuestas"),
    "app": MessageLookupByLibrary.simpleMessage("App"),
    "appAccessControl": MessageLookupByLibrary.simpleMessage(
      "Control de acceso de apps",
    ),
    "appendSystemDns": MessageLookupByLibrary.simpleMessage(
      "Añadir DNS del sistema",
    ),
    "authorize": MessageLookupByLibrary.simpleMessage("Autorizar"),
    "authorized": MessageLookupByLibrary.simpleMessage("Autorizado"),
    "auto": MessageLookupByLibrary.simpleMessage("Automático"),
    "autoCheckUpdate": MessageLookupByLibrary.simpleMessage(
      "Buscar actualizaciones automáticamente",
    ),
    "autoCloseConnections": MessageLookupByLibrary.simpleMessage(
      "Cerrar conexiones automáticamente",
    ),
    "autoCloseConnectionsDesc": MessageLookupByLibrary.simpleMessage(
      "Cerrar conexiones automáticamente corta las conexiones abiertas al cambiar de proxy.",
    ),
    "autoLaunch": MessageLookupByLibrary.simpleMessage("Inicio automático"),
    "autoRun": MessageLookupByLibrary.simpleMessage("Ejecución automática"),
    "autoRunDesc": MessageLookupByLibrary.simpleMessage(
      "La ejecución automática inicia el proxy al abrir la app.",
    ),
    "autoUpdate": MessageLookupByLibrary.simpleMessage(
      "Actualización automática",
    ),
    "autoUpdateInterval": MessageLookupByLibrary.simpleMessage(
      "Intervalo de actualización automática",
    ),
    "back": MessageLookupByLibrary.simpleMessage("Atrás"),
    "backup": MessageLookupByLibrary.simpleMessage("Copia de seguridad"),
    "backupAndRestore": MessageLookupByLibrary.simpleMessage(
      "Copia de seguridad y restauración",
    ),
    "backupFromNewerVersion": MessageLookupByLibrary.simpleMessage(
      "Esta copia de seguridad procede de una versión más reciente de la app. Actualiza la app antes de restaurarla",
    ),
    "backupSuccess": MessageLookupByLibrary.simpleMessage(
      "Copia de seguridad completada",
    ),
    "basicInfo": MessageLookupByLibrary.simpleMessage("Información básica"),
    "batchAdd": MessageLookupByLibrary.simpleMessage("Añadir en lote"),
    "batchImport": MessageLookupByLibrary.simpleMessage("Importar en lote"),
    "batchLinkInputTip": MessageLookupByLibrary.simpleMessage(
      "Un enlace por línea",
    ),
    "batchListInputTip": MessageLookupByLibrary.simpleMessage(
      "Un elemento por línea, o separados por comas",
    ),
    "batchMapInputTip": MessageLookupByLibrary.simpleMessage(
      "Una entrada por línea: clave, un espacio y el valor",
    ),
    "batchPreviewTip": m0,
    "batchUrlInputTip": MessageLookupByLibrary.simpleMessage(
      "Una URL por línea",
    ),
    "batteryOptimizationDesc": MessageLookupByLibrary.simpleMessage(
      "Ignorar la optimización de batería mantiene la app en ejecución en segundo plano.",
    ),
    "binaryPathLabel": m1,
    "blacklistMode": MessageLookupByLibrary.simpleMessage("Modo lista negra"),
    "brightness": MessageLookupByLibrary.simpleMessage("Brillo"),
    "bypassDomain": MessageLookupByLibrary.simpleMessage("Dominios excluidos"),
    "bypassDomainDesc": MessageLookupByLibrary.simpleMessage(
      "Los dominios excluidos solo se aplican mientras el proxy del sistema esté activado.",
    ),
    "bypassPrivateRoute": MessageLookupByLibrary.simpleMessage(
      "Omitir direcciones privadas",
    ),
    "bypassPrivateRouteDesc": MessageLookupByLibrary.simpleMessage(
      "Con Omitir direcciones privadas activado, las direcciones de LAN, loopback y multidifusión no pasan por TUN.",
    ),
    "cache": MessageLookupByLibrary.simpleMessage("Caché"),
    "cacheAlgorithm": MessageLookupByLibrary.simpleMessage(
      "Algoritmo de caché",
    ),
    "cacheCorrupt": MessageLookupByLibrary.simpleMessage(
      "La caché está dañada. ¿Borrarla?",
    ),
    "cacheMaxSize": MessageLookupByLibrary.simpleMessage("Tamaño de caché"),
    "cameraPermissionDesc": MessageLookupByLibrary.simpleMessage(
      "Permite el acceso a la cámara en los ajustes del sistema para escanear códigos QR, o elige una imagen de código QR del álbum.",
    ),
    "cameraPermissionRequired": MessageLookupByLibrary.simpleMessage(
      "Se requiere permiso de cámara",
    ),
    "cameraUnavailable": MessageLookupByLibrary.simpleMessage(
      "Cámara no disponible",
    ),
    "cancel": MessageLookupByLibrary.simpleMessage("Cancelar"),
    "cancelSelectAll": MessageLookupByLibrary.simpleMessage(
      "Deseleccionar todo",
    ),
    "changeModeFailedTip": MessageLookupByLibrary.simpleMessage(
      "No se pudo cambiar el modo; sigue activo el modo anterior. Comprueba que el núcleo esté en ejecución e inténtalo de nuevo.",
    ),
    "changeProxyFailedTip": MessageLookupByLibrary.simpleMessage(
      "No se pudo cambiar de proxy; se ha restaurado la selección anterior. Asegúrate de que el núcleo está en marcha y vuelve a intentarlo.",
    ),
    "changelogBreaking": MessageLookupByLibrary.simpleMessage(
      "Cambios incompatibles",
    ),
    "changelogFeatures": MessageLookupByLibrary.simpleMessage("Novedades"),
    "changelogFixes": MessageLookupByLibrary.simpleMessage("Correcciones"),
    "changelogPerformance": MessageLookupByLibrary.simpleMessage("Rendimiento"),
    "changelogReverts": MessageLookupByLibrary.simpleMessage("Reversiones"),
    "checkCertificate": MessageLookupByLibrary.simpleMessage(
      "Verificar certificados TLS",
    ),
    "checkCertificateDesc": MessageLookupByLibrary.simpleMessage(
      "Con la verificación TLS desactivada, las suscripciones y las copias de seguridad quedan expuestas a ataques de intermediario.",
    ),
    "checkUpdate": MessageLookupByLibrary.simpleMessage(
      "Buscar actualizaciones",
    ),
    "checkUpdateError": MessageLookupByLibrary.simpleMessage(
      "La app ya está actualizada",
    ),
    "checkUpdateFailedTip": MessageLookupByLibrary.simpleMessage(
      "No se pudo contactar con GitHub para buscar actualizaciones. Revisa tu conexión e inténtalo de nuevo.",
    ),
    "cipher": MessageLookupByLibrary.simpleMessage("Cifrado"),
    "clearData": MessageLookupByLibrary.simpleMessage("Borrar datos"),
    "clearDataAndExitTip": MessageLookupByLibrary.simpleMessage(
      "Esto elimina todos los perfiles, ajustes y datos locales, y luego cierra la app. Ábrela de nuevo para empezar de cero.",
    ),
    "clearDataFailed": m2,
    "clearSearch": MessageLookupByLibrary.simpleMessage("Borrar búsqueda"),
    "clientFingerprint": MessageLookupByLibrary.simpleMessage(
      "Huella del cliente",
    ),
    "clipboardExport": MessageLookupByLibrary.simpleMessage(
      "Exportar al portapapeles",
    ),
    "clipboardImport": MessageLookupByLibrary.simpleMessage(
      "Importar desde el portapapeles",
    ),
    "clipboardWriteFailed": MessageLookupByLibrary.simpleMessage(
      "No se pudo copiar al portapapeles. Puede que la selección sea demasiado grande. Selecciona menos contenido y vuelve a intentarlo.",
    ),
    "close": MessageLookupByLibrary.simpleMessage("Cerrar"),
    "closeConnections": MessageLookupByLibrary.simpleMessage(
      "Cerrar conexiones",
    ),
    "color": MessageLookupByLibrary.simpleMessage("Color"),
    "columns": MessageLookupByLibrary.simpleMessage("Columnas"),
    "compact": MessageLookupByLibrary.simpleMessage("Compacto"),
    "confirm": MessageLookupByLibrary.simpleMessage("Confirmar"),
    "confirmClearAllData": MessageLookupByLibrary.simpleMessage(
      "¿Borrar todos los datos? Se eliminarán todos los perfiles, ajustes y datos locales, y la aplicación se cerrará. No se puede deshacer.",
    ),
    "confirmExitWindow": MessageLookupByLibrary.simpleMessage(
      "¿Seguro que quieres salir de la ventana actual?",
    ),
    "congestionController": MessageLookupByLibrary.simpleMessage(
      "Control de congestión TCP",
    ),
    "congestionControllerDesc": MessageLookupByLibrary.simpleMessage(
      "El control de congestión TCP solo funciona con la pila mips.",
    ),
    "connected": MessageLookupByLibrary.simpleMessage("Conectado"),
    "connecting": MessageLookupByLibrary.simpleMessage("Conectando…"),
    "connection": MessageLookupByLibrary.simpleMessage("Conexión"),
    "connectionFailed": MessageLookupByLibrary.simpleMessage(
      "Error de conexión",
    ),
    "connectionStats": MessageLookupByLibrary.simpleMessage(
      "Estadísticas de conexión",
    ),
    "connections": MessageLookupByLibrary.simpleMessage("Conexiones"),
    "content": MessageLookupByLibrary.simpleMessage("Contenido"),
    "copy": MessageLookupByLibrary.simpleMessage("Copiar"),
    "copyEnvVar": MessageLookupByLibrary.simpleMessage(
      "Copiar variables de entorno",
    ),
    "copyLink": MessageLookupByLibrary.simpleMessage("Copiar enlace"),
    "copySuccess": MessageLookupByLibrary.simpleMessage(
      "Copiado correctamente",
    ),
    "core": MessageLookupByLibrary.simpleMessage("Núcleo"),
    "coreBlockedByPolicyTip": m3,
    "coreBlockedBySmartAppControlTip": MessageLookupByLibrary.simpleMessage(
      "Smart App Control de Windows bloqueó VesselCore.exe porque no está firmado. Abre Seguridad de Windows → Control de aplicaciones y navegador → Configuración de Smart App Control, elige Desactivado y vuelve a iniciar Vessel. Smart App Control no se puede volver a activar sin reinstalar Windows.",
    ),
    "coreIpv6": MessageLookupByLibrary.simpleMessage("IPv6 del núcleo"),
    "coreNotConnectedTip": MessageLookupByLibrary.simpleMessage(
      "El núcleo no está conectado. Inicie el núcleo e inténtelo de nuevo",
    ),
    "coreNotRunning": m4,
    "coreStatus": MessageLookupByLibrary.simpleMessage("Estado del núcleo"),
    "coreSwitchAdminRequired": MessageLookupByLibrary.simpleMessage(
      "TUN está activado y necesita permisos de administrador. Ejecuta la aplicación como administrador y vuelve a cambiar.",
    ),
    "coreSwitchApplyFailed": MessageLookupByLibrary.simpleMessage(
      "El núcleo se inició, pero el perfil actual no se pudo aplicar. Inténtalo de nuevo en un momento.",
    ),
    "coreSwitchApplyFailedRestored": m5,
    "coreSwitchApplying": MessageLookupByLibrary.simpleMessage(
      "Aplicando el perfil actual…",
    ),
    "coreSwitchBinaryUnavailable": MessageLookupByLibrary.simpleMessage(
      "El binario de sing-box no se pudo descargar, por lo que el cambio se canceló. Revisa la red e inténtalo de nuevo, o coloca sing-box.exe manualmente como se describe.",
    ),
    "coreSwitchChannelUnavailable": MessageLookupByLibrary.simpleMessage(
      "El canal del servicio sing-box no está disponible, por lo que el cambio se canceló. Reinicia la aplicación e inténtalo de nuevo.",
    ),
    "coreSwitchCheckUnresponsive": MessageLookupByLibrary.simpleMessage(
      "El servicio sing-box no respondió a la comprobación de la configuración, por lo que el cambio se canceló. Esto no significa que el perfil no sea válido. Inténtelo de nuevo en un momento.",
    ),
    "coreSwitchFailed": MessageLookupByLibrary.simpleMessage(
      "El cambio falló. El núcleo anterior no se vio afectado; inténtalo de nuevo en un momento.",
    ),
    "coreSwitchFailureDetail": m6,
    "coreSwitchNoProfile": MessageLookupByLibrary.simpleMessage(
      "No hay ningún perfil seleccionado. Elige primero un perfil en la página de perfiles y luego cambia el núcleo.",
    ),
    "coreSwitchNotRenderable": m7,
    "coreSwitchPlatformUnsupported": MessageLookupByLibrary.simpleMessage(
      "Esta plataforma no admite cambiar a sing-box. Sigue usando el núcleo mihomo.",
    ),
    "coreSwitchProfileUnreadable": MessageLookupByLibrary.simpleMessage(
      "El perfil actual está vacío o no se puede leer. Revisa el perfil e inténtalo de nuevo.",
    ),
    "coreSwitchRestoring": MessageLookupByLibrary.simpleMessage(
      "El cambio falló. Restaurando el núcleo anterior…",
    ),
    "coreSwitchRollbackFailed": MessageLookupByLibrary.simpleMessage(
      "El cambio falló y el núcleo anterior tampoco se pudo reiniciar. Inicia un núcleo manualmente desde el panel.",
    ),
    "coreSwitchStartFailed": m8,
    "coreSwitchStartFailedRestored": m9,
    "coreSwitchStarting": m10,
    "coreSwitchStopFailed": MessageLookupByLibrary.simpleMessage(
      "El núcleo actual no se pudo detener, por lo que el cambio se canceló. Inténtalo de nuevo en un momento, o detén primero el núcleo manualmente desde el panel.",
    ),
    "coreSwitchStopping": MessageLookupByLibrary.simpleMessage(
      "Deteniendo el núcleo actual…",
    ),
    "coreSwitchTitle": MessageLookupByLibrary.simpleMessage("Cambio de núcleo"),
    "country": MessageLookupByLibrary.simpleMessage("Región"),
    "crashDetected": MessageLookupByLibrary.simpleMessage("Fallo detectado"),
    "crashDetectedTip": m11,
    "create": MessageLookupByLibrary.simpleMessage("Crear"),
    "createProfileFromUrlTip": m12,
    "currentExit": MessageLookupByLibrary.simpleMessage("Salida actual"),
    "custom": MessageLookupByLibrary.simpleMessage("Personalizado"),
    "customIssueCoreRejected": m13,
    "customIssueDialerLoop": m14,
    "customIssueDuplicateName": m15,
    "customIssueEmptyName": MessageLookupByLibrary.simpleMessage(
      "El nombre está vacío",
    ),
    "customIssueGroupLoop": m16,
    "customIssueInvalidEmptyFallback": m17,
    "customIssueInvalidFilter": m18,
    "customIssueMissingDialer": m19,
    "customIssueMissingProviders": m20,
    "customIssueMissingProxies": m21,
    "customIssueNoProxySource": MessageLookupByLibrary.simpleMessage(
      "No hay proxies ni proveedores de proxies seleccionados, por lo que el núcleo rechaza este grupo",
    ),
    "customIssueReservedName": m22,
    "cut": MessageLookupByLibrary.simpleMessage("Cortar"),
    "dark": MessageLookupByLibrary.simpleMessage("Oscuro"),
    "dashboard": MessageLookupByLibrary.simpleMessage("Panel"),
    "databaseWriteFailedTip": MessageLookupByLibrary.simpleMessage(
      "No se pudo guardar el cambio; se ha revertido. Inténtalo más tarde. Si se repite, reinicia la aplicación y vuelve a intentarlo.",
    ),
    "daysAgo": m23,
    "daysAgoShort": m24,
    "defaultSelected": MessageLookupByLibrary.simpleMessage(
      "Selección predeterminada",
    ),
    "defaultText": MessageLookupByLibrary.simpleMessage("Predeterminado"),
    "delay": MessageLookupByLibrary.simpleMessage("Latencia"),
    "delayFailed": MessageLookupByLibrary.simpleMessage("Fallido"),
    "delayStabilityFailures": m25,
    "delayStabilityRecent": m26,
    "delayTest": MessageLookupByLibrary.simpleMessage("Prueba de latencia"),
    "delete": MessageLookupByLibrary.simpleMessage("Eliminar"),
    "deleteMultipTip": m27,
    "deleteSsidsTip": m28,
    "deleteTip": m29,
    "desc": MessageLookupByLibrary.simpleMessage(
      "Un cliente proxy multiplataforma basado en ClashMeta, sencillo de usar, de código abierto y sin anuncios.",
    ),
    "destination": MessageLookupByLibrary.simpleMessage("Destino"),
    "destinationGeoIP": MessageLookupByLibrary.simpleMessage(
      "GeoIP de destino",
    ),
    "destinationIPASN": MessageLookupByLibrary.simpleMessage(
      "ASN de la IP de destino",
    ),
    "details": m30,
    "detectionTip": MessageLookupByLibrary.simpleMessage(
      "Depende de una API de terceros; solo con fines informativos",
    ),
    "developerMode": MessageLookupByLibrary.simpleMessage(
      "Mantenimiento de datos",
    ),
    "dialerProxy": MessageLookupByLibrary.simpleMessage("Proxy de marcación"),
    "dialerProxyLoopStopped": m31,
    "direct": MessageLookupByLibrary.simpleMessage("Directo"),
    "disableIcmpForwarding": MessageLookupByLibrary.simpleMessage(
      "Desactivar reenvío ICMP",
    ),
    "disableIcmpForwardingDesc": MessageLookupByLibrary.simpleMessage(
      "Con el reenvío ICMP desactivado, TUN responde él mismo al ping, por lo que ping ya no muestra la latencia real.",
    ),
    "disableKeepAlive": MessageLookupByLibrary.simpleMessage(
      "Desactivar keep-alive TCP",
    ),
    "disableUDP": MessageLookupByLibrary.simpleMessage("Desactivar UDP"),
    "disabled": MessageLookupByLibrary.simpleMessage("Desactivado"),
    "discardChanges": MessageLookupByLibrary.simpleMessage(
      "¿Descartar los cambios?",
    ),
    "disclaimer": MessageLookupByLibrary.simpleMessage("Aviso legal"),
    "disclaimerAcceptContent": MessageLookupByLibrary.simpleMessage(
      "Al instalar, copiar o usar el Software, se considera que has leído y aceptado esta declaración en su totalidad. Si no estás de acuerdo con alguno de sus términos, deja de usar el Software y desinstálalo de inmediato.",
    ),
    "disclaimerAcceptTitle": MessageLookupByLibrary.simpleMessage("Aceptación"),
    "disclaimerAcknowledgeLabel": MessageLookupByLibrary.simpleMessage(
      "He leído y entiendo esta declaración",
    ),
    "disclaimerAcknowledgeTip": MessageLookupByLibrary.simpleMessage(
      "Para confirmar que lo entiendes, lee la siguiente declaración y marca la casilla de abajo:",
    ),
    "disclaimerAcknowledgeTitle": MessageLookupByLibrary.simpleMessage(
      "Confirma la declaración",
    ),
    "disclaimerChangesContent": MessageLookupByLibrary.simpleMessage(
      "Los desarrolladores pueden revisar esta declaración con cualquier versión, y la revisión entra en vigor cuando se publique dicha versión. Seguir usando el Software después de actualizar implica que aceptas la declaración revisada.",
    ),
    "disclaimerChangesTitle": MessageLookupByLibrary.simpleMessage(
      "Cambios en esta declaración",
    ),
    "disclaimerDesc": MessageLookupByLibrary.simpleMessage(
      "Antes de usar Vessel (“el Software”), lee con atención esta declaración y asegúrate de entenderla por completo. Pulsar “Aceptar” significa que has leído, comprendido y aceptado todos los términos siguientes. Si no estás de acuerdo, pulsa “Salir” y deja de usar el Software.",
    ),
    "disclaimerLiabilityContent": MessageLookupByLibrary.simpleMessage(
      "En la máxima medida permitida por la ley aplicable, ni los desarrolladores ni ningún colaborador serán responsables de ningún daño directo, indirecto, incidental, especial, punitivo o emergente derivado del uso o de la imposibilidad de usar el Software, incluidos, entre otros, la pérdida de datos, los daños al dispositivo, los fallos de red, la interrupción de la actividad, el lucro cesante o cualquier disputa legal resultante, incluso si se les hubiera advertido de la posibilidad de tales daños.",
    ),
    "disclaimerLiabilityTitle": MessageLookupByLibrary.simpleMessage(
      "Limitación de responsabilidad",
    ),
    "disclaimerLicenseContent": MessageLookupByLibrary.simpleMessage(
      "El Software es de código abierto bajo la licencia GPL-3.0. Puedes usarlo, modificarlo y distribuirlo libremente siempre que cumplas dicha licencia, que exige que las obras derivadas se publiquen también bajo GPL-3.0 y que se conserven los avisos de derechos de autor originales.\n\nLos componentes de terceros del Software, incluido el núcleo Clash.Meta, siguen sus propias licencias. Los autores originales no se hacen responsables de ningún problema derivado de versiones modificadas o redistribuidas.",
    ),
    "disclaimerLicenseTitle": MessageLookupByLibrary.simpleMessage(
      "Licencia de código abierto",
    ),
    "disclaimerNoServiceStatement": MessageLookupByLibrary.simpleMessage(
      "El Software en sí no proporciona ningún servidor proxy, nodo, suscripción ni servicio de acceso a la red, y no mantiene ninguna relación de asociación, representación ni garantía con ningún proveedor de dichos servicios.",
    ),
    "disclaimerPrivacyContent": MessageLookupByLibrary.simpleMessage(
      "El Software no recopila ni sube tus URL de suscripción, los detalles de los nodos, el contenido de las configuraciones, los sitios web visitados, los registros de conexión, el contenido del tráfico ni los registros. Estos datos permanecen en tu dispositivo y los desarrolladores no tienen acceso a ellos.\n\nEl Software solo accede a la red cuando usas una función que lo necesita, como obtener la URL de suscripción que indicaste al actualizar un perfil o conectarse a GitHub al buscar actualizaciones.\n\nEl Software no incluye ningún servicio de analítica ni de informes de fallos en ninguna plataforma.",
    ),
    "disclaimerPrivacyTitle": MessageLookupByLibrary.simpleMessage(
      "Recopilación de datos y privacidad",
    ),
    "disclaimerResponsibilityContent": MessageLookupByLibrary.simpleMessage(
      "Eres responsable de asegurarte de que el uso del Software sea legal donde vives, y asumes tú solo la responsabilidad legal de todo lo que hagas con él y de sus consecuencias.\n\nLas suscripciones, los nodos y las configuraciones que importas son decisión tuya. Que su origen sea legal, su contenido seguro y su servicio fiable es un asunto entre tú y sus proveedores.",
    ),
    "disclaimerResponsibilityTitle": MessageLookupByLibrary.simpleMessage(
      "Tu responsabilidad",
    ),
    "disclaimerRestateHint": MessageLookupByLibrary.simpleMessage(
      "Escribe la declaración anterior",
    ),
    "disclaimerRestateMismatch": MessageLookupByLibrary.simpleMessage(
      "No coincide con la declaración",
    ),
    "disclaimerRestateTip": MessageLookupByLibrary.simpleMessage(
      "Para confirmar que lo entiendes, escribe la siguiente declaración completa en el campo de abajo:",
    ),
    "disclaimerRestateTitle": MessageLookupByLibrary.simpleMessage(
      "Repite la declaración",
    ),
    "disclaimerSoftwareContent": MessageLookupByLibrary.simpleMessage(
      "El Software es un cliente proxy de red de código abierto basado en el núcleo Clash.Meta (mihomo). Solo ofrece herramientas locales como la gestión de configuración, el enrutamiento basado en reglas y el reenvío de tráfico.",
    ),
    "disclaimerSoftwareTitle": MessageLookupByLibrary.simpleMessage(
      "Naturaleza del software",
    ),
    "disclaimerThirdPartyContent": MessageLookupByLibrary.simpleMessage(
      "Los enlaces de suscripción, los archivos de configuración, los conjuntos de reglas, los scripts, los recursos externos y los enlaces externos los proporcionan terceros. Los desarrolladores no pueden revisar ni garantizar, ni lo hacen, su legalidad, exactitud, seguridad o disponibilidad.\n\nCualquier fuga de datos, pérdida económica, bloqueo de cuenta u otra pérdida causada por contenido de terceros debe resolverse entre tú y el tercero; los desarrolladores no asumen ninguna responsabilidad por ello.",
    ),
    "disclaimerThirdPartyTitle": MessageLookupByLibrary.simpleMessage(
      "Contenido de terceros",
    ),
    "disclaimerUsageContent": MessageLookupByLibrary.simpleMessage(
      "El Software está destinado únicamente a usos no comerciales, como el aprendizaje, el intercambio y la investigación técnica. Queda estrictamente prohibido usarlo con cualquier fin comercial, incluidos, entre otros, la distribución de pago, la venta en paquete, su uso como parte de un servicio comercial o hacer negocio en nombre del Software. Cualquier actividad comercial no guarda relación con el Software ni con sus desarrolladores.\n\nQueda estrictamente prohibido usar el Software para cualquier fin que infrinja las leyes y normativas de tu país o región, incluidos, entre otros, eludir restricciones de acceso a la red impuestas legalmente, difundir contenido ilegal, lanzar ataques a la red o vulnerar los derechos legítimos de otras personas.",
    ),
    "disclaimerUsageTitle": MessageLookupByLibrary.simpleMessage(
      "Restricciones de uso",
    ),
    "disclaimerWarrantyContent": MessageLookupByLibrary.simpleMessage(
      "El Software se proporciona “tal cual” y “según disponibilidad”, sin garantía de ningún tipo, expresa o implícita, incluidas, entre otras, las garantías de comerciabilidad, idoneidad para un fin concreto, no infracción, disponibilidad ininterrumpida, ausencia de errores o ausencia de vulnerabilidades de seguridad.\n\nLos desarrolladores no garantizan que el Software satisfaga tus necesidades ni que funcione sin interrupciones ni errores.",
    ),
    "disclaimerWarrantyTitle": MessageLookupByLibrary.simpleMessage(
      "Sin garantía",
    ),
    "disconnected": MessageLookupByLibrary.simpleMessage("Desconectado"),
    "disconnecting": MessageLookupByLibrary.simpleMessage("Desconectando…"),
    "discoverNewVersion": MessageLookupByLibrary.simpleMessage(
      "Nueva versión disponible",
    ),
    "dnsHijackDesc": MessageLookupByLibrary.simpleMessage(
      "Sin esta entrada, TUN secuestra todas las consultas DNS al puerto 53 (any:53).",
    ),
    "dnsHijacking": MessageLookupByLibrary.simpleMessage("Secuestro de DNS"),
    "dnsMode": MessageLookupByLibrary.simpleMessage("Modo DNS"),
    "dnsOverrideDesc": MessageLookupByLibrary.simpleMessage(
      "Las entradas añadidas aquí sustituyen el DNS de todos los perfiles de URL y de archivo; lo que no añadas conserva el ajuste del propio perfil. Los perfiles personalizados definen su DNS en su contenido.",
    ),
    "dnsQueries": MessageLookupByLibrary.simpleMessage("Consultas DNS"),
    "domain": MessageLookupByLibrary.simpleMessage("Dominio"),
    "done": MessageLookupByLibrary.simpleMessage("Hecho"),
    "download": MessageLookupByLibrary.simpleMessage("Descarga"),
    "downloadViaRoute": m32,
    "downloadingSingBox": MessageLookupByLibrary.simpleMessage(
      "Descargando sing-box…",
    ),
    "duration": MessageLookupByLibrary.simpleMessage("Duración"),
    "edit": MessageLookupByLibrary.simpleMessage("Editar"),
    "editRule": MessageLookupByLibrary.simpleMessage("Editar regla"),
    "editSsid": MessageLookupByLibrary.simpleMessage("Editar SSID"),
    "editorUnavailable": MessageLookupByLibrary.simpleMessage(
      "Editor no disponible",
    ),
    "elapsed": MessageLookupByLibrary.simpleMessage("Tardó"),
    "emptyFallback": MessageLookupByLibrary.simpleMessage(
      "Respaldo si está vacío",
    ),
    "emptyTip": m33,
    "en": MessageLookupByLibrary.simpleMessage("Inglés"),
    "enabled": MessageLookupByLibrary.simpleMessage("Activado"),
    "entries": MessageLookupByLibrary.simpleMessage(" entradas"),
    "error": MessageLookupByLibrary.simpleMessage("Error"),
    "errorDetails": MessageLookupByLibrary.simpleMessage("Detalles del error"),
    "es": MessageLookupByLibrary.simpleMessage("Español"),
    "exclude": MessageLookupByLibrary.simpleMessage(
      "Ocultar de aplicaciones recientes",
    ),
    "excludeDstPort": MessageLookupByLibrary.simpleMessage(
      "Puertos de destino excluidos",
    ),
    "excludeDstPortDesc": MessageLookupByLibrary.simpleMessage(
      "El tráfico hacia los puertos de destino excluidos no pasa por TUN.",
    ),
    "excludeFilter": MessageLookupByLibrary.simpleMessage(
      "Filtro de exclusión",
    ),
    "excludeInterface": MessageLookupByLibrary.simpleMessage(
      "Interfaces excluidas",
    ),
    "excludeInterfaceDesc": MessageLookupByLibrary.simpleMessage(
      "El tráfico que llega por las interfaces excluidas, como docker0, no pasa por TUN.",
    ),
    "excludeSrcPort": MessageLookupByLibrary.simpleMessage(
      "Puertos de origen excluidos",
    ),
    "excludeSrcPortDesc": MessageLookupByLibrary.simpleMessage(
      "El tráfico desde los puertos de origen excluidos no pasa por TUN.",
    ),
    "excludeSsids": MessageLookupByLibrary.simpleMessage("Excluir SSID"),
    "excludeSsidsDesc": MessageLookupByLibrary.simpleMessage(
      "Al conectarte a una red Wi-Fi con un SSID excluido, el estado de ejecución de la app cambia automáticamente.",
    ),
    "excludeUid": MessageLookupByLibrary.simpleMessage(
      "ID de usuario excluidos",
    ),
    "excludeUidDesc": MessageLookupByLibrary.simpleMessage(
      "El tráfico de los procesos de los ID de usuario excluidos no pasa por TUN.",
    ),
    "existsTip": m34,
    "exit": MessageLookupByLibrary.simpleMessage("Salir"),
    "exitFullScreen": MessageLookupByLibrary.simpleMessage(
      "Salir de pantalla completa",
    ),
    "expectedStatus": MessageLookupByLibrary.simpleMessage("Estado esperado"),
    "expireTime": MessageLookupByLibrary.simpleMessage("Fecha de vencimiento"),
    "exportFile": MessageLookupByLibrary.simpleMessage("Exportar archivo"),
    "exportLogs": MessageLookupByLibrary.simpleMessage("Exportar registros"),
    "exportSuccess": MessageLookupByLibrary.simpleMessage(
      "Exportación completada",
    ),
    "externalController": MessageLookupByLibrary.simpleMessage(
      "Controlador externo",
    ),
    "externalControllerDesc": MessageLookupByLibrary.simpleMessage(
      "El controlador externo permite controlar el núcleo en el puerto 9090.",
    ),
    "externalControllerSecret": MessageLookupByLibrary.simpleMessage(
      "Clave del controlador externo",
    ),
    "externalLink": MessageLookupByLibrary.simpleMessage("Enlace externo"),
    "extraLarge": MessageLookupByLibrary.simpleMessage("Muy grande"),
    "failedCount": m35,
    "failedItem": m36,
    "fakeipFilter": MessageLookupByLibrary.simpleMessage("Filtro Fake-IP"),
    "fakeipFilterMode": MessageLookupByLibrary.simpleMessage(
      "Modo de filtro Fake-IP",
    ),
    "fakeipFilterModeDesc": MessageLookupByLibrary.simpleMessage(
      "En el modo de filtro Fake-IP, la lista negra excluye las coincidencias, la lista blanca aplica Fake-IP solo a las coincidencias y rule coincide según las reglas.",
    ),
    "fakeipRange": MessageLookupByLibrary.simpleMessage("Rango Fake-IP"),
    "fakeipRange6": MessageLookupByLibrary.simpleMessage(
      "Rango Fake-IP (IPv6)",
    ),
    "fakeipTtl": MessageLookupByLibrary.simpleMessage("TTL de Fake-IP"),
    "fallbackFilter": MessageLookupByLibrary.simpleMessage(
      "Filtro de respaldo",
    ),
    "file": MessageLookupByLibrary.simpleMessage("Archivo"),
    "fileDesc": MessageLookupByLibrary.simpleMessage(
      "Sube un archivo de perfil directamente",
    ),
    "fileIsUpdate": MessageLookupByLibrary.simpleMessage(
      "El archivo se ha modificado. ¿Guardar los cambios?",
    ),
    "filter": MessageLookupByLibrary.simpleMessage("Filtro"),
    "filters": MessageLookupByLibrary.simpleMessage("Filtros"),
    "findProcessMode": MessageLookupByLibrary.simpleMessage("Buscar proceso"),
    "firstRunImportHint": MessageLookupByLibrary.simpleMessage(
      "Primer paso: importa un enlace de suscripción o un archivo de configuración.",
    ),
    "followSystem": MessageLookupByLibrary.simpleMessage("Seguir el sistema"),
    "fontSize": MessageLookupByLibrary.simpleMessage("Tamaño"),
    "forceDnsMapping": MessageLookupByLibrary.simpleMessage("Forzar mapeo DNS"),
    "forceDomain": MessageLookupByLibrary.simpleMessage("Forzar dominios"),
    "forceRestartCoreTip": MessageLookupByLibrary.simpleMessage(
      "¿Seguro que quieres forzar el reinicio del núcleo?",
    ),
    "fr": MessageLookupByLibrary.simpleMessage("Francés"),
    "general": MessageLookupByLibrary.simpleMessage("General"),
    "geoResources": MessageLookupByLibrary.simpleMessage("Geo"),
    "geoSkipped": m37,
    "geoUpdated": m38,
    "geodataLoader": MessageLookupByLibrary.simpleMessage(
      "Modo geo de poca memoria",
    ),
    "global": MessageLookupByLibrary.simpleMessage("Global"),
    "go": MessageLookupByLibrary.simpleMessage("Ir"),
    "goDownload": MessageLookupByLibrary.simpleMessage("Descargar"),
    "grid": MessageLookupByLibrary.simpleMessage("Cuadrícula"),
    "hasCacheChange": MessageLookupByLibrary.simpleMessage(
      "¿Guardar los cambios en la caché?",
    ),
    "healthCheck": MessageLookupByLibrary.simpleMessage(
      "Comprobación de estado",
    ),
    "helperCorruptTip": MessageLookupByLibrary.simpleMessage(
      "El servicio auxiliar (Helper) no está disponible; no se puede activar el modo TUN. Reinstala Vessel para restaurarlo.",
    ),
    "hex": MessageLookupByLibrary.simpleMessage("Hex"),
    "hideIp": MessageLookupByLibrary.simpleMessage("Ocultar IP"),
    "hidePassword": MessageLookupByLibrary.simpleMessage("Ocultar contraseña"),
    "hideTimeoutProxies": MessageLookupByLibrary.simpleMessage(
      "Ocultar proxies sin respuesta",
    ),
    "hideTimeoutProxiesDesc": MessageLookupByLibrary.simpleMessage(
      "Omite los proxies cuya última prueba de latencia superó el tiempo de espera",
    ),
    "hopInterval": MessageLookupByLibrary.simpleMessage("Intervalo de salto"),
    "host": MessageLookupByLibrary.simpleMessage("Host"),
    "hours": MessageLookupByLibrary.simpleMessage("horas"),
    "hoursAgo": m39,
    "hoursAgoShort": m40,
    "hue": MessageLookupByLibrary.simpleMessage("Tono"),
    "icon": MessageLookupByLibrary.simpleMessage("Icono"),
    "iconRecords": MessageLookupByLibrary.simpleMessage("Registros de iconos"),
    "ignoreBatteryOptimization": MessageLookupByLibrary.simpleMessage(
      "Ignorar optimización de batería",
    ),
    "importFile": MessageLookupByLibrary.simpleMessage(
      "Importar desde archivo",
    ),
    "importFromLink": MessageLookupByLibrary.simpleMessage(
      "Importar desde enlace",
    ),
    "importingProfile": MessageLookupByLibrary.simpleMessage(
      "Importando perfil…",
    ),
    "inUse": MessageLookupByLibrary.simpleMessage("En uso"),
    "inbound": MessageLookupByLibrary.simpleMessage("Entrada"),
    "includeInterface": MessageLookupByLibrary.simpleMessage(
      "Interfaces incluidas",
    ),
    "includeInterfaceDesc": MessageLookupByLibrary.simpleMessage(
      "Solo el tráfico que llega por las interfaces incluidas pasa por TUN, y las interfaces excluidas dejan de aplicarse.",
    ),
    "includeUid": MessageLookupByLibrary.simpleMessage(
      "ID de usuario incluidos",
    ),
    "includeUidDesc": MessageLookupByLibrary.simpleMessage(
      "Solo el tráfico de los procesos de los ID de usuario incluidos pasa por TUN.",
    ),
    "infiniteTime": MessageLookupByLibrary.simpleMessage("No caduca"),
    "init": MessageLookupByLibrary.simpleMessage("Inicio"),
    "initFailed": MessageLookupByLibrary.simpleMessage("Error al iniciar"),
    "initFailedTip": MessageLookupByLibrary.simpleMessage(
      "Vessel encontró un error al iniciarse y no puede continuar. Copia los detalles para informar del problema. Si sigue ocurriendo, borrar los datos suele permitir que la app vuelva a iniciarse.",
    ),
    "initiator": MessageLookupByLibrary.simpleMessage("Origen de la solicitud"),
    "inputRuleContent": MessageLookupByLibrary.simpleMessage(
      "Introduce el contenido de la regla",
    ),
    "installedAppsPermissionDeniedMessage": MessageLookupByLibrary.simpleMessage(
      "Se denegó el permiso de lista de apps, por lo que no se pueden mostrar las apps instaladas. Concédelo manualmente en los ajustes del sistema.",
    ),
    "installedAppsPermissionDesc": MessageLookupByLibrary.simpleMessage(
      "Este sistema oculta la lista de apps instaladas hasta que se concede el permiso. Autorízalo para configurar el proxy por app.",
    ),
    "installedAppsPermissionRequired": MessageLookupByLibrary.simpleMessage(
      "Se requiere permiso de lista de apps",
    ),
    "intelligentSelected": MessageLookupByLibrary.simpleMessage(
      "Selección inteligente",
    ),
    "interfaceName": MessageLookupByLibrary.simpleMessage("Nombre de interfaz"),
    "interfaceNameDesc": MessageLookupByLibrary.simpleMessage(
      "El nombre de interfaz es la interfaz de red que usan las conexiones salientes.",
    ),
    "interfaceNameMode": MessageLookupByLibrary.simpleMessage(
      "Interfaz de salida",
    ),
    "interfaceNameModeClear": MessageLookupByLibrary.simpleMessage("Ninguna"),
    "interfaceNameModeCustom": MessageLookupByLibrary.simpleMessage(
      "Personalizada",
    ),
    "interfaceNameModeFollow": MessageLookupByLibrary.simpleMessage(
      "Seguir configuración",
    ),
    "internet": MessageLookupByLibrary.simpleMessage("Internet"),
    "interval": MessageLookupByLibrary.simpleMessage("Intervalo"),
    "invalidBackupFile": MessageLookupByLibrary.simpleMessage(
      "Archivo de copia de seguridad no válido. Elige un archivo de copia exportado por esta aplicación y vuelve a intentarlo.",
    ),
    "invalidCidrContent": MessageLookupByLibrary.simpleMessage(
      "Introduce un rango de IP en formato CIDR, como 192.168.0.0/16",
    ),
    "invalidDscpContent": MessageLookupByLibrary.simpleMessage(
      "Una marca DSCP no puede superar 63",
    ),
    "invalidIconSet": MessageLookupByLibrary.simpleMessage(
      "No es un conjunto de iconos válido",
    ),
    "invalidLinkTip": MessageLookupByLibrary.simpleMessage(
      "No es un enlace de suscripción ni un enlace para compartir proxies. Pega un enlace completo de suscripción o de proxy y vuelve a intentarlo.",
    ),
    "invalidListenContent": MessageLookupByLibrary.simpleMessage(
      "Introduce una dirección y un puerto, como 0.0.0.0:1053",
    ),
    "invalidNetworkContent": MessageLookupByLibrary.simpleMessage(
      "Solo se admite tcp o udp",
    ),
    "invalidPolicy": m41,
    "invalidProfileQrcode": MessageLookupByLibrary.simpleMessage(
      "Este código QR no contiene un enlace de perfil. Escanea un código QR con un enlace de suscripción o de perfil, o importa mediante enlace.",
    ),
    "invalidRangeContent": MessageLookupByLibrary.simpleMessage(
      "Introduce números o rangos como 80 u 8000-9000, separados por /",
    ),
    "invalidRuleSet": m42,
    "invalidSubRule": m43,
    "ipAddress": MessageLookupByLibrary.simpleMessage("Dirección IP"),
    "ipAsn": MessageLookupByLibrary.simpleMessage("ASN"),
    "ipExit": MessageLookupByLibrary.simpleMessage("Salida"),
    "ipFlagAbuser": MessageLookupByLibrary.simpleMessage("Historial de abusos"),
    "ipFlagProxy": MessageLookupByLibrary.simpleMessage("Proxy"),
    "ipFlagTor": MessageLookupByLibrary.simpleMessage("Tor"),
    "ipFlagVpn": MessageLookupByLibrary.simpleMessage("VPN"),
    "ipFlags": MessageLookupByLibrary.simpleMessage("Indicadores"),
    "ipOrganization": MessageLookupByLibrary.simpleMessage("Organización"),
    "ipQualityFailed": MessageLookupByLibrary.simpleMessage(
      "No se pudo determinar el tipo de IP",
    ),
    "ipQualityGood": MessageLookupByLibrary.simpleMessage("Buena"),
    "ipQualityLevel": MessageLookupByLibrary.simpleMessage("Nivel"),
    "ipQualityNormal": MessageLookupByLibrary.simpleMessage("Normal"),
    "ipQualityRetry": MessageLookupByLibrary.simpleMessage(
      "Comprobar de nuevo",
    ),
    "ipQualityRisky": MessageLookupByLibrary.simpleMessage("Arriesgada"),
    "ipQualitySource": MessageLookupByLibrary.simpleMessage("Respondido por"),
    "ipQualitySources": MessageLookupByLibrary.simpleMessage("Fuentes"),
    "ipSourceIpMismatch": MessageLookupByLibrary.simpleMessage(
      "IP de salida distinta",
    ),
    "ipSourceNoType": MessageLookupByLibrary.simpleMessage("Sin tipo"),
    "ipSourceRateLimited": MessageLookupByLibrary.simpleMessage(
      "Límite de solicitudes",
    ),
    "ipType": MessageLookupByLibrary.simpleMessage("Tipo"),
    "ipTypeBusiness": MessageLookupByLibrary.simpleMessage("Empresarial"),
    "ipTypeHosting": MessageLookupByLibrary.simpleMessage("Centro de datos"),
    "ipTypeMobile": MessageLookupByLibrary.simpleMessage("Red móvil"),
    "ipTypeResidential": MessageLookupByLibrary.simpleMessage("Residencial"),
    "ipVersion": MessageLookupByLibrary.simpleMessage("Versión de IP"),
    "ipv6Desc": MessageLookupByLibrary.simpleMessage(
      "El tráfico IPv6 solo se recibe mientras IPv6 esté activado.",
    ),
    "ipv6InboundDesc": MessageLookupByLibrary.simpleMessage(
      "Con IPv6 activado, la VPN permite el tráfico IPv6 entrante.",
    ),
    "ipv6Timeout": MessageLookupByLibrary.simpleMessage(
      "Tiempo de espera IPv6 (ms)",
    ),
    "itemsCount": m44,
    "ja": MessageLookupByLibrary.simpleMessage("Japonés"),
    "justNow": MessageLookupByLibrary.simpleMessage("Ahora mismo"),
    "keepAliveIdle": MessageLookupByLibrary.simpleMessage(
      "Inactividad de keep-alive TCP",
    ),
    "keepAliveIntervalDesc": MessageLookupByLibrary.simpleMessage(
      "Intervalo de keep-alive TCP",
    ),
    "kernel": MessageLookupByLibrary.simpleMessage("Núcleo"),
    "key": MessageLookupByLibrary.simpleMessage("Clave"),
    "ko": MessageLookupByLibrary.simpleMessage("Coreano"),
    "label": MessageLookupByLibrary.simpleMessage("Etiqueta"),
    "language": MessageLookupByLibrary.simpleMessage("Idioma"),
    "large": MessageLookupByLibrary.simpleMessage("Grande"),
    "launchInterrupted": MessageLookupByLibrary.simpleMessage(
      "El inicio no se completó",
    ),
    "launchInterruptedTip": MessageLookupByLibrary.simpleMessage(
      "La última vez, la app se cerró inesperadamente mientras se iniciaba. En este inicio se ha omitido la configuración automática; puedes iniciarla manualmente para reintentarlo.",
    ),
    "light": MessageLookupByLibrary.simpleMessage("Claro"),
    "lineIssueTip": m45,
    "lineWrap": MessageLookupByLibrary.simpleMessage("Ajuste de línea"),
    "link": MessageLookupByLibrary.simpleMessage("Enlace"),
    "linkDesc": MessageLookupByLibrary.simpleMessage(
      "Obtén un perfil desde un enlace de suscripción o un enlace para compartir proxies",
    ),
    "liquidGlass": MessageLookupByLibrary.simpleMessage("Liquid Glass"),
    "listDisplay": MessageLookupByLibrary.simpleMessage(
      "Visualización de la lista",
    ),
    "listen": MessageLookupByLibrary.simpleMessage("Escucha"),
    "listenRoutingMark": MessageLookupByLibrary.simpleMessage(
      "Marca de enrutamiento de escucha",
    ),
    "listenRoutingMarkDesc": MessageLookupByLibrary.simpleMessage(
      "La marca de enrutamiento de escucha solo funciona en Linux.",
    ),
    "liveConnections": MessageLookupByLibrary.simpleMessage(
      "Conexiones activas",
    ),
    "loading": MessageLookupByLibrary.simpleMessage("Cargando…"),
    "local": MessageLookupByLibrary.simpleMessage("Local"),
    "localNetworkDeniedTip": MessageLookupByLibrary.simpleMessage(
      "Permiso de red local denegado: con la pila gvisor, la LAN no es accesible.",
    ),
    "locationPermission": MessageLookupByLibrary.simpleMessage(
      "Permiso de ubicación",
    ),
    "locationPermissionDeniedMessage": MessageLookupByLibrary.simpleMessage(
      "Se denegó el permiso de ubicación, por lo que no se puede leer el nombre de la red Wi-Fi actual. Activa el permiso de ubicación manualmente en los ajustes del sistema.",
    ),
    "locationPermissionDesc": MessageLookupByLibrary.simpleMessage(
      "El sistema requiere el permiso de ubicación para leer el nombre de la red Wi-Fi. En Android elige “Permitir todo el tiempo”; de lo contrario, no se podrá leer el nombre de la red Wi-Fi mientras la app esté en segundo plano.",
    ),
    "locationPermissionGuide": m46,
    "locationPermissionRequired": MessageLookupByLibrary.simpleMessage(
      "Se requiere permiso de ubicación",
    ),
    "log": MessageLookupByLibrary.simpleMessage("Registro"),
    "logLevel": MessageLookupByLibrary.simpleMessage("Nivel de registro"),
    "logcat": MessageLookupByLibrary.simpleMessage("Logcat"),
    "logcatDesc": MessageLookupByLibrary.simpleMessage(
      "Si desactivas Logcat, se oculta la entrada de registros.",
    ),
    "logs": MessageLookupByLibrary.simpleMessage("Registros"),
    "logsAndDiagnostics": MessageLookupByLibrary.simpleMessage(
      "Registros y diagnóstico",
    ),
    "logsRetentionNote": m47,
    "loopback": MessageLookupByLibrary.simpleMessage(
      "Exención de loopback de UWP",
    ),
    "loose": MessageLookupByLibrary.simpleMessage("Amplio"),
    "mainScreen": MessageLookupByLibrary.simpleMessage("Principal"),
    "matchCase": MessageLookupByLibrary.simpleMessage(
      "Coincidir mayúsculas y minúsculas",
    ),
    "matchSourceIp": MessageLookupByLibrary.simpleMessage(
      "Coincidir con IP de origen",
    ),
    "matchTarget": MessageLookupByLibrary.simpleMessage("MATCH-TARGET"),
    "maxFailedTimes": MessageLookupByLibrary.simpleMessage("Máximo de fallos"),
    "maxLengthTip": m48,
    "maximize": MessageLookupByLibrary.simpleMessage("Maximizar"),
    "memoryInfo": MessageLookupByLibrary.simpleMessage(
      "Información de memoria",
    ),
    "mihomoOnly": MessageLookupByLibrary.simpleMessage("solo mihomo"),
    "mihomoOnlyNote": MessageLookupByLibrary.simpleMessage(
      "Se aplica solo mientras el núcleo sea mihomo.",
    ),
    "minimize": MessageLookupByLibrary.simpleMessage("Minimizar"),
    "minimizeOnExit": MessageLookupByLibrary.simpleMessage(
      "Minimizar al salir",
    ),
    "minutes": MessageLookupByLibrary.simpleMessage("minutos"),
    "minutesAgo": m49,
    "minutesAgoShort": m50,
    "mode": MessageLookupByLibrary.simpleMessage("Modo"),
    "monthsAgo": m51,
    "monthsAgoShort": m52,
    "more": MessageLookupByLibrary.simpleMessage("Más"),
    "name": MessageLookupByLibrary.simpleMessage("Nombre"),
    "nameResolution": MessageLookupByLibrary.simpleMessage("Resolución"),
    "network": MessageLookupByLibrary.simpleMessage("Red"),
    "networkAccessDeniedError": m53,
    "networkBadResponseError": m54,
    "networkCancelledError": MessageLookupByLibrary.simpleMessage(
      "Se canceló la solicitud",
    ),
    "networkConnectionError": MessageLookupByLibrary.simpleMessage(
      "No se pudo conectar con el servidor. Comprueba tu conexión de red o los ajustes del proxy",
    ),
    "networkHostLookupError": MessageLookupByLibrary.simpleMessage(
      "No se pudo resolver la dirección del servidor. Comprueba que la URL sea correcta y que el DNS funcione",
    ),
    "networkNotFoundError": m55,
    "networkRateLimitedError": MessageLookupByLibrary.simpleMessage(
      "Demasiadas solicitudes (HTTP 429). Espera un momento e inténtalo de nuevo",
    ),
    "networkRequestFailed": m56,
    "networkServerError": m57,
    "networkSpeed": MessageLookupByLibrary.simpleMessage("Velocidad de red"),
    "networkTakeover": MessageLookupByLibrary.simpleMessage(
      "Control del tráfico",
    ),
    "networkTimeoutError": MessageLookupByLibrary.simpleMessage(
      "Se agotó el tiempo de espera de la solicitud. Comprueba tu red o el proxy e inténtalo de nuevo",
    ),
    "networkTlsError": MessageLookupByLibrary.simpleMessage(
      "Falló la conexión segura. Puede que el certificado del servidor no sea válido o que la conexión esté siendo interceptada. Comprueba que el enlace es correcto y que la hora del sistema es exacta, y vuelve a intentarlo.",
    ),
    "nextMatch": MessageLookupByLibrary.simpleMessage("Coincidencia siguiente"),
    "noData": MessageLookupByLibrary.simpleMessage("Sin datos"),
    "noLongerRemind": MessageLookupByLibrary.simpleMessage(
      "No volver a recordármelo",
    ),
    "noNetworkApp": MessageLookupByLibrary.simpleMessage("Apps sin red"),
    "noProfileSelected": MessageLookupByLibrary.simpleMessage(
      "Ningún perfil seleccionado",
    ),
    "noResolve": MessageLookupByLibrary.simpleMessage("No resolver IP"),
    "noResolveHostname": MessageLookupByLibrary.simpleMessage(
      "No resolver nombre de host",
    ),
    "noSearchResults": MessageLookupByLibrary.simpleMessage(
      "No hay resultados",
    ),
    "nodes": MessageLookupByLibrary.simpleMessage("Nodos"),
    "none": MessageLookupByLibrary.simpleMessage("Ninguno"),
    "notRunning": MessageLookupByLibrary.simpleMessage("Detenido"),
    "notSelectedTip": MessageLookupByLibrary.simpleMessage(
      "No se puede seleccionar el grupo de proxies actual",
    ),
    "nullProfileDesc": MessageLookupByLibrary.simpleMessage(
      "Añade un perfil para empezar",
    ),
    "nullTip": m58,
    "numberRangeTip": m59,
    "numberTip": m60,
    "obfs": MessageLookupByLibrary.simpleMessage("Ofuscación"),
    "obfsHost": MessageLookupByLibrary.simpleMessage("Host de ofuscación"),
    "obfsMode": MessageLookupByLibrary.simpleMessage("Modo de ofuscación"),
    "obfsParam": MessageLookupByLibrary.simpleMessage(
      "Parámetro de ofuscación",
    ),
    "obfsPassword": MessageLookupByLibrary.simpleMessage(
      "Contraseña de ofuscación",
    ),
    "onDemand": MessageLookupByLibrary.simpleMessage("Bajo demanda"),
    "onlyStatisticsProxy": MessageLookupByLibrary.simpleMessage(
      "Contar solo el tráfico del proxy",
    ),
    "optional": MessageLookupByLibrary.simpleMessage("Opcional"),
    "options": MessageLookupByLibrary.simpleMessage("Opciones"),
    "other": MessageLookupByLibrary.simpleMessage("Otros"),
    "outbound": MessageLookupByLibrary.simpleMessage("Salida"),
    "outboundIp": MessageLookupByLibrary.simpleMessage("IP de salida"),
    "outboundProbeFailed": MessageLookupByLibrary.simpleMessage(
      "La sonda de salida falló",
    ),
    "outboundProbeFailedNextStep": MessageLookupByLibrary.simpleMessage(
      "El núcleo sigue en marcha; el destino de la sonda puede ser inalcanzable. Reintenta la sonda o cambia de nodo.",
    ),
    "overrideEntries": MessageLookupByLibrary.simpleMessage(
      "Entradas de sobrescritura",
    ),
    "parsePureIp": MessageLookupByLibrary.simpleMessage("Analizar IP pura"),
    "password": MessageLookupByLibrary.simpleMessage("Contraseña"),
    "paste": MessageLookupByLibrary.simpleMessage("Pegar"),
    "pickFromAlbum": MessageLookupByLibrary.simpleMessage("Elegir del álbum"),
    "pinWindow": MessageLookupByLibrary.simpleMessage("Fijar ventana"),
    "pleaseUploadValidQrcode": MessageLookupByLibrary.simpleMessage(
      "Sube un código QR válido",
    ),
    "plugin": MessageLookupByLibrary.simpleMessage("Complemento"),
    "pluginHost": MessageLookupByLibrary.simpleMessage("Host del complemento"),
    "pluginMode": MessageLookupByLibrary.simpleMessage("Modo del complemento"),
    "ports": MessageLookupByLibrary.simpleMessage("Puertos"),
    "preSharedKey": MessageLookupByLibrary.simpleMessage("Clave precompartida"),
    "prerequisites": MessageLookupByLibrary.simpleMessage("Requisitos previos"),
    "previousMatch": MessageLookupByLibrary.simpleMessage(
      "Coincidencia anterior",
    ),
    "privateKey": MessageLookupByLibrary.simpleMessage("Clave privada"),
    "privateKeyPassphrase": MessageLookupByLibrary.simpleMessage(
      "Frase de contraseña de la clave privada",
    ),
    "process": MessageLookupByLibrary.simpleMessage("Proceso"),
    "profile": MessageLookupByLibrary.simpleMessage("Perfil"),
    "profileAutoUpdateIntervalInvalidValidationDesc":
        MessageLookupByLibrary.simpleMessage(
          "Introduce un intervalo válido. Introduce un número de minutos mayor que 0, por ejemplo 60.",
        ),
    "profileAutoUpdateIntervalNullValidationDesc":
        MessageLookupByLibrary.simpleMessage(
          "Introduce el intervalo de actualización automática",
        ),
    "profileCoreAndroidNote": MessageLookupByLibrary.simpleMessage(
      "En Android, el tiempo de ejecución VPN de sing-box toma el control.",
    ),
    "profileCoreWindowsNote": MessageLookupByLibrary.simpleMessage(
      "En Windows, sing-box se ejecuta como un subproceso, así que coloque primero su binario.",
    ),
    "profileDeleted": m61,
    "profileHasUpdate": MessageLookupByLibrary.simpleMessage(
      "El perfil se ha modificado. ¿Desactivar la actualización automática?",
    ),
    "profileImportedNextStepCurrent": MessageLookupByLibrary.simpleMessage(
      "Ahora es el perfil actual. Toca el anillo en la pantalla principal para conectarte.",
    ),
    "profileImportedNextStepOther": MessageLookupByLibrary.simpleMessage(
      "Selecciónalo en la página de perfiles para usarlo.",
    ),
    "profileImportedSummary": m62,
    "profileImportedSummaryUnknown": m63,
    "profileNameNullValidationDesc": MessageLookupByLibrary.simpleMessage(
      "Introduce el nombre del perfil",
    ),
    "profileUrlInvalidValidationDesc": MessageLookupByLibrary.simpleMessage(
      "Introduce una URL de perfil válida. Por ejemplo, https://example.com/subscription. Comprueba que el enlace está completo y vuelve a intentarlo.",
    ),
    "profileUrlNullValidationDesc": MessageLookupByLibrary.simpleMessage(
      "Introduce la URL del perfil",
    ),
    "profiles": MessageLookupByLibrary.simpleMessage("Perfiles"),
    "profilesImportedCount": m64,
    "profilesSort": MessageLookupByLibrary.simpleMessage("Ordenar perfiles"),
    "project": MessageLookupByLibrary.simpleMessage("Proyecto"),
    "protocol": MessageLookupByLibrary.simpleMessage("Protocolo"),
    "protocolParam": MessageLookupByLibrary.simpleMessage(
      "Parámetro del protocolo",
    ),
    "proxies": MessageLookupByLibrary.simpleMessage("Proxies"),
    "proxiesProfileLabel": m65,
    "proxyGroup": MessageLookupByLibrary.simpleMessage("Grupo de proxies"),
    "proxyProviders": MessageLookupByLibrary.simpleMessage(
      "Proveedores de proxies",
    ),
    "proxySettings": MessageLookupByLibrary.simpleMessage(
      "Proxy y prueba de velocidad",
    ),
    "proxyType": MessageLookupByLibrary.simpleMessage("Tipo de proxy"),
    "pruneCache": MessageLookupByLibrary.simpleMessage("Depurar caché"),
    "pruneCacheDone": m66,
    "pruneCacheTip": MessageLookupByLibrary.simpleMessage(
      "¿Depurar los archivos de caché huérfanos que ningún perfil o proveedor referencia? Los archivos referenciados se conservan.",
    ),
    "publicKey": MessageLookupByLibrary.simpleMessage("Clave pública"),
    "pureBlack": MessageLookupByLibrary.simpleMessage("Negro puro"),
    "pureBlackMode": MessageLookupByLibrary.simpleMessage("Modo negro puro"),
    "qrcode": MessageLookupByLibrary.simpleMessage("Código QR"),
    "qrcodeDesc": MessageLookupByLibrary.simpleMessage(
      "Escanea un código QR para obtener un perfil",
    ),
    "quickActions": MessageLookupByLibrary.simpleMessage("Acciones rápidas"),
    "quickEdit": MessageLookupByLibrary.simpleMessage("Edición rápida"),
    "recentRequests": MessageLookupByLibrary.simpleMessage(
      "Solicitudes recientes",
    ),
    "redo": MessageLookupByLibrary.simpleMessage("Rehacer"),
    "regex": MessageLookupByLibrary.simpleMessage("Expresión regular"),
    "remote": MessageLookupByLibrary.simpleMessage("Remoto"),
    "remoteDestination": MessageLookupByLibrary.simpleMessage("Destino remoto"),
    "remoteDnsResolve": MessageLookupByLibrary.simpleMessage(
      "Resolución DNS remota",
    ),
    "remove": MessageLookupByLibrary.simpleMessage("Quitar"),
    "rename": MessageLookupByLibrary.simpleMessage("Renombrar"),
    "replace": MessageLookupByLibrary.simpleMessage("Reemplazar"),
    "replaceAll": MessageLookupByLibrary.simpleMessage("Reemplazar todo"),
    "request": MessageLookupByLibrary.simpleMessage("Solicitud"),
    "requests": MessageLookupByLibrary.simpleMessage("Solicitudes"),
    "requestsAndUpdates": MessageLookupByLibrary.simpleMessage(
      "Solicitudes y actualizaciones",
    ),
    "required": MessageLookupByLibrary.simpleMessage("Obligatorio"),
    "reset": MessageLookupByLibrary.simpleMessage("Restablecer"),
    "resetPageChangesTip": MessageLookupByLibrary.simpleMessage(
      "Esta página tiene cambios. ¿Seguro que quieres restablecer?",
    ),
    "resetSettings": MessageLookupByLibrary.simpleMessage(
      "Restablecer ajustes predeterminados",
    ),
    "resetSettingsDataDesc": MessageLookupByLibrary.simpleMessage(
      "Las suscripciones, los perfiles y los datos de la cuenta no se verán afectados.",
    ),
    "resetSettingsDesc": MessageLookupByLibrary.simpleMessage(
      "Todos los ajustes se restablecerán a sus valores predeterminados (los valores de fábrica ajustados).",
    ),
    "resetSettingsDone": MessageLookupByLibrary.simpleMessage(
      "Ajustes predeterminados restablecidos",
    ),
    "resetSettingsReconnectDesc": MessageLookupByLibrary.simpleMessage(
      "La conexión en curso se desconectará y se volverá a conectar con los ajustes predeterminados.",
    ),
    "resourceUpdateInterval": MessageLookupByLibrary.simpleMessage(
      "Intervalo de actualización automática",
    ),
    "resourceUpdateIntervalTip": MessageLookupByLibrary.simpleMessage(
      "El intervalo de actualización automática debe ser mayor que 0",
    ),
    "resources": MessageLookupByLibrary.simpleMessage("Recursos"),
    "respectRules": MessageLookupByLibrary.simpleMessage("Respetar reglas"),
    "respectRulesDesc": MessageLookupByLibrary.simpleMessage(
      "Respetar reglas enruta las conexiones DNS según las reglas y requiere un Proxy Server Nameserver.",
    ),
    "restart": MessageLookupByLibrary.simpleMessage("Reiniciar"),
    "restartCoreTip": MessageLookupByLibrary.simpleMessage(
      "¿Seguro que quieres reiniciar el núcleo?",
    ),
    "restore": MessageLookupByLibrary.simpleMessage("Restaurar"),
    "restoreAllData": MessageLookupByLibrary.simpleMessage(
      "Restaurar todos los datos",
    ),
    "restoreConvertedProfiles": m67,
    "restoreDefaults": MessageLookupByLibrary.simpleMessage(
      "Restablecer predeterminados",
    ),
    "restoreOnlyConfig": MessageLookupByLibrary.simpleMessage(
      "Restaurar solo los perfiles",
    ),
    "restoreOverwriteAllTip": MessageLookupByLibrary.simpleMessage(
      "La restauración sobrescribe todos los datos actuales (perfiles y ajustes) con la copia de seguridad. Los datos sobrescritos no se pueden recuperar. Antes se guarda una instantánea de los datos actuales para poder revertir. ¿Continuar?",
    ),
    "restoreOverwriteProfilesTip": MessageLookupByLibrary.simpleMessage(
      "La restauración sobrescribe los perfiles actuales con los de la copia de seguridad. Los perfiles sobrescritos no se pueden recuperar. Antes se guarda una instantánea de los datos actuales para poder revertir. ¿Continuar?",
    ),
    "restoreSnapshotSaved": m68,
    "restoreSuccess": MessageLookupByLibrary.simpleMessage(
      "Restauración completada",
    ),
    "restoreUnconvertedProfiles": m69,
    "result": MessageLookupByLibrary.simpleMessage("Resultado"),
    "retry": MessageLookupByLibrary.simpleMessage("Reintentar"),
    "retryProbe": MessageLookupByLibrary.simpleMessage("Reintentar sonda"),
    "routeAddress": MessageLookupByLibrary.simpleMessage("Direcciones de ruta"),
    "routeExcludeAddress": MessageLookupByLibrary.simpleMessage(
      "Direcciones excluidas de la ruta",
    ),
    "routingTemplateDefault": MessageLookupByLibrary.simpleMessage(
      "Vessel predeterminado",
    ),
    "routingTemplateKeepOriginal": MessageLookupByLibrary.simpleMessage(
      "Conservar la configuración original",
    ),
    "ru": MessageLookupByLibrary.simpleMessage("Ruso"),
    "rule": MessageLookupByLibrary.simpleMessage("Regla"),
    "ruleActionAndDesc": MessageLookupByLibrary.simpleMessage(
      "Regla lógica AND",
    ),
    "ruleActionDomainDesc": MessageLookupByLibrary.simpleMessage(
      "Coincide con el dominio completo",
    ),
    "ruleActionDomainKeywordDesc": MessageLookupByLibrary.simpleMessage(
      "Coincide con una palabra clave del dominio",
    ),
    "ruleActionDomainRegexDesc": MessageLookupByLibrary.simpleMessage(
      "Coincide con una expresión regular de dominio",
    ),
    "ruleActionDomainSuffixDesc": MessageLookupByLibrary.simpleMessage(
      "Coincide con un sufijo de dominio",
    ),
    "ruleActionDomainWildcardDesc": MessageLookupByLibrary.simpleMessage(
      "Coincidencia con comodines; solo se admiten * y ?",
    ),
    "ruleActionDscpDesc": MessageLookupByLibrary.simpleMessage(
      "Coincide con la marca DSCP (solo entrada UDP de tproxy)",
    ),
    "ruleActionDstPortDesc": MessageLookupByLibrary.simpleMessage(
      "Coincide con el rango de puertos de destino",
    ),
    "ruleActionGeoipDesc": MessageLookupByLibrary.simpleMessage(
      "Coincide con el código de país de la IP",
    ),
    "ruleActionGeositeDesc": MessageLookupByLibrary.simpleMessage(
      "Coincide con los dominios de Geosite",
    ),
    "ruleActionInNameDesc": MessageLookupByLibrary.simpleMessage(
      "Coincide con el nombre de la entrada",
    ),
    "ruleActionInPortDesc": MessageLookupByLibrary.simpleMessage(
      "Coincide con el puerto de entrada",
    ),
    "ruleActionInTypeDesc": MessageLookupByLibrary.simpleMessage(
      "Coincide con el tipo de entrada",
    ),
    "ruleActionInUserDesc": MessageLookupByLibrary.simpleMessage(
      "Coincide con el nombre de usuario de entrada; separa varios usuarios con /",
    ),
    "ruleActionIpAsnDesc": MessageLookupByLibrary.simpleMessage(
      "Coincide con el ASN de la IP",
    ),
    "ruleActionIpCidr6Desc": MessageLookupByLibrary.simpleMessage(
      "Coincide con un rango de direcciones IP; IP-CIDR6 es solo un alias",
    ),
    "ruleActionIpCidrDesc": MessageLookupByLibrary.simpleMessage(
      "Coincide con un rango de direcciones IP",
    ),
    "ruleActionIpSuffixDesc": MessageLookupByLibrary.simpleMessage(
      "Coincide con un rango de sufijo de IP",
    ),
    "ruleActionMatchDesc": MessageLookupByLibrary.simpleMessage(
      "Coincide con todas las solicitudes, sin necesidad de condiciones",
    ),
    "ruleActionNetworkDesc": MessageLookupByLibrary.simpleMessage(
      "Coincide con TCP o UDP",
    ),
    "ruleActionNotDesc": MessageLookupByLibrary.simpleMessage(
      "Regla lógica NOT",
    ),
    "ruleActionOrDesc": MessageLookupByLibrary.simpleMessage("Regla lógica OR"),
    "ruleActionProcessNameDesc": MessageLookupByLibrary.simpleMessage(
      "Coincide con el nombre del proceso; en Android coincide con el nombre del paquete",
    ),
    "ruleActionProcessNameRegexDesc": MessageLookupByLibrary.simpleMessage(
      "Coincide con una expresión regular del nombre del proceso; en Android coincide con el nombre del paquete",
    ),
    "ruleActionProcessNameWildcardDesc": MessageLookupByLibrary.simpleMessage(
      "Coincide con comodines en el nombre del proceso; solo se admiten * y ?",
    ),
    "ruleActionProcessPathDesc": MessageLookupByLibrary.simpleMessage(
      "Coincide con la ruta completa del proceso",
    ),
    "ruleActionProcessPathRegexDesc": MessageLookupByLibrary.simpleMessage(
      "Coincide con una expresión regular de la ruta del proceso",
    ),
    "ruleActionProcessPathWildcardDesc": MessageLookupByLibrary.simpleMessage(
      "Coincide con comodines en la ruta del proceso; solo se admiten * y ?",
    ),
    "ruleActionRematchNameDesc": MessageLookupByLibrary.simpleMessage(
      "Coincide con el nombre de rematch; separa varios nombres con /",
    ),
    "ruleActionRuleSetDesc": MessageLookupByLibrary.simpleMessage(
      "Hace referencia a un conjunto de reglas; requiere rule-providers",
    ),
    "ruleActionSrcGeoipDesc": MessageLookupByLibrary.simpleMessage(
      "Coincide con el código de país de la IP de origen",
    ),
    "ruleActionSrcIpAsnDesc": MessageLookupByLibrary.simpleMessage(
      "Coincide con el ASN de la IP de origen",
    ),
    "ruleActionSrcIpCidrDesc": MessageLookupByLibrary.simpleMessage(
      "Coincide con un rango de direcciones IP de origen",
    ),
    "ruleActionSrcIpSuffixDesc": MessageLookupByLibrary.simpleMessage(
      "Coincide con un rango de sufijo de IP de origen",
    ),
    "ruleActionSrcPortDesc": MessageLookupByLibrary.simpleMessage(
      "Coincide con el rango de puertos de origen",
    ),
    "ruleActionSubRuleDesc": MessageLookupByLibrary.simpleMessage(
      "Coincide con una subregla; cuidado con los paréntesis",
    ),
    "ruleActionUidDesc": MessageLookupByLibrary.simpleMessage(
      "Coincide con el ID de usuario de Linux",
    ),
    "rulePresetBittorrentDirect": MessageLookupByLibrary.simpleMessage(
      "BitTorrent directo",
    ),
    "rulePresetBlockDot": MessageLookupByLibrary.simpleMessage(
      "Bloquear DNS sobre TLS",
    ),
    "rulePresetBlockLoopback": MessageLookupByLibrary.simpleMessage(
      "Bloquear bucle del proxy",
    ),
    "rulePresetBlockQuic": MessageLookupByLibrary.simpleMessage(
      "Bloquear QUIC",
    ),
    "rulePresetBlockStun": MessageLookupByLibrary.simpleMessage(
      "Bloquear STUN",
    ),
    "rulePresetLanDirect": MessageLookupByLibrary.simpleMessage("LAN directa"),
    "rulePresetSystemServicesDirect": MessageLookupByLibrary.simpleMessage(
      "Apple y Microsoft directos",
    ),
    "ruleProviders": MessageLookupByLibrary.simpleMessage(
      "Proveedores de reglas",
    ),
    "ruleSetEmptyTip": MessageLookupByLibrary.simpleMessage(
      "El conjunto de reglas no tiene entradas utilizables",
    ),
    "ruleSetInvalidTip": MessageLookupByLibrary.simpleMessage(
      "No se puede leer este archivo mrs. Asegúrate de que el archivo está completo y en formato mrs, y vuelve a intentarlo.",
    ),
    "ruleSetMixedTip": MessageLookupByLibrary.simpleMessage(
      "El conjunto de reglas mezcla dominios y rangos de IP, por lo que no se puede determinar su tipo",
    ),
    "ruleTarget": MessageLookupByLibrary.simpleMessage("Destino de la regla"),
    "rules": MessageLookupByLibrary.simpleMessage("Reglas"),
    "runTime": MessageLookupByLibrary.simpleMessage("Tiempo de ejecución"),
    "running": MessageLookupByLibrary.simpleMessage("En ejecución"),
    "runningCore": MessageLookupByLibrary.simpleMessage("Núcleo en ejecución"),
    "runtimeConfig": MessageLookupByLibrary.simpleMessage(
      "Configuración de ejecución",
    ),
    "safeMode": MessageLookupByLibrary.simpleMessage("Modo seguro"),
    "safeModeAppTitle": m70,
    "saturation": MessageLookupByLibrary.simpleMessage("Saturación"),
    "save": MessageLookupByLibrary.simpleMessage("Guardar"),
    "saveChanges": MessageLookupByLibrary.simpleMessage(
      "¿Guardar los cambios?",
    ),
    "search": MessageLookupByLibrary.simpleMessage("Buscar"),
    "seconds": MessageLookupByLibrary.simpleMessage("segundos"),
    "secondsCount": m71,
    "selectAll": MessageLookupByLibrary.simpleMessage("Seleccionar todo"),
    "selected": MessageLookupByLibrary.simpleMessage("Seleccionado"),
    "server": MessageLookupByLibrary.simpleMessage("Servidor"),
    "serviceCheck": MessageLookupByLibrary.simpleMessage("Comprobar"),
    "serviceFailed": MessageLookupByLibrary.simpleMessage(
      "Error en la comprobación",
    ),
    "serviceStatus": MessageLookupByLibrary.simpleMessage(
      "Estado del servicio",
    ),
    "settings": MessageLookupByLibrary.simpleMessage("Ajustes"),
    "shareLinkUnreadable": m72,
    "shareLinksInvalid": MessageLookupByLibrary.simpleMessage(
      "No se pudo leer ningún proxy de los enlaces. Asegúrate de que los enlaces están completos y no han caducado, y vuelve a intentarlo.",
    ),
    "show": MessageLookupByLibrary.simpleMessage("Mostrar"),
    "showLess": MessageLookupByLibrary.simpleMessage("Contraer"),
    "showMore": MessageLookupByLibrary.simpleMessage("Expandir"),
    "showNotificationStopAction": MessageLookupByLibrary.simpleMessage(
      "Botón de detener en la notificación",
    ),
    "showPassword": MessageLookupByLibrary.simpleMessage("Mostrar contraseña"),
    "silentLaunch": MessageLookupByLibrary.simpleMessage("Inicio silencioso"),
    "silentLaunchDesc": MessageLookupByLibrary.simpleMessage(
      "El inicio silencioso arranca sin mostrar la ventana.",
    ),
    "singBoxBinaryMissing": MessageLookupByLibrary.simpleMessage(
      "No se encontró el binario de sing-box",
    ),
    "singBoxDegradationKindChain": MessageLookupByLibrary.simpleMessage(
      "Cadenas",
    ),
    "singBoxDegradationKindGroupDropped": MessageLookupByLibrary.simpleMessage(
      "Grupos eliminados",
    ),
    "singBoxDegradationKindGroupMember": MessageLookupByLibrary.simpleMessage(
      "Miembros de grupo",
    ),
    "singBoxDegradationKindGroupNested": MessageLookupByLibrary.simpleMessage(
      "Grupos anidados",
    ),
    "singBoxDegradationKindGroupType": MessageLookupByLibrary.simpleMessage(
      "Tipos de grupo",
    ),
    "singBoxDegradationKindNodeProtocol": MessageLookupByLibrary.simpleMessage(
      "Protocolos de nodo",
    ),
    "singBoxDegradationKindOther": MessageLookupByLibrary.simpleMessage("Otro"),
    "singBoxDegradationKindRouting": MessageLookupByLibrary.simpleMessage(
      "Enrutamiento",
    ),
    "singBoxDegradationReasonChain": MessageLookupByLibrary.simpleMessage(
      "El destino de la cadena no está disponible en sing-box, así que la cadena no se aplica. Para que esto surta efecto, cambia al núcleo mihomo.",
    ),
    "singBoxDegradationReasonChainGroup": MessageLookupByLibrary.simpleMessage(
      "El dialer-proxy de grupo no tiene equivalente en sing-box. Para que esto surta efecto, cambia al núcleo mihomo.",
    ),
    "singBoxDegradationReasonGroupCycle": MessageLookupByLibrary.simpleMessage(
      "Sus miembros forman un ciclo de referencias; el grupo completo no se traslada. Corrige las referencias de los miembros y vuelve a importar, o cambia al núcleo mihomo.",
    ),
    "singBoxDegradationReasonGroupDropped": MessageLookupByLibrary.simpleMessage(
      "Todos los miembros están indisponibles, así que el grupo se eliminó. Comprueba que los nodos miembros funcionan y vuelve a importar, o cambia al núcleo mihomo.",
    ),
    "singBoxDegradationReasonGroupMember": m73,
    "singBoxDegradationReasonGroupMemberReject":
        MessageLookupByLibrary.simpleMessage(
          "REJECT no tiene salida en sing-box y se eliminó. Para que esto surta efecto, cambia al núcleo mihomo.",
        ),
    "singBoxDegradationReasonGroupNested": MessageLookupByLibrary.simpleMessage(
      "Sus miembros incluyen otros grupos; los grupos anidados no se trasladan. Expande los grupos anidados en nodos y vuelve a importar, o cambia al núcleo mihomo.",
    ),
    "singBoxDegradationReasonGroupType": m74,
    "singBoxDegradationReasonNodeProtocol": m75,
    "singBoxDegradationReasonNodeUnusable": MessageLookupByLibrary.simpleMessage(
      "Falta un campo que sing-box requiere (la dirección local de WireGuard). Añade la dirección local de WireGuard y vuelve a importar.",
    ),
    "singBoxDegradationReasonRouting": m76,
    "singBoxDegradationRoutingItemName": MessageLookupByLibrary.simpleMessage(
      "Reglas de enrutamiento de la suscripción",
    ),
    "singBoxDegradationSourceChain": MessageLookupByLibrary.simpleMessage(
      "链式前置目标在 sing-box 下不可用，未写 detour",
    ),
    "singBoxDegradationSourceChainGroup": MessageLookupByLibrary.simpleMessage(
      "组级 dialer-proxy 在 sing-box 无对应字段",
    ),
    "singBoxDegradationSourceGroupCycle": MessageLookupByLibrary.simpleMessage(
      "组成员引用成环，整组未承接",
    ),
    "singBoxDegradationSourceGroupDropped":
        MessageLookupByLibrary.simpleMessage("组内成员全部不可用"),
    "singBoxDegradationSourceGroupNested": MessageLookupByLibrary.simpleMessage(
      "组成员嵌套超过一层，整组未承接",
    ),
    "singBoxDegradationSourceGroupType": m77,
    "singBoxDegradationSourceMember": m78,
    "singBoxDegradationSourceProtocol": m79,
    "singBoxDegradationSourceReject": MessageLookupByLibrary.simpleMessage(
      "REJECT 成员在 sing-box 1.13+ 无对应出站，已剪除",
    ),
    "singBoxDegradationSourceRouting": m80,
    "singBoxDegradationSourceWireguard": MessageLookupByLibrary.simpleMessage(
      "wireguard 节点缺少本地地址（ip/ipv6）",
    ),
    "singBoxDegradationsAllCarried": MessageLookupByLibrary.simpleMessage(
      "Todo se traslada a sing-box",
    ),
    "singBoxDegradationsCount": m81,
    "singBoxDegradationsImportSummary": m82,
    "singBoxDegradationsImportTitle": MessageLookupByLibrary.simpleMessage(
      "Importado, con degradaciones de sing-box",
    ),
    "singBoxDegradationsNative": MessageLookupByLibrary.simpleMessage(
      "Configuración nativa de sing-box, usada tal cual: nada se traduce, por lo que no aplica ninguna lista de degradación",
    ),
    "singBoxDegradationsTitle": MessageLookupByLibrary.simpleMessage(
      "Degradaciones de sing-box",
    ),
    "singBoxDegradationsView": MessageLookupByLibrary.simpleMessage(
      "Ver la lista",
    ),
    "singBoxDetailEmptyOrUnknownClash": MessageLookupByLibrary.simpleMessage(
      "La configuración está vacía o no es una configuración de Clash reconocible",
    ),
    "singBoxDetailMihomoStopFailed": MessageLookupByLibrary.simpleMessage(
      "No se pudo detener mihomo, por lo que sing-box no se inició, para evitar que ambos núcleos funcionen a la vez.",
    ),
    "singBoxDetailMihomoStopUnreleased": MessageLookupByLibrary.simpleMessage(
      "mihomo respondió a la detención, pero su estado o sus puertos aún no se han liberado, por lo que sing-box no se inició.",
    ),
    "singBoxDetailNativeForMihomo": MessageLookupByLibrary.simpleMessage(
      "Esta configuración es una configuración nativa de sing-box que mihomo no puede usar; cambia al núcleo sing-box",
    ),
    "singBoxDetailNativeNoClashApi": MessageLookupByLibrary.simpleMessage(
      "La configuración nativa no declara clash_api (experimental.clash_api), por lo que Vessel no puede tomar el control de su panel",
    ),
    "singBoxDetailNoUsableOutbound": MessageLookupByLibrary.simpleMessage(
      "No hay ninguna salida utilizable por sing-box; la configuración solo tiene salidas direct/block",
    ),
    "singBoxDetailNoUsableOutboundSummary":
        MessageLookupByLibrary.simpleMessage("No hay salida utilizable"),
    "singBoxDetailPanelUnresponsive": MessageLookupByLibrary.simpleMessage(
      "sing-box se inició, pero su API de panel no responde",
    ),
    "singBoxDetailStartAlreadyRunning": MessageLookupByLibrary.simpleMessage(
      "sing-box ya está en ejecución.",
    ),
    "singBoxDetailStartChannelTimeout": m83,
    "singBoxDetailStartExitedEarly": m84,
    "singBoxDetailStartSlow": m85,
    "singBoxDetailSwitchPortNotReleased": m86,
    "singBoxDownload": MessageLookupByLibrary.simpleMessage(
      "Descargar sing-box",
    ),
    "singBoxDownloadChecksumMismatch": MessageLookupByLibrary.simpleMessage(
      "El archivo de sing-box descargado no superó la suma de comprobación y se eliminó. Inténtalo de nuevo.",
    ),
    "singBoxDownloadFailedAllRoutes": m87,
    "singBoxDownloadFailedGeneric": MessageLookupByLibrary.simpleMessage(
      "No se pudo descargar sing-box. Comprueba la red e inténtalo de nuevo.",
    ),
    "singBoxDownloadFailedHttp": m88,
    "singBoxDownloadHint": MessageLookupByLibrary.simpleMessage(
      "sing-box no viene incluido. Descargue la compilación oficial fijada (unos 33 MB) en la carpeta de datos de la aplicación; se conserva tras las actualizaciones. También puede colocar sing-box.exe manualmente, consulte tools/singbox/README.md.",
    ),
    "singBoxDownloadNoBinaryInArchive": MessageLookupByLibrary.simpleMessage(
      "El archivo de sing-box descargado no contiene ningún sing-box.exe utilizable. Vuelve a descargar. Si sigue fallando, coloca sing-box.exe manualmente como indican las notas de descarga.",
    ),
    "singBoxDownloadRetry": MessageLookupByLibrary.simpleMessage(
      "Reintentar la descarga",
    ),
    "singBoxDownloadRouteAppProxy": MessageLookupByLibrary.simpleMessage(
      "Proxy del núcleo",
    ),
    "singBoxDownloadRouteDirect": MessageLookupByLibrary.simpleMessage(
      "Directo",
    ),
    "singBoxDownloadRouteSystemProxy": MessageLookupByLibrary.simpleMessage(
      "Proxy del sistema",
    ),
    "singBoxDownloadTimeout": MessageLookupByLibrary.simpleMessage(
      "La descarga de sing-box agotó el tiempo. Comprueba la red e inténtalo de nuevo.",
    ),
    "singBoxDownloadUnsupportedArch": m89,
    "singBoxDownloading": m90,
    "singBoxDropGroupTypes": m91,
    "singBoxDropGroupsDead": m92,
    "singBoxDropNodesUnusable": m93,
    "singBoxDropOthers": m94,
    "singBoxDropProtocols": m95,
    "singBoxDropRejectMembers": m96,
    "singBoxDropRules": m97,
    "singBoxManagedBinary": m98,
    "singBoxMsgUnknown": m99,
    "singBoxNativeInvalidJson": MessageLookupByLibrary.simpleMessage(
      "La configuración no es un JSON válido y no puede usarse como configuración nativa de sing-box. Corrige la configuración y vuelve a importarla, o cambia al núcleo mihomo.",
    ),
    "singBoxNativeMissingOutbounds": MessageLookupByLibrary.simpleMessage(
      "La configuración no tiene outbounds y no puede usarse como configuración nativa de sing-box. Añade outbounds y vuelve a importar, o cambia al núcleo mihomo.",
    ),
    "singBoxNativeTopNotObject": MessageLookupByLibrary.simpleMessage(
      "El nivel superior de la configuración no es un objeto JSON y no puede usarse como configuración nativa de sing-box. Haz que el nivel superior sea un objeto JSON y vuelve a importar, o cambia al núcleo mihomo.",
    ),
    "singBoxPanelUnavailable": MessageLookupByLibrary.simpleMessage(
      "Panel no disponible en sing-box",
    ),
    "singBoxPortBusyLeftover": m100,
    "singBoxPortBusyNamedProgram": m101,
    "singBoxPortBusyOwnMihomo": m102,
    "singBoxPortBusyUnknown": m103,
    "singBoxPortBusyUnknownProgram": m104,
    "singBoxStatusCrashNextStep": MessageLookupByLibrary.simpleMessage(
      "Vuelve a conectarte. Si se repite, revisa los registros o cambia al núcleo mihomo.",
    ),
    "singBoxStatusCrashNoLog": MessageLookupByLibrary.simpleMessage(
      "sin salida de registro",
    ),
    "singBoxStatusCrashed": m105,
    "singBoxStatusRunningNativeProxy": m106,
    "singBoxStatusRunningNativeTun": m107,
    "singBoxStatusRunningRenderedProxy": m108,
    "singBoxStatusRunningRenderedTun": m109,
    "singBoxStatusRunningSystemProxy": m110,
    "singBoxStatusRunningTun": MessageLookupByLibrary.simpleMessage(
      "sing-box está en ejecución (Android TUN)",
    ),
    "singBoxStatusUntranslatedSuffix": m111,
    "singBoxStopUnconfirmed": MessageLookupByLibrary.simpleMessage(
      "sing-box no confirmó la detención y sigue en ejecución. Vuelve a tocar desconectar para reintentarlo.",
    ),
    "singleAdd": MessageLookupByLibrary.simpleMessage("Añadir uno"),
    "singleImport": MessageLookupByLibrary.simpleMessage("Importar uno"),
    "singleValueTip": m112,
    "skipCertVerify": MessageLookupByLibrary.simpleMessage(
      "Omitir verificación de certificado",
    ),
    "skipDomain": MessageLookupByLibrary.simpleMessage("Omitir dominios"),
    "skipDstAddress": MessageLookupByLibrary.simpleMessage(
      "Omitir direcciones de destino",
    ),
    "skipSrcAddress": MessageLookupByLibrary.simpleMessage(
      "Omitir direcciones de origen",
    ),
    "sliders": MessageLookupByLibrary.simpleMessage("Reguladores"),
    "sniffer": MessageLookupByLibrary.simpleMessage("Sniffer"),
    "sort": MessageLookupByLibrary.simpleMessage("Ordenar"),
    "source": MessageLookupByLibrary.simpleMessage("Origen"),
    "specialProxy": MessageLookupByLibrary.simpleMessage("Proxy especial"),
    "specialRules": MessageLookupByLibrary.simpleMessage("Reglas especiales"),
    "speedStatistics": MessageLookupByLibrary.simpleMessage(
      "Estadísticas de velocidad",
    ),
    "speedTest": MessageLookupByLibrary.simpleMessage("Prueba de velocidad"),
    "speedTestReading": m113,
    "speedTestTrafficNotice": MessageLookupByLibrary.simpleMessage(
      "Una prueba de velocidad descarga entre 20 y 100 MB a través de este nodo. En una red móvil, ten en cuenta tu plan de datos.",
    ),
    "speedTestUnavailableUnderSingBox": MessageLookupByLibrary.simpleMessage(
      "La prueba de velocidad no está disponible con el núcleo sing-box",
    ),
    "speedTestUnmeasurable": MessageLookupByLibrary.simpleMessage("No medible"),
    "speedTesting": MessageLookupByLibrary.simpleMessage("Probando…"),
    "splitStrategy": MessageLookupByLibrary.simpleMessage(
      "Estrategia de división",
    ),
    "splitStrategyNotEmpty": MessageLookupByLibrary.simpleMessage(
      "La estrategia de división no puede estar vacía",
    ),
    "ssidsEmpty": MessageLookupByLibrary.simpleMessage("No hay SSID"),
    "stackMode": MessageLookupByLibrary.simpleMessage("Modo de pila"),
    "stackTrace": MessageLookupByLibrary.simpleMessage("Seguimiento de pila"),
    "standard": MessageLookupByLibrary.simpleMessage("Estándar"),
    "start": MessageLookupByLibrary.simpleMessage("Iniciar"),
    "startVpn": MessageLookupByLibrary.simpleMessage("Iniciando VPN…"),
    "startupAndBackground": MessageLookupByLibrary.simpleMessage(
      "Inicio y segundo plano",
    ),
    "status": MessageLookupByLibrary.simpleMessage("Estado"),
    "statusDesc": MessageLookupByLibrary.simpleMessage(
      "Con DNS desactivado, se usa el DNS del sistema.",
    ),
    "stop": MessageLookupByLibrary.simpleMessage("Detener"),
    "stopVpn": MessageLookupByLibrary.simpleMessage("Deteniendo VPN…"),
    "strategy": MessageLookupByLibrary.simpleMessage("Estrategia"),
    "strictRoute": MessageLookupByLibrary.simpleMessage("Ruta estricta"),
    "strictRouteDesc": MessageLookupByLibrary.simpleMessage(
      "La ruta estricta evita que el tráfico, como el DNS, eluda TUN y, con IPv6 desactivado, bloquea las conexiones IPv6 de este dispositivo.",
    ),
    "style": MessageLookupByLibrary.simpleMessage("Estilo"),
    "submit": MessageLookupByLibrary.simpleMessage("Enviar"),
    "subscriptionInfo": MessageLookupByLibrary.simpleMessage(
      "Información de la suscripción",
    ),
    "subscriptions": MessageLookupByLibrary.simpleMessage("Suscripciones"),
    "sudoPasswordTitle": MessageLookupByLibrary.simpleMessage(
      "Introduce tu contraseña para sudo",
    ),
    "suspended": MessageLookupByLibrary.simpleMessage("Suspendido…"),
    "sync": MessageLookupByLibrary.simpleMessage("Sincronizar"),
    "system": MessageLookupByLibrary.simpleMessage("Sistema"),
    "systemApp": MessageLookupByLibrary.simpleMessage("Apps del sistema"),
    "systemProxy": MessageLookupByLibrary.simpleMessage("Proxy del sistema"),
    "tapToAuthorize": MessageLookupByLibrary.simpleMessage(
      "Toca para autorizar",
    ),
    "target": MessageLookupByLibrary.simpleMessage("Destino"),
    "tcpConcurrent": MessageLookupByLibrary.simpleMessage("TCP concurrente"),
    "testUrl": MessageLookupByLibrary.simpleMessage("URL de prueba"),
    "testUrlApplyNote": MessageLookupByLibrary.simpleMessage(
      "Un cambio aquí llega al núcleo la próxima vez que se aplique la configuración o se inicie la aplicación.",
    ),
    "textScale": MessageLookupByLibrary.simpleMessage("Escala del texto"),
    "textScalePreview": MessageLookupByLibrary.simpleMessage(
      "Así se verá el texto en la app",
    ),
    "theme": MessageLookupByLibrary.simpleMessage("Tema"),
    "themeMode": MessageLookupByLibrary.simpleMessage("Modo del tema"),
    "tight": MessageLookupByLibrary.simpleMessage("Ajustado"),
    "time": MessageLookupByLibrary.simpleMessage("Hora"),
    "timeout": MessageLookupByLibrary.simpleMessage("Tiempo agotado"),
    "tip": MessageLookupByLibrary.simpleMessage("Consejo"),
    "toggle": MessageLookupByLibrary.simpleMessage("Alternar"),
    "tolerance": MessageLookupByLibrary.simpleMessage("Tolerancia"),
    "tools": MessageLookupByLibrary.simpleMessage("Herramientas"),
    "torch": MessageLookupByLibrary.simpleMessage("Linterna"),
    "total": MessageLookupByLibrary.simpleMessage("Total"),
    "totalTraffic": MessageLookupByLibrary.simpleMessage("Tráfico total"),
    "traffic": MessageLookupByLibrary.simpleMessage("Tráfico"),
    "trafficUsage": MessageLookupByLibrary.simpleMessage("Uso de tráfico"),
    "transport": MessageLookupByLibrary.simpleMessage("Transporte"),
    "tun": MessageLookupByLibrary.simpleMessage("TUN"),
    "tunAuthorizationFailed": MessageLookupByLibrary.simpleMessage(
      "No se pudo autorizar TUN, por lo que se desactivó. Vuelve a abrir la aplicación como administrador y activa TUN de nuevo.",
    ),
    "tunDesc": MessageLookupByLibrary.simpleMessage(
      "TUN solo funciona en modo administrador.",
    ),
    "tunOverrideDesc": MessageLookupByLibrary.simpleMessage(
      "Las entradas añadidas aquí sustituyen los ajustes de TUN de todos los perfiles; lo que no añadas conserva el ajuste del propio perfil. Las entradas que añade un perfil personalizado tienen prioridad.",
    ),
    "turnOff": MessageLookupByLibrary.simpleMessage("Desactivar"),
    "turnOn": MessageLookupByLibrary.simpleMessage("Activar"),
    "udpRelayMode": MessageLookupByLibrary.simpleMessage(
      "Modo de retransmisión UDP",
    ),
    "udpTimeout": MessageLookupByLibrary.simpleMessage("Tiempo de espera UDP"),
    "udpTimeoutDesc": MessageLookupByLibrary.simpleMessage(
      "El tiempo de espera UDP se indica en segundos y solo funciona con las pilas gvisor, system y mixed.",
    ),
    "unavailableUnderSingBox": MessageLookupByLibrary.simpleMessage(
      "No disponible en sing-box",
    ),
    "undo": MessageLookupByLibrary.simpleMessage("Deshacer"),
    "unifiedDelay": MessageLookupByLibrary.simpleMessage("Latencia unificada"),
    "universalImportAndroidNote": MessageLookupByLibrary.simpleMessage(
      "En Android, el tiempo de ejecución VPN de sing-box toma el control.",
    ),
    "universalImportConfirm": MessageLookupByLibrary.simpleMessage(
      "Confirmar importación",
    ),
    "universalImportConfirmHint": MessageLookupByLibrary.simpleMessage(
      "Tras un análisis correcto, confirma aquí la importación.",
    ),
    "universalImportDefaultLabel": MessageLookupByLibrary.simpleMessage(
      "Importación de Vessel",
    ),
    "universalImportDetected": m114,
    "universalImportDownloadFailed": m115,
    "universalImportDownloadParse": MessageLookupByLibrary.simpleMessage(
      "Descargar y analizar",
    ),
    "universalImportExportCancelled": MessageLookupByLibrary.simpleMessage(
      "Exportación cancelada.",
    ),
    "universalImportExportFailed": m116,
    "universalImportExportSaved": m117,
    "universalImportExportSingBox": MessageLookupByLibrary.simpleMessage(
      "Exportar configuración de sing-box",
    ),
    "universalImportFailed": m118,
    "universalImportFileReadFailed": m119,
    "universalImportFromFile": MessageLookupByLibrary.simpleMessage(
      "Importar desde archivo",
    ),
    "universalImportFromFileDesc": MessageLookupByLibrary.simpleMessage(
      "YAML de Clash / JSON de sing-box / texto de enlace",
    ),
    "universalImportFromPaste": MessageLookupByLibrary.simpleMessage(
      "Analizar texto pegado",
    ),
    "universalImportFromPasteDesc": MessageLookupByLibrary.simpleMessage(
      "Pega el contenido y toca «Analizar texto»",
    ),
    "universalImportFromUrl": MessageLookupByLibrary.simpleMessage(
      "Importar desde URL de suscripción",
    ),
    "universalImportFromUrlDesc": MessageLookupByLibrary.simpleMessage(
      "Compatible con Clash / sing-box / enlaces compartidos",
    ),
    "universalImportListSeparator": MessageLookupByLibrary.simpleMessage(", "),
    "universalImportNameLabel": MessageLookupByLibrary.simpleMessage(
      "Nombre del perfil",
    ),
    "universalImportNativeNote": MessageLookupByLibrary.simpleMessage(
      "; las configuraciones nativas se guardan tal cual, sin conversión, y las plantillas de enrutamiento no se aplican",
    ),
    "universalImportNoNodes": MessageLookupByLibrary.simpleMessage(
      "No se pudo analizar ningún nodo. Revisa el formato del contenido.",
    ),
    "universalImportNoNodesToImport": MessageLookupByLibrary.simpleMessage(
      "No hay nodos para importar.",
    ),
    "universalImportParseFailed": m120,
    "universalImportParseText": MessageLookupByLibrary.simpleMessage(
      "Analizar texto",
    ),
    "universalImportPasteHint": MessageLookupByLibrary.simpleMessage(
      "Pega el texto de configuración…",
    ),
    "universalImportPickFile": MessageLookupByLibrary.simpleMessage(
      "Elegir archivo",
    ),
    "universalImportPreviewTitle": MessageLookupByLibrary.simpleMessage(
      "Resultado del análisis",
    ),
    "universalImportSkippedSuffix": m121,
    "universalImportSubtitle": MessageLookupByLibrary.simpleMessage(
      "Clash / sing-box / enlaces compartidos / suscripciones, en una sola importación",
    ),
    "universalImportTemplateLabel": MessageLookupByLibrary.simpleMessage(
      "Plantilla de enrutamiento",
    ),
    "universalImportTitle": MessageLookupByLibrary.simpleMessage(
      "Importación universal",
    ),
    "universalImportUnsupportedSuffix": m122,
    "universalImportUntranslatedSuffix": m123,
    "universalImportUrlEmpty": MessageLookupByLibrary.simpleMessage(
      "Primero introduce una URL de suscripción.",
    ),
    "unknown": MessageLookupByLibrary.simpleMessage("Desconocido"),
    "unknownNetworkError": MessageLookupByLibrary.simpleMessage(
      "Error de red desconocido. Comprueba la conexión de red y vuelve a intentarlo. Si sigue fallando, revisa los registros.",
    ),
    "unmaximize": MessageLookupByLibrary.simpleMessage("Restaurar tamaño"),
    "unnamed": MessageLookupByLibrary.simpleMessage("Sin nombre"),
    "unpinWindow": MessageLookupByLibrary.simpleMessage("Desfijar ventana"),
    "update": MessageLookupByLibrary.simpleMessage("Actualizar"),
    "upload": MessageLookupByLibrary.simpleMessage("Subida"),
    "url": MessageLookupByLibrary.simpleMessage("URL"),
    "urlTip": m124,
    "useHosts": MessageLookupByLibrary.simpleMessage("Usar hosts"),
    "useSystemHosts": MessageLookupByLibrary.simpleMessage(
      "Usar hosts del sistema",
    ),
    "usedTraffic": MessageLookupByLibrary.simpleMessage("Tráfico usado"),
    "username": MessageLookupByLibrary.simpleMessage("Usuario"),
    "value": MessageLookupByLibrary.simpleMessage("Valor"),
    "view": MessageLookupByLibrary.simpleMessage("Ver"),
    "vpnConfigChangeDetected": MessageLookupByLibrary.simpleMessage(
      "Se detectó un cambio en la configuración relacionada con la VPN",
    ),
    "vpnEnableDesc": MessageLookupByLibrary.simpleMessage(
      "La VPN enruta automáticamente todo el tráfico del sistema a través de VpnService.",
    ),
    "vpnIpv6": MessageLookupByLibrary.simpleMessage("VPN IPv6"),
    "whitelistMode": MessageLookupByLibrary.simpleMessage("Modo lista blanca"),
    "writeToSystem": MessageLookupByLibrary.simpleMessage(
      "Escribir en el sistema",
    ),
    "yearsAgo": m125,
    "yearsAgoShort": m126,
    "zhCN": MessageLookupByLibrary.simpleMessage("Chino simplificado"),
  };
}
