// DO NOT EDIT. This is code generated via package:intl/generate_localized.dart
// This is a library that provides messages for a fr locale. All the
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
  String get localeName => 'fr';

  static String m0(count, skipped) =>
      "${count} à ajouter, ${skipped} ignorés car déjà présents";

  static String m1(path) => "Binaire : ${path}";

  static String m2(detail) => "Impossible d’effacer les données : ${detail}";

  static String m3(code) =>
      "Windows a refusé d’exécuter VesselCore.exe (erreur ${code}). Une stratégie de contrôle des applications, telle que Smart App Control ou AppLocker, bloque les programmes non signés ; autorisez Vessel dans cette stratégie ou désactivez-la, puis réessayez.";

  static String m4(core) => "${core} à l’arrêt";

  static String m5(restored) =>
      "Le profil n\'a pas pu être appliqué ; ${restored} fonctionne de nouveau. Réessayez dans un instant.";

  static String m6(detail) => "Message d\'origine : ${detail}";

  static String m7(core) =>
      "Le profil actuel ne peut pas être converti pour ${core} ; le changement a donc été annulé. Ajustez le profil, puis réessayez.";

  static String m8(core) =>
      "Échec du démarrage de ${core}. Consultez les journaux, puis réessayez.";

  static String m9(core, restored) =>
      "Échec du démarrage de ${core} ; ${restored} fonctionne de nouveau. Réessayez dans un instant.";

  static String m10(core) => "Démarrage de ${core}…";

  static String m11(name) =>
      "L’app n’a pas réussi à finir de démarrer deux fois de suite. Pour sortir de cette boucle, le profil ${name} a été désélectionné et la configuration automatique a été ignorée. Vous pouvez le sélectionner de nouveau à tout moment.";

  static String m12(url) => "Créer un profil à partir de ${url} ?";

  static String m13(message) =>
      "Le cœur ne peut pas analyser ce proxy : ${message}";

  static String m14(proxy, target) =>
      "${proxy} se connecte via ${target}, qui renvoie à ${proxy} ; la connexion boucle";

  static String m15(name) =>
      "Le nom ${name} est déjà utilisé par un autre proxy ou groupe de proxys";

  static String m16(path) =>
      "Les groupes de proxys se référencent mutuellement en boucle : ${path}";

  static String m17(name) =>
      "Le repli si vide doit être un proxy, mais ${name} n’existe pas ou est un groupe de proxys";

  static String m18(name, message) =>
      "${name} n’est pas une regex valide : ${message}";

  static String m19(name) => "Le proxy de connexion ${name} n’existe pas";

  static String m20(names) =>
      "Ces fournisseurs de proxys n’existent pas : ${names}";

  static String m21(names) =>
      "Ces proxys ou stratégies n’existent pas : ${names}";

  static String m22(name) =>
      "${name} est un nom de stratégie intégré et ne peut pas être utilisé ici";

  static String m23(count) =>
      "${Intl.plural(count, one: 'il y a 1 jour', other: 'il y a ${count} jours')}";

  static String m24(count) =>
      "${Intl.plural(count, other: 'il y a ${count} j')}";

  static String m25(count) => " · ${count} échecs";

  static String m26(count) => "${count} derniers";

  static String m27(label) =>
      "Voulez-vous vraiment supprimer les éléments sélectionnés (${label}) ?";

  static String m28(count) => "Supprimer ${count} SSID exclus ?";

  static String m29(label) =>
      "Voulez-vous vraiment supprimer cet élément (${label}) ?";

  static String m30(label) => "Détails de ${label}";

  static String m31(name) =>
      "La connexion via ${name} renvoie au proxy qui l’utilise ; la connexion a donc été arrêtée";

  static String m32(base, route) => "${base} (via ${route})";

  static String m33(label) => "${label} ne peut pas être vide";

  static String m34(label) =>
      "${label} existe déjà. Utilisez un autre nom, ou supprimez d’abord l’élément existant, puis réessayez.";

  static String m35(count) => "${count} éléments en échec";

  static String m36(label, message) => "${label} : ${message}";

  static String m37(name) => "${name} est déjà à jour";

  static String m38(name) => "${name} mis à jour";

  static String m39(count) =>
      "${Intl.plural(count, one: 'il y a 1 heure', other: 'il y a ${count} heures')}";

  static String m40(count) =>
      "${Intl.plural(count, other: 'il y a ${count} h')}";

  static String m41(target) => "${target} n’est pas une stratégie valide";

  static String m42(ruleSet) => "${ruleSet} n’est pas un jeu de règles valide";

  static String m43(subRule) => "${subRule} n’est pas un SUB_RULE valide";

  static String m44(count) =>
      "${Intl.plural(count, one: '1 élément', other: '${count} éléments')}";

  static String m45(line, message) => "Ligne ${line} : ${message}";

  static String m46(appName) =>
      "1. Ouvrez Réglages système > Confidentialité et sécurité\n2. Choisissez Service de localisation\n3. Trouvez ${appName} dans la liste et cochez-le\n\nUne fois terminé, revenez dans l’app pour continuer. Merci de votre coopération.";

  static String m47(count) =>
      "Capture activée par défaut. Les ${count} dernières entrées sont conservées en mémoire et effacées au redémarrage de l\'app. Les identifiants sont masqués dans la liste et les exports.";

  static String m48(label, max) =>
      "${label} ne doit pas dépasser ${max} caractères";

  static String m49(count) =>
      "${Intl.plural(count, one: 'il y a 1 minute', other: 'il y a ${count} minutes')}";

  static String m50(count) =>
      "${Intl.plural(count, other: 'il y a ${count} min')}";

  static String m51(count) =>
      "${Intl.plural(count, one: 'il y a 1 mois', other: 'il y a ${count} mois')}";

  static String m52(count) =>
      "${Intl.plural(count, other: 'il y a ${count} m')}";

  static String m53(code) =>
      "Le serveur a refusé l’accès (HTTP ${code}). Le lien a peut-être expiré, ou les identifiants sont incorrects";

  static String m54(code) =>
      "Le serveur a rejeté la requête (HTTP ${code}). Vérifiez que le lien et les identifiants sont corrects, puis réessayez.";

  static String m55(code) =>
      "Rien n’a été trouvé à cette adresse (HTTP ${code}). Vérifiez que l’URL est correcte";

  static String m56(detail) => "Échec de la requête réseau : ${detail}";

  static String m57(code) =>
      "Le serveur a rencontré un problème (HTTP ${code}). Réessayez plus tard";

  static String m58(label) => "Aucun élément (${label}) pour le moment";

  static String m59(label, min, max) =>
      "${label} doit être compris entre ${min} et ${max}";

  static String m60(label) => "${label} doit être un nombre";

  static String m61(label) => "« ${label} » supprimé";

  static String m62(label, nodes, rules) =>
      "« ${label} » importé : ${nodes} nœud(s), ${rules} règle(s).";

  static String m63(label) =>
      "« ${label} » importé (nombre de nœuds et de règles inconnu).";

  static String m64(count) => "${count} profil(s) importé(s).";

  static String m65(name, count) => "${name} et autres (${count} proxys)";

  static String m66(count) => "${count} fichiers de cache élagués.";

  static String m67(count) =>
      "${count} profils personnalisés ont été convertis en profils ordinaires (leurs effets sont intégrés au fichier de profil)";

  static String m68(path) =>
      "L\'instantané d\'avant restauration a été enregistré dans ${path}.";

  static String m69(names) =>
      "Conversion impossible : ${names}. Ils ont été conservés tels quels et non appliqués.";

  static String m70(appName) => "${appName} (mode sans échec)";

  static String m71(count) =>
      "${Intl.plural(count, one: '1 seconde', other: '${count} secondes')}";

  static String m72(link) => "Aucun proxy n’a pu être lu dans ${link}";

  static String m73(member) =>
      "Le membre ${member} est indisponible sous sing-box et a été retiré. Pour que cela prenne effet, passez au cœur mihomo.";

  static String m74(type) =>
      "Le type de groupe ${type} n\'est pas repris ; seuls select et url-test le sont. Changez le type de groupe en select ou url-test et réimportez, ou passez au cœur mihomo.";

  static String m75(type) =>
      "Le protocole ${type} n\'est pas pris en charge par sing-box. Pour que cela prenne effet, passez au cœur mihomo.";

  static String m76(count) =>
      "${count} règles d\'abonnement n\'ont pas été reprises ; le modèle intégré s\'applique. Pour appliquer les règles d’abonnement, passez au cœur mihomo ou ajustez le modèle de routage.";

  static String m77(type) => "组类型 ${type} 未承接（契约只保留 select / url-test）";

  static String m78(member) => "成员 ${member} 在 sing-box 下不可用，已剪除";

  static String m79(type) => "协议 ${type} 不在 sing-box 渲染契约内";

  static String m80(count) => "共 ${count} 条订阅规则未移植，由内置模板替代";

  static String m81(count) => "${count} dégradations sing-box";

  static String m82(count) =>
      "${count} éléments de ce profil sont dégradés sous sing-box ; la liste les nomme chacun.";

  static String m83(seconds) =>
      "Le processus sing-box fonctionne toujours, mais son canal de panneau n’a pas répondu en ${seconds} secondes ; ce démarrage a donc été arrêté. Veuillez réessayer ; si cela se répète, vérifiez les journaux ou passez au cœur mihomo.";

  static String m84(code) =>
      "sing-box s’est arrêté peu après son démarrage (code de sortie ${code}).";

  static String m85(seconds) =>
      "sing-box démarre lentement et n’est toujours pas prêt après ${seconds} secondes. Veuillez patienter encore un peu ; s’il reste sans réponse, vérifiez les journaux.";

  static String m86(port) =>
      "Le cœur précédent n’a pas libéré le port ${port} ; le basculement a été abandonné.";

  static String m87(routes) =>
      "Échec du téléchargement de sing-box : ${routes} ont été essayés tour à tour, sans succès. Vérifiez le réseau puis réessayez.";

  static String m88(statusCode) =>
      "Échec du téléchargement de sing-box : le serveur a renvoyé ${statusCode}. Réessayez plus tard. Si l’échec persiste, vérifiez le réseau et téléchargez à nouveau.";

  static String m89(arch) =>
      "Architecture Windows non prise en charge : ${arch}. Utilisez une version adaptée à cette machine, ou continuez avec le cœur mihomo.";

  static String m90(percent) => "Téléchargement de sing-box… ${percent} %";

  static String m91(count) => "Types de groupe non pris en charge ×${count}";

  static String m92(count) => "Groupes sans membre utilisable ×${count}";

  static String m93(count) => "Nœuds inutilisables ×${count}";

  static String m94(count) => "Autres éléments non traduits ×${count}";

  static String m95(entries) =>
      "Protocoles de nœud non pris en charge par sing-box : ${entries}";

  static String m96(count) => "Membres REJECT ignorés ×${count}";

  static String m97(count) => "Règles non traduites ×${count}";

  static String m98(version, path) =>
      "Binaire géré par l’application (version ${version}) : ${path}";

  static String m99(code) => "Message sing-box inconnu (${code})";

  static String m100(port, pid) =>
      "Le port ${port} est toujours occupé par un sing-box resté de l’exécution précédente (PID ${pid}) ; sing-box n’a pas été démarré";

  static String m101(port, name, pid) =>
      "Le port ${port} est toujours occupé par ${name} (PID ${pid}) ; sing-box n’a pas été démarré";

  static String m102(port, pid) =>
      "Le port ${port} est toujours occupé par le processus du cœur mihomo de cette application (PID ${pid}) ; sing-box n’a pas été démarré";

  static String m103(port) =>
      "Le port ${port} est toujours occupé par un autre programme (propriétaire indéterminé) ; sing-box n’a pas été démarré";

  static String m104(port, pid) =>
      "Le port ${port} est toujours occupé par un programme inconnu (PID ${pid}) ; sing-box n’a pas été démarré";

  static String m105(code) =>
      "sing-box s’est arrêté de façon inattendue (code de sortie ${code})";

  static String m106(port) =>
      "sing-box est en cours d’exécution, proxy système 127.0.0.1:${port} (configuration native transmise telle quelle)";

  static String m107(port) =>
      "sing-box est en cours d’exécution (Android TUN, configuration native transmise telle quelle, panneau 127.0.0.1:${port})";

  static String m108(port) =>
      "sing-box est en cours d’exécution, proxy système 127.0.0.1:${port}";

  static String m109(port) =>
      "sing-box est en cours d’exécution (Android TUN, panneau 127.0.0.1:${port})";

  static String m110(port) =>
      "sing-box est en cours d’exécution, proxy système 127.0.0.1:${port}";

  static String m111(count) =>
      " (${count} règles ou nœuds n’ont pas été traduits ; voir les notes d’exportation)";

  static String m112(label) => "${label} doit être un seul élément";

  static String m113(mbps) => "↓ ${mbps} Mbps · connexion unique";

  static String m114(format, count) => "Détecté : ${format}, ${count} nœud(s)";

  static String m115(error) =>
      "Échec du téléchargement de l\'abonnement : ${error}. Vérifiez le lien et le réseau, puis réessayez.";

  static String m116(error) =>
      "Échec de l\'export : ${error}. Assurez-vous que la destination est inscriptible, puis réessayez.";

  static String m117(uri) => "Configuration sing-box enregistrée dans ${uri}";

  static String m118(error) =>
      "Échec de l\'import : ${error}. Vérifiez la configuration et réessayez. Si l’échec persiste, consultez les journaux.";

  static String m119(error) =>
      "Impossible de lire le fichier : ${error}. Assurez-vous que le fichier n’a pas été déplacé ni verrouillé, puis choisissez-le à nouveau.";

  static String m120(error) =>
      "Analyse impossible : ${error}. Vérifiez que le contenu est complet et au bon format, puis réessayez.";

  static String m121(items) => ", ignorés : ${items}";

  static String m122(items) => ", non pris en charge : ${items}";

  static String m123(items) => ", non traduits : ${items}";

  static String m124(label) => "${label} doit être une URL";

  static String m125(count) =>
      "${Intl.plural(count, one: 'il y a 1 an', other: 'il y a ${count} ans')}";

  static String m126(count) =>
      "${Intl.plural(count, other: 'il y a ${count} a')}";

  final messages = _notInlinedMessages(_notInlinedMessages);
  static Map<String, Function> _notInlinedMessages(_) => <String, Function>{
    "about": MessageLookupByLibrary.simpleMessage("À propos"),
    "accessControl": MessageLookupByLibrary.simpleMessage("Contrôle d’accès"),
    "accessControlAllowDesc": MessageLookupByLibrary.simpleMessage(
      "Seules les apps sélectionnées passent par le VPN",
    ),
    "accessControlDisabledDesc": MessageLookupByLibrary.simpleMessage(
      "Le contrôle d’accès des apps est désactivé",
    ),
    "accessControlNotAllowDesc": MessageLookupByLibrary.simpleMessage(
      "Les apps sélectionnées sont exclues du VPN",
    ),
    "accessControlSettings": MessageLookupByLibrary.simpleMessage(
      "Réglages du contrôle d’accès",
    ),
    "accessListOnlyNote": MessageLookupByLibrary.simpleMessage(
      "Affecte uniquement la liste des applications de cette page.",
    ),
    "account": MessageLookupByLibrary.simpleMessage("Compte"),
    "action": MessageLookupByLibrary.simpleMessage("Action"),
    "actionDelayTest": MessageLookupByLibrary.simpleMessage(
      "Tester tous les délais",
    ),
    "actionDelayTesting": MessageLookupByLibrary.simpleMessage(
      "Test des délais…",
    ),
    "actionDirectMode": MessageLookupByLibrary.simpleMessage("Mode direct"),
    "actionGlobalMode": MessageLookupByLibrary.simpleMessage("Mode global"),
    "actionMode": MessageLookupByLibrary.simpleMessage("Changer de mode"),
    "actionProxy": MessageLookupByLibrary.simpleMessage("Proxy système"),
    "actionRuleMode": MessageLookupByLibrary.simpleMessage("Mode règles"),
    "actionStart": MessageLookupByLibrary.simpleMessage("Démarrer/Arrêter"),
    "actionTun": MessageLookupByLibrary.simpleMessage("TUN"),
    "actionUpdateProfiles": MessageLookupByLibrary.simpleMessage(
      "Mettre à jour les profils",
    ),
    "actionView": MessageLookupByLibrary.simpleMessage("Afficher/Masquer"),
    "add": MessageLookupByLibrary.simpleMessage("Ajouter"),
    "addOverrideEntry": MessageLookupByLibrary.simpleMessage(
      "Ajouter une entrée de remplacement",
    ),
    "addProfile": MessageLookupByLibrary.simpleMessage("Ajouter un profil"),
    "addRule": MessageLookupByLibrary.simpleMessage("Ajouter une règle"),
    "addSsid": MessageLookupByLibrary.simpleMessage("Ajouter un SSID"),
    "additionalParameters": MessageLookupByLibrary.simpleMessage(
      "Paramètres supplémentaires",
    ),
    "additionalPrefix": MessageLookupByLibrary.simpleMessage("Préfixe du nom"),
    "additionalSuffix": MessageLookupByLibrary.simpleMessage("Suffixe du nom"),
    "address": MessageLookupByLibrary.simpleMessage("Adresse"),
    "advanced": MessageLookupByLibrary.simpleMessage("Avancé"),
    "ageEncryptedProfile": MessageLookupByLibrary.simpleMessage(
      "Profil chiffré",
    ),
    "ageSecretKey": MessageLookupByLibrary.simpleMessage("Clé secrète age"),
    "ageSecretKeyRequiredTip": MessageLookupByLibrary.simpleMessage(
      "Ce profil est chiffré avec age et nécessite une clé secrète age pour être déchiffré",
    ),
    "agree": MessageLookupByLibrary.simpleMessage("Accepter"),
    "allowBypass": MessageLookupByLibrary.simpleMessage(
      "Autoriser les apps à contourner le VPN",
    ),
    "allowLan": MessageLookupByLibrary.simpleMessage("Autoriser le LAN"),
    "allowedIps": MessageLookupByLibrary.simpleMessage("IP autorisées"),
    "androidSingBoxRuntimeStatus": MessageLookupByLibrary.simpleMessage(
      "Runtime VPN sing-box Android",
    ),
    "answers": MessageLookupByLibrary.simpleMessage("Réponses"),
    "app": MessageLookupByLibrary.simpleMessage("App"),
    "appAccessControl": MessageLookupByLibrary.simpleMessage(
      "Contrôle d’accès des apps",
    ),
    "appendSystemDns": MessageLookupByLibrary.simpleMessage(
      "Ajouter le DNS du système",
    ),
    "authorize": MessageLookupByLibrary.simpleMessage("Autoriser"),
    "authorized": MessageLookupByLibrary.simpleMessage("Autorisé"),
    "auto": MessageLookupByLibrary.simpleMessage("Auto"),
    "autoCheckUpdate": MessageLookupByLibrary.simpleMessage(
      "Rechercher les mises à jour automatiquement",
    ),
    "autoCloseConnections": MessageLookupByLibrary.simpleMessage(
      "Fermer les connexions automatiquement",
    ),
    "autoCloseConnectionsDesc": MessageLookupByLibrary.simpleMessage(
      "La fermeture automatique coupe les connexions ouvertes lorsque vous changez de proxy.",
    ),
    "autoLaunch": MessageLookupByLibrary.simpleMessage("Lancement automatique"),
    "autoRun": MessageLookupByLibrary.simpleMessage("Démarrage automatique"),
    "autoRunDesc": MessageLookupByLibrary.simpleMessage(
      "Le démarrage automatique active le proxy à l’ouverture de l’app.",
    ),
    "autoUpdate": MessageLookupByLibrary.simpleMessage(
      "Mise à jour automatique",
    ),
    "autoUpdateInterval": MessageLookupByLibrary.simpleMessage(
      "Intervalle de mise à jour automatique",
    ),
    "back": MessageLookupByLibrary.simpleMessage("Retour"),
    "backup": MessageLookupByLibrary.simpleMessage("Sauvegarde"),
    "backupAndRestore": MessageLookupByLibrary.simpleMessage(
      "Sauvegarde et restauration",
    ),
    "backupFromNewerVersion": MessageLookupByLibrary.simpleMessage(
      "Cette sauvegarde provient d’une version plus récente de l’app. Mettez l’app à jour avant de la restaurer",
    ),
    "backupSuccess": MessageLookupByLibrary.simpleMessage("Sauvegarde réussie"),
    "basicInfo": MessageLookupByLibrary.simpleMessage("Infos de base"),
    "batchAdd": MessageLookupByLibrary.simpleMessage("Ajout groupé"),
    "batchImport": MessageLookupByLibrary.simpleMessage("Importation groupée"),
    "batchLinkInputTip": MessageLookupByLibrary.simpleMessage(
      "Un lien par ligne",
    ),
    "batchListInputTip": MessageLookupByLibrary.simpleMessage(
      "Un élément par ligne, ou séparés par des virgules",
    ),
    "batchMapInputTip": MessageLookupByLibrary.simpleMessage(
      "Une entrée par ligne : la clé, un espace, puis la valeur",
    ),
    "batchPreviewTip": m0,
    "batchUrlInputTip": MessageLookupByLibrary.simpleMessage(
      "Une URL par ligne",
    ),
    "batteryOptimizationDesc": MessageLookupByLibrary.simpleMessage(
      "Ignorer l’optimisation de la batterie maintient l’app active en arrière-plan.",
    ),
    "binaryPathLabel": m1,
    "blacklistMode": MessageLookupByLibrary.simpleMessage("Mode liste noire"),
    "brightness": MessageLookupByLibrary.simpleMessage("Luminosité"),
    "bypassDomain": MessageLookupByLibrary.simpleMessage("Domaines contournés"),
    "bypassDomainDesc": MessageLookupByLibrary.simpleMessage(
      "Les domaines contournés ne s’appliquent que si le proxy système est activé.",
    ),
    "bypassPrivateRoute": MessageLookupByLibrary.simpleMessage(
      "Contourner les adresses privées",
    ),
    "bypassPrivateRouteDesc": MessageLookupByLibrary.simpleMessage(
      "Avec « Contourner les adresses privées » activé, les adresses LAN, de bouclage et multicast ne passent pas par TUN.",
    ),
    "cache": MessageLookupByLibrary.simpleMessage("Cache"),
    "cacheAlgorithm": MessageLookupByLibrary.simpleMessage(
      "Algorithme de cache",
    ),
    "cacheCorrupt": MessageLookupByLibrary.simpleMessage(
      "Le cache est corrompu. Le vider ?",
    ),
    "cacheMaxSize": MessageLookupByLibrary.simpleMessage("Taille du cache"),
    "cameraPermissionDesc": MessageLookupByLibrary.simpleMessage(
      "Autorisez l’accès à l’appareil photo dans les réglages du système pour scanner des codes QR, ou choisissez une image de code QR dans l’album.",
    ),
    "cameraPermissionRequired": MessageLookupByLibrary.simpleMessage(
      "Autorisation de l’appareil photo requise",
    ),
    "cameraUnavailable": MessageLookupByLibrary.simpleMessage(
      "Appareil photo indisponible",
    ),
    "cancel": MessageLookupByLibrary.simpleMessage("Annuler"),
    "cancelSelectAll": MessageLookupByLibrary.simpleMessage(
      "Tout désélectionner",
    ),
    "changeModeFailedTip": MessageLookupByLibrary.simpleMessage(
      "Échec du changement de mode ; le mode précédent reste actif. Vérifiez que le noyau est en cours d\'exécution, puis réessayez.",
    ),
    "changeProxyFailedTip": MessageLookupByLibrary.simpleMessage(
      "Échec du changement de proxy ; la sélection précédente a été rétablie. Assurez-vous que le cœur est en cours d’exécution, puis réessayez.",
    ),
    "changelogBreaking": MessageLookupByLibrary.simpleMessage(
      "Changements majeurs",
    ),
    "changelogFeatures": MessageLookupByLibrary.simpleMessage("Nouveautés"),
    "changelogFixes": MessageLookupByLibrary.simpleMessage(
      "Corrections de bugs",
    ),
    "changelogPerformance": MessageLookupByLibrary.simpleMessage(
      "Performances",
    ),
    "changelogReverts": MessageLookupByLibrary.simpleMessage("Annulations"),
    "checkCertificate": MessageLookupByLibrary.simpleMessage(
      "Vérifier les certificats TLS",
    ),
    "checkCertificateDesc": MessageLookupByLibrary.simpleMessage(
      "Sans vérification TLS, les abonnements et les sauvegardes sont exposés aux attaques de l’homme du milieu.",
    ),
    "checkUpdate": MessageLookupByLibrary.simpleMessage(
      "Rechercher des mises à jour",
    ),
    "checkUpdateError": MessageLookupByLibrary.simpleMessage(
      "L’app est déjà à jour",
    ),
    "checkUpdateFailedTip": MessageLookupByLibrary.simpleMessage(
      "Impossible de joindre GitHub pour vérifier les mises à jour. Vérifiez votre connexion et réessayez.",
    ),
    "cipher": MessageLookupByLibrary.simpleMessage("Chiffrement"),
    "clearData": MessageLookupByLibrary.simpleMessage("Effacer les données"),
    "clearDataAndExitTip": MessageLookupByLibrary.simpleMessage(
      "Cela supprime tous les profils, réglages et données locales, puis ferme l’app. Rouvrez-la pour repartir de zéro.",
    ),
    "clearDataFailed": m2,
    "clearSearch": MessageLookupByLibrary.simpleMessage("Effacer la recherche"),
    "clientFingerprint": MessageLookupByLibrary.simpleMessage(
      "Empreinte client",
    ),
    "clipboardExport": MessageLookupByLibrary.simpleMessage(
      "Exporter vers le presse-papiers",
    ),
    "clipboardImport": MessageLookupByLibrary.simpleMessage(
      "Importer depuis le presse-papiers",
    ),
    "clipboardWriteFailed": MessageLookupByLibrary.simpleMessage(
      "Impossible de copier dans le presse-papiers. La sélection est peut-être trop volumineuse. Réduisez la sélection, puis réessayez.",
    ),
    "close": MessageLookupByLibrary.simpleMessage("Fermer"),
    "closeConnections": MessageLookupByLibrary.simpleMessage(
      "Fermer les connexions",
    ),
    "color": MessageLookupByLibrary.simpleMessage("Couleur"),
    "columns": MessageLookupByLibrary.simpleMessage("Colonnes"),
    "compact": MessageLookupByLibrary.simpleMessage("Compact"),
    "confirm": MessageLookupByLibrary.simpleMessage("Confirmer"),
    "confirmClearAllData": MessageLookupByLibrary.simpleMessage(
      "Effacer toutes les données ? Tous les profils, réglages et données locales seront supprimés, puis l\'application se fermera. C\'est irréversible.",
    ),
    "confirmExitWindow": MessageLookupByLibrary.simpleMessage(
      "Voulez-vous vraiment quitter la fenêtre actuelle ?",
    ),
    "congestionController": MessageLookupByLibrary.simpleMessage(
      "Contrôle de congestion TCP",
    ),
    "congestionControllerDesc": MessageLookupByLibrary.simpleMessage(
      "Le contrôle de congestion TCP ne fonctionne qu’avec la pile mips.",
    ),
    "connected": MessageLookupByLibrary.simpleMessage("Connecté"),
    "connecting": MessageLookupByLibrary.simpleMessage("Connexion…"),
    "connection": MessageLookupByLibrary.simpleMessage("Connexion"),
    "connectionFailed": MessageLookupByLibrary.simpleMessage(
      "Échec de la connexion",
    ),
    "connectionStats": MessageLookupByLibrary.simpleMessage(
      "Statistiques de connexion",
    ),
    "connections": MessageLookupByLibrary.simpleMessage("Connexions"),
    "content": MessageLookupByLibrary.simpleMessage("Contenu"),
    "copy": MessageLookupByLibrary.simpleMessage("Copier"),
    "copyEnvVar": MessageLookupByLibrary.simpleMessage(
      "Copier les variables d’environnement",
    ),
    "copyLink": MessageLookupByLibrary.simpleMessage("Copier le lien"),
    "copySuccess": MessageLookupByLibrary.simpleMessage("Copié avec succès"),
    "core": MessageLookupByLibrary.simpleMessage("Cœur"),
    "coreBlockedByPolicyTip": m3,
    "coreBlockedBySmartAppControlTip": MessageLookupByLibrary.simpleMessage(
      "Windows Smart App Control a bloqué VesselCore.exe car il n’est pas signé. Ouvrez Sécurité Windows → Contrôle des applications et du navigateur → Paramètres de Smart App Control, choisissez Désactivé, puis relancez Vessel. Smart App Control ne peut pas être réactivé sans réinstaller Windows.",
    ),
    "coreIpv6": MessageLookupByLibrary.simpleMessage("IPv6 du noyau"),
    "coreNotConnectedTip": MessageLookupByLibrary.simpleMessage(
      "Le cœur n\'est pas connecté. Démarrez le cœur et réessayez",
    ),
    "coreNotRunning": m4,
    "coreStatus": MessageLookupByLibrary.simpleMessage("État du cœur"),
    "coreSwitchAdminRequired": MessageLookupByLibrary.simpleMessage(
      "TUN est activé et nécessite les droits d\'administrateur. Lancez l\'application en tant qu\'administrateur, puis changez à nouveau.",
    ),
    "coreSwitchApplyFailed": MessageLookupByLibrary.simpleMessage(
      "Le noyau a démarré, mais le profil actuel n\'a pas pu être appliqué. Réessayez dans un instant.",
    ),
    "coreSwitchApplyFailedRestored": m5,
    "coreSwitchApplying": MessageLookupByLibrary.simpleMessage(
      "Application du profil actuel…",
    ),
    "coreSwitchBinaryUnavailable": MessageLookupByLibrary.simpleMessage(
      "Le binaire sing-box n\'a pas pu être téléchargé ; le changement a donc été annulé. Vérifiez le réseau et réessayez, ou placez sing-box.exe manuellement comme décrit.",
    ),
    "coreSwitchChannelUnavailable": MessageLookupByLibrary.simpleMessage(
      "Le canal du service sing-box est indisponible ; le changement a donc été annulé. Redémarrez l\'application, puis réessayez.",
    ),
    "coreSwitchCheckUnresponsive": MessageLookupByLibrary.simpleMessage(
      "Le service sing-box n\'a pas répondu à la vérification de la configuration, donc le changement a été annulé. Cela ne signifie pas que le profil est invalide. Réessayez dans un instant.",
    ),
    "coreSwitchFailed": MessageLookupByLibrary.simpleMessage(
      "Le changement a échoué. Le noyau précédent n\'est pas affecté ; réessayez dans un instant.",
    ),
    "coreSwitchFailureDetail": m6,
    "coreSwitchNoProfile": MessageLookupByLibrary.simpleMessage(
      "Aucun profil n\'est sélectionné. Choisissez d\'abord un profil sur la page Profils, puis changez de noyau.",
    ),
    "coreSwitchNotRenderable": m7,
    "coreSwitchPlatformUnsupported": MessageLookupByLibrary.simpleMessage(
      "Cette plateforme ne prend pas en charge le passage à sing-box. Continuez à utiliser le cœur mihomo.",
    ),
    "coreSwitchProfileUnreadable": MessageLookupByLibrary.simpleMessage(
      "Le profil actuel est vide ou illisible. Vérifiez le profil, puis réessayez.",
    ),
    "coreSwitchRestoring": MessageLookupByLibrary.simpleMessage(
      "Échec du changement. Restauration du noyau précédent…",
    ),
    "coreSwitchRollbackFailed": MessageLookupByLibrary.simpleMessage(
      "Le changement a échoué, et le noyau précédent n\'a pas pu être redémarré non plus. Démarrez un noyau manuellement depuis le tableau de bord.",
    ),
    "coreSwitchStartFailed": m8,
    "coreSwitchStartFailedRestored": m9,
    "coreSwitchStarting": m10,
    "coreSwitchStopFailed": MessageLookupByLibrary.simpleMessage(
      "Le noyau actuel n\'a pas pu être arrêté ; le changement a donc été annulé. Réessayez dans un instant, ou arrêtez d\'abord le noyau manuellement depuis le tableau de bord.",
    ),
    "coreSwitchStopping": MessageLookupByLibrary.simpleMessage(
      "Arrêt du noyau actuel…",
    ),
    "coreSwitchTitle": MessageLookupByLibrary.simpleMessage(
      "Changement de noyau",
    ),
    "country": MessageLookupByLibrary.simpleMessage("Région"),
    "crashDetected": MessageLookupByLibrary.simpleMessage("Plantage détecté"),
    "crashDetectedTip": m11,
    "create": MessageLookupByLibrary.simpleMessage("Créer"),
    "createProfileFromUrlTip": m12,
    "currentExit": MessageLookupByLibrary.simpleMessage("Sortie actuelle"),
    "custom": MessageLookupByLibrary.simpleMessage("Personnalisé"),
    "customIssueCoreRejected": m13,
    "customIssueDialerLoop": m14,
    "customIssueDuplicateName": m15,
    "customIssueEmptyName": MessageLookupByLibrary.simpleMessage(
      "Le nom est vide",
    ),
    "customIssueGroupLoop": m16,
    "customIssueInvalidEmptyFallback": m17,
    "customIssueInvalidFilter": m18,
    "customIssueMissingDialer": m19,
    "customIssueMissingProviders": m20,
    "customIssueMissingProxies": m21,
    "customIssueNoProxySource": MessageLookupByLibrary.simpleMessage(
      "Aucun proxy ni fournisseur de proxys n’est sélectionné ; le cœur rejette donc ce groupe",
    ),
    "customIssueReservedName": m22,
    "cut": MessageLookupByLibrary.simpleMessage("Couper"),
    "dark": MessageLookupByLibrary.simpleMessage("Sombre"),
    "dashboard": MessageLookupByLibrary.simpleMessage("Tableau de bord"),
    "databaseWriteFailedTip": MessageLookupByLibrary.simpleMessage(
      "Échec de l’enregistrement de la modification ; elle a été annulée. Réessayez plus tard. Si cela se répète, redémarrez l’application et réessayez.",
    ),
    "daysAgo": m23,
    "daysAgoShort": m24,
    "defaultSelected": MessageLookupByLibrary.simpleMessage(
      "Sélection par défaut",
    ),
    "defaultText": MessageLookupByLibrary.simpleMessage("Par défaut"),
    "delay": MessageLookupByLibrary.simpleMessage("Délai"),
    "delayFailed": MessageLookupByLibrary.simpleMessage("Échec"),
    "delayStabilityFailures": m25,
    "delayStabilityRecent": m26,
    "delayTest": MessageLookupByLibrary.simpleMessage("Test de délai"),
    "delete": MessageLookupByLibrary.simpleMessage("Supprimer"),
    "deleteMultipTip": m27,
    "deleteSsidsTip": m28,
    "deleteTip": m29,
    "desc": MessageLookupByLibrary.simpleMessage(
      "Un client proxy multiplateforme basé sur ClashMeta, simple d’utilisation, open source et sans publicité.",
    ),
    "destination": MessageLookupByLibrary.simpleMessage("Destination"),
    "destinationGeoIP": MessageLookupByLibrary.simpleMessage(
      "GeoIP de destination",
    ),
    "destinationIPASN": MessageLookupByLibrary.simpleMessage(
      "ASN de l’IP de destination",
    ),
    "details": m30,
    "detectionTip": MessageLookupByLibrary.simpleMessage(
      "Repose sur une API tierce ; à titre indicatif uniquement",
    ),
    "developerMode": MessageLookupByLibrary.simpleMessage(
      "Maintenance des données",
    ),
    "dialerProxy": MessageLookupByLibrary.simpleMessage("Proxy de connexion"),
    "dialerProxyLoopStopped": m31,
    "direct": MessageLookupByLibrary.simpleMessage("Direct"),
    "disableIcmpForwarding": MessageLookupByLibrary.simpleMessage(
      "Désactiver le transfert ICMP",
    ),
    "disableIcmpForwardingDesc": MessageLookupByLibrary.simpleMessage(
      "Avec le transfert ICMP désactivé, TUN répond lui-même au ping, qui n’indique donc plus la latence réelle.",
    ),
    "disableKeepAlive": MessageLookupByLibrary.simpleMessage(
      "Désactiver le keep-alive TCP",
    ),
    "disableUDP": MessageLookupByLibrary.simpleMessage("Désactiver UDP"),
    "disabled": MessageLookupByLibrary.simpleMessage("Désactivé"),
    "discardChanges": MessageLookupByLibrary.simpleMessage(
      "Abandonner les modifications ?",
    ),
    "disclaimer": MessageLookupByLibrary.simpleMessage("Avertissement"),
    "disclaimerAcceptContent": MessageLookupByLibrary.simpleMessage(
      "En installant, copiant ou utilisant le Logiciel, vous êtes réputé avoir lu et accepté l’intégralité de cette déclaration. Si vous n’êtes pas d’accord avec l’une de ses conditions, cessez immédiatement d’utiliser le Logiciel et désinstallez-le.",
    ),
    "disclaimerAcceptTitle": MessageLookupByLibrary.simpleMessage(
      "Acceptation",
    ),
    "disclaimerAcknowledgeLabel": MessageLookupByLibrary.simpleMessage(
      "J\'ai lu et compris cette déclaration",
    ),
    "disclaimerAcknowledgeTip": MessageLookupByLibrary.simpleMessage(
      "Pour confirmer que vous avez compris, lisez la déclaration suivante et cochez la case ci-dessous :",
    ),
    "disclaimerAcknowledgeTitle": MessageLookupByLibrary.simpleMessage(
      "Confirmer la déclaration",
    ),
    "disclaimerChangesContent": MessageLookupByLibrary.simpleMessage(
      "Les développeurs peuvent réviser cette déclaration à chaque version, et la révision prend effet à la publication de cette version. Continuer à utiliser le Logiciel après une mise à jour signifie que vous acceptez la déclaration révisée.",
    ),
    "disclaimerChangesTitle": MessageLookupByLibrary.simpleMessage(
      "Modifications de cette déclaration",
    ),
    "disclaimerDesc": MessageLookupByLibrary.simpleMessage(
      "Avant d’utiliser Vessel (« le Logiciel »), veuillez lire attentivement cette déclaration et vous assurer de l’avoir comprise dans son intégralité. Appuyer sur « Accepter » signifie que vous avez lu, compris et accepté chacune des conditions ci-dessous. Si vous n’êtes pas d’accord, appuyez sur « Quitter » et cessez d’utiliser le Logiciel.",
    ),
    "disclaimerLiabilityContent": MessageLookupByLibrary.simpleMessage(
      "Dans toute la mesure permise par la loi applicable, ni les développeurs ni aucun contributeur ne sauraient être tenus responsables de dommages directs, indirects, accessoires, spéciaux, punitifs ou consécutifs résultant de l’utilisation ou de l’impossibilité d’utiliser le Logiciel, y compris, sans s’y limiter, la perte de données, les dommages matériels, les pannes réseau, l’interruption d’activité, le manque à gagner ou tout litige qui en découlerait, même s’ils ont été avertis de la possibilité de tels dommages.",
    ),
    "disclaimerLiabilityTitle": MessageLookupByLibrary.simpleMessage(
      "Limitation de responsabilité",
    ),
    "disclaimerLicenseContent": MessageLookupByLibrary.simpleMessage(
      "Le Logiciel est open source sous licence GPL-3.0. Vous pouvez l’utiliser, le modifier et le distribuer librement tant que vous respectez cette licence, qui exige que les œuvres dérivées soient elles aussi publiées sous GPL-3.0 et que les mentions de droit d’auteur d’origine soient conservées.\n\nLes composants tiers du Logiciel, dont le cœur Clash.Meta, suivent leurs propres licences. Les auteurs d’origine ne sont pas responsables des problèmes liés aux versions modifiées ou redistribuées.",
    ),
    "disclaimerLicenseTitle": MessageLookupByLibrary.simpleMessage(
      "Licence open source",
    ),
    "disclaimerNoServiceStatement": MessageLookupByLibrary.simpleMessage(
      "Le Logiciel ne fournit lui-même aucun serveur proxy, nœud, abonnement ni service d’accès au réseau, et n’a aucun partenariat, mandat ni lien de garantie avec un quelconque fournisseur de tels services.",
    ),
    "disclaimerPrivacyContent": MessageLookupByLibrary.simpleMessage(
      "Le Logiciel ne collecte ni ne transmet vos URL d’abonnement, détails de nœuds, contenus de configuration, sites visités, historiques de connexion, contenus de trafic ou journaux. Ces données restent sur votre appareil et les développeurs n’y ont pas accès.\n\nLe Logiciel n’accède au réseau que lorsque vous utilisez une fonction qui en a besoin, par exemple pour récupérer l’URL d’abonnement que vous avez fournie lors de la mise à jour d’un profil, ou pour contacter GitHub lors de la recherche de mises à jour.\n\nLe Logiciel n’inclut aucun service d’analyse ni de rapport de plantage, sur aucune plateforme.",
    ),
    "disclaimerPrivacyTitle": MessageLookupByLibrary.simpleMessage(
      "Collecte de données et confidentialité",
    ),
    "disclaimerResponsibilityContent": MessageLookupByLibrary.simpleMessage(
      "Il vous incombe de vous assurer que l’utilisation du Logiciel est licite là où vous vivez, et vous assumez seul la responsabilité juridique de tout ce que vous faites avec lui et de ses conséquences.\n\nLes abonnements, nœuds et configurations que vous importez relèvent de votre choix. La licéité de leur source, la sécurité de leur contenu et la fiabilité de leur service sont une affaire entre vous et leurs fournisseurs.",
    ),
    "disclaimerResponsibilityTitle": MessageLookupByLibrary.simpleMessage(
      "Votre responsabilité",
    ),
    "disclaimerRestateHint": MessageLookupByLibrary.simpleMessage(
      "Saisissez la déclaration ci-dessus",
    ),
    "disclaimerRestateMismatch": MessageLookupByLibrary.simpleMessage(
      "Ne correspond pas à la déclaration",
    ),
    "disclaimerRestateTip": MessageLookupByLibrary.simpleMessage(
      "Pour confirmer que vous avez compris, saisissez la déclaration suivante en entier dans le champ ci-dessous :",
    ),
    "disclaimerRestateTitle": MessageLookupByLibrary.simpleMessage(
      "Recopier la déclaration",
    ),
    "disclaimerSoftwareContent": MessageLookupByLibrary.simpleMessage(
      "Le Logiciel est un client proxy réseau open source construit sur le cœur Clash.Meta (mihomo). Il se limite à fournir des outils locaux tels que la gestion de la configuration, le routage par règles et le transfert du trafic.",
    ),
    "disclaimerSoftwareTitle": MessageLookupByLibrary.simpleMessage(
      "Nature du logiciel",
    ),
    "disclaimerThirdPartyContent": MessageLookupByLibrary.simpleMessage(
      "Les liens d’abonnement, fichiers de configuration, jeux de règles, scripts, ressources externes et liens externes sont tous fournis par des tiers. Les développeurs ne peuvent ni ne vont vérifier ou garantir leur légalité, leur exactitude, leur sécurité ou leur disponibilité.\n\nTout vol de données, perte financière, bannissement de compte ou autre dommage causé par un contenu tiers se règle entre vous et le tiers concerné ; les développeurs n’en assument aucune responsabilité.",
    ),
    "disclaimerThirdPartyTitle": MessageLookupByLibrary.simpleMessage(
      "Contenus tiers",
    ),
    "disclaimerUsageContent": MessageLookupByLibrary.simpleMessage(
      "Le Logiciel est destiné uniquement à des usages non commerciaux tels que l’apprentissage, les échanges et la recherche technique. Toute utilisation à des fins commerciales est strictement interdite, y compris, sans s’y limiter, la distribution payante, la vente groupée, l’intégration à un service commercial ou l’exercice d’une activité au nom du Logiciel. Toute activité commerciale est étrangère au Logiciel et à ses développeurs.\n\nIl est strictement interdit d’utiliser le Logiciel à des fins contraires aux lois et règlements de votre pays ou de votre région, y compris, sans s’y limiter, le contournement de restrictions d’accès au réseau légalement imposées, la diffusion de contenus illicites, le lancement d’attaques réseau ou l’atteinte aux droits légitimes d’autrui.",
    ),
    "disclaimerUsageTitle": MessageLookupByLibrary.simpleMessage(
      "Restrictions d’utilisation",
    ),
    "disclaimerWarrantyContent": MessageLookupByLibrary.simpleMessage(
      "Le Logiciel est fourni « tel quel » et « selon disponibilité », sans garantie d’aucune sorte, expresse ou implicite, y compris, sans s’y limiter, les garanties de qualité marchande, d’adéquation à un usage particulier, d’absence de contrefaçon, de disponibilité ininterrompue, d’absence d’erreurs ou d’absence de failles de sécurité.\n\nLes développeurs ne garantissent pas que le Logiciel répondra à vos besoins ni qu’il fonctionnera sans interruption ni erreur.",
    ),
    "disclaimerWarrantyTitle": MessageLookupByLibrary.simpleMessage(
      "Absence de garantie",
    ),
    "disconnected": MessageLookupByLibrary.simpleMessage("Déconnecté"),
    "disconnecting": MessageLookupByLibrary.simpleMessage("Déconnexion…"),
    "discoverNewVersion": MessageLookupByLibrary.simpleMessage(
      "Nouvelle version disponible",
    ),
    "dnsHijackDesc": MessageLookupByLibrary.simpleMessage(
      "Sans cette entrée, TUN détourne toutes les requêtes DNS vers le port 53 (any:53).",
    ),
    "dnsHijacking": MessageLookupByLibrary.simpleMessage("Détournement DNS"),
    "dnsMode": MessageLookupByLibrary.simpleMessage("Mode DNS"),
    "dnsOverrideDesc": MessageLookupByLibrary.simpleMessage(
      "Les entrées ajoutées ici remplacent le DNS de tous les profils URL et fichier ; tout ce qui n’est pas ajouté garde le réglage du profil. Les profils personnalisés définissent leur DNS dans leur contenu.",
    ),
    "dnsQueries": MessageLookupByLibrary.simpleMessage("Requêtes DNS"),
    "domain": MessageLookupByLibrary.simpleMessage("Domaine"),
    "done": MessageLookupByLibrary.simpleMessage("Terminé"),
    "download": MessageLookupByLibrary.simpleMessage("Réception"),
    "downloadViaRoute": m32,
    "downloadingSingBox": MessageLookupByLibrary.simpleMessage(
      "Téléchargement de sing-box…",
    ),
    "duration": MessageLookupByLibrary.simpleMessage("Durée"),
    "edit": MessageLookupByLibrary.simpleMessage("Modifier"),
    "editRule": MessageLookupByLibrary.simpleMessage("Modifier la règle"),
    "editSsid": MessageLookupByLibrary.simpleMessage("Modifier le SSID"),
    "editorUnavailable": MessageLookupByLibrary.simpleMessage(
      "Éditeur indisponible",
    ),
    "elapsed": MessageLookupByLibrary.simpleMessage("Durée"),
    "emptyFallback": MessageLookupByLibrary.simpleMessage("Repli si vide"),
    "emptyTip": m33,
    "en": MessageLookupByLibrary.simpleMessage("Anglais"),
    "enabled": MessageLookupByLibrary.simpleMessage("Activé"),
    "entries": MessageLookupByLibrary.simpleMessage(" entrées"),
    "error": MessageLookupByLibrary.simpleMessage("Erreur"),
    "errorDetails": MessageLookupByLibrary.simpleMessage("Détails de l’erreur"),
    "es": MessageLookupByLibrary.simpleMessage("Espagnol"),
    "exclude": MessageLookupByLibrary.simpleMessage(
      "Masquer des tâches récentes",
    ),
    "excludeDstPort": MessageLookupByLibrary.simpleMessage(
      "Ports de destination exclus",
    ),
    "excludeDstPortDesc": MessageLookupByLibrary.simpleMessage(
      "Le trafic vers les ports de destination exclus ne passe pas par TUN.",
    ),
    "excludeFilter": MessageLookupByLibrary.simpleMessage("Filtre d’exclusion"),
    "excludeInterface": MessageLookupByLibrary.simpleMessage(
      "Interfaces exclues",
    ),
    "excludeInterfaceDesc": MessageLookupByLibrary.simpleMessage(
      "Le trafic qui arrive sur les interfaces exclues, par exemple docker0, ne passe pas par TUN.",
    ),
    "excludeSrcPort": MessageLookupByLibrary.simpleMessage(
      "Ports source exclus",
    ),
    "excludeSrcPortDesc": MessageLookupByLibrary.simpleMessage(
      "Le trafic issu des ports source exclus ne passe pas par TUN.",
    ),
    "excludeSsids": MessageLookupByLibrary.simpleMessage("SSID exclus"),
    "excludeSsidsDesc": MessageLookupByLibrary.simpleMessage(
      "Lorsque vous êtes connecté à un Wi-Fi dont le SSID est exclu, l’état d’exécution de l’app change automatiquement.",
    ),
    "excludeUid": MessageLookupByLibrary.simpleMessage("ID utilisateur exclus"),
    "excludeUidDesc": MessageLookupByLibrary.simpleMessage(
      "Le trafic des processus des ID utilisateur exclus ne passe pas par TUN.",
    ),
    "existsTip": m34,
    "exit": MessageLookupByLibrary.simpleMessage("Quitter"),
    "exitFullScreen": MessageLookupByLibrary.simpleMessage(
      "Quitter le plein écran",
    ),
    "expectedStatus": MessageLookupByLibrary.simpleMessage("Statut attendu"),
    "expireTime": MessageLookupByLibrary.simpleMessage("Date d’expiration"),
    "exportFile": MessageLookupByLibrary.simpleMessage("Exporter le fichier"),
    "exportLogs": MessageLookupByLibrary.simpleMessage("Exporter les journaux"),
    "exportSuccess": MessageLookupByLibrary.simpleMessage(
      "Exportation réussie",
    ),
    "externalController": MessageLookupByLibrary.simpleMessage(
      "Contrôleur externe",
    ),
    "externalControllerDesc": MessageLookupByLibrary.simpleMessage(
      "Le contrôleur externe permet de piloter le cœur via le port 9090.",
    ),
    "externalControllerSecret": MessageLookupByLibrary.simpleMessage(
      "Secret du contrôleur externe",
    ),
    "externalLink": MessageLookupByLibrary.simpleMessage("Lien externe"),
    "extraLarge": MessageLookupByLibrary.simpleMessage("Très grande"),
    "failedCount": m35,
    "failedItem": m36,
    "fakeipFilter": MessageLookupByLibrary.simpleMessage("Filtre Fake-IP"),
    "fakeipFilterMode": MessageLookupByLibrary.simpleMessage(
      "Mode du filtre Fake-IP",
    ),
    "fakeipFilterModeDesc": MessageLookupByLibrary.simpleMessage(
      "En mode filtre Fake-IP, la liste noire exclut les correspondances, la liste blanche ne falsifie que les correspondances, et « rule » les traite comme des règles.",
    ),
    "fakeipRange": MessageLookupByLibrary.simpleMessage("Plage Fake-IP"),
    "fakeipRange6": MessageLookupByLibrary.simpleMessage(
      "Plage Fake-IP (IPv6)",
    ),
    "fakeipTtl": MessageLookupByLibrary.simpleMessage("TTL Fake-IP"),
    "fallbackFilter": MessageLookupByLibrary.simpleMessage("Filtre de repli"),
    "file": MessageLookupByLibrary.simpleMessage("Fichier"),
    "fileDesc": MessageLookupByLibrary.simpleMessage(
      "Importer directement un fichier de profil",
    ),
    "fileIsUpdate": MessageLookupByLibrary.simpleMessage(
      "Le fichier a été modifié. Enregistrer les modifications ?",
    ),
    "filter": MessageLookupByLibrary.simpleMessage("Filtrer"),
    "filters": MessageLookupByLibrary.simpleMessage("Filtres"),
    "findProcessMode": MessageLookupByLibrary.simpleMessage(
      "Recherche de processus",
    ),
    "firstRunImportHint": MessageLookupByLibrary.simpleMessage(
      "Première étape : importez un lien d’abonnement ou un fichier de configuration.",
    ),
    "followSystem": MessageLookupByLibrary.simpleMessage("Suivre le système"),
    "fontSize": MessageLookupByLibrary.simpleMessage("Taille"),
    "forceDnsMapping": MessageLookupByLibrary.simpleMessage(
      "Forcer le mappage DNS",
    ),
    "forceDomain": MessageLookupByLibrary.simpleMessage("Domaines forcés"),
    "forceRestartCoreTip": MessageLookupByLibrary.simpleMessage(
      "Voulez-vous vraiment forcer le redémarrage du cœur ?",
    ),
    "fr": MessageLookupByLibrary.simpleMessage("Français"),
    "general": MessageLookupByLibrary.simpleMessage("Général"),
    "geoResources": MessageLookupByLibrary.simpleMessage("Geo"),
    "geoSkipped": m37,
    "geoUpdated": m38,
    "geodataLoader": MessageLookupByLibrary.simpleMessage(
      "Mode Geo à faible mémoire",
    ),
    "global": MessageLookupByLibrary.simpleMessage("Global"),
    "go": MessageLookupByLibrary.simpleMessage("Aller"),
    "goDownload": MessageLookupByLibrary.simpleMessage("Télécharger"),
    "grid": MessageLookupByLibrary.simpleMessage("Grille"),
    "hasCacheChange": MessageLookupByLibrary.simpleMessage(
      "Mettre les modifications en cache ?",
    ),
    "healthCheck": MessageLookupByLibrary.simpleMessage("Contrôle d’état"),
    "helperCorruptTip": MessageLookupByLibrary.simpleMessage(
      "Service Helper indisponible ; le mode TUN ne peut pas être activé. Réinstallez Vessel pour le rétablir.",
    ),
    "hex": MessageLookupByLibrary.simpleMessage("Hex"),
    "hideIp": MessageLookupByLibrary.simpleMessage("Masquer l’IP"),
    "hidePassword": MessageLookupByLibrary.simpleMessage(
      "Masquer le mot de passe",
    ),
    "hideTimeoutProxies": MessageLookupByLibrary.simpleMessage(
      "Masquer les proxys expirés",
    ),
    "hideTimeoutProxiesDesc": MessageLookupByLibrary.simpleMessage(
      "Ignorer les proxys dont le dernier test de délai a expiré",
    ),
    "hopInterval": MessageLookupByLibrary.simpleMessage("Intervalle de saut"),
    "host": MessageLookupByLibrary.simpleMessage("Hôte"),
    "hours": MessageLookupByLibrary.simpleMessage("heures"),
    "hoursAgo": m39,
    "hoursAgoShort": m40,
    "hue": MessageLookupByLibrary.simpleMessage("Teinte"),
    "icon": MessageLookupByLibrary.simpleMessage("Icône"),
    "iconRecords": MessageLookupByLibrary.simpleMessage(
      "Historique des icônes",
    ),
    "ignoreBatteryOptimization": MessageLookupByLibrary.simpleMessage(
      "Ignorer l’optimisation de la batterie",
    ),
    "importFile": MessageLookupByLibrary.simpleMessage(
      "Importer depuis un fichier",
    ),
    "importFromLink": MessageLookupByLibrary.simpleMessage(
      "Importer depuis un lien",
    ),
    "importingProfile": MessageLookupByLibrary.simpleMessage(
      "Importation du profil…",
    ),
    "inUse": MessageLookupByLibrary.simpleMessage("En utilisation"),
    "inbound": MessageLookupByLibrary.simpleMessage("Entrant"),
    "includeInterface": MessageLookupByLibrary.simpleMessage(
      "Interfaces incluses",
    ),
    "includeInterfaceDesc": MessageLookupByLibrary.simpleMessage(
      "Seul le trafic arrivant sur les interfaces incluses passe par TUN, et les interfaces exclues ne s’appliquent plus.",
    ),
    "includeUid": MessageLookupByLibrary.simpleMessage("ID utilisateur inclus"),
    "includeUidDesc": MessageLookupByLibrary.simpleMessage(
      "Seul le trafic des processus des ID utilisateur inclus passe par TUN.",
    ),
    "infiniteTime": MessageLookupByLibrary.simpleMessage("N’expire jamais"),
    "init": MessageLookupByLibrary.simpleMessage("Initialisation"),
    "initFailed": MessageLookupByLibrary.simpleMessage("Échec du démarrage"),
    "initFailedTip": MessageLookupByLibrary.simpleMessage(
      "Vessel a rencontré une erreur au démarrage et ne peut pas continuer. Copiez les détails pour signaler le problème. Si cela se reproduit, effacer les données permet généralement de relancer l’app.",
    ),
    "initiator": MessageLookupByLibrary.simpleMessage("Initiateur"),
    "inputRuleContent": MessageLookupByLibrary.simpleMessage(
      "Saisissez le contenu de la règle",
    ),
    "installedAppsPermissionDeniedMessage": MessageLookupByLibrary.simpleMessage(
      "L’autorisation de la liste des apps a été refusée ; les apps installées ne peuvent donc pas être listées. Veuillez l’accorder manuellement dans les réglages du système.",
    ),
    "installedAppsPermissionDesc": MessageLookupByLibrary.simpleMessage(
      "Ce système masque la liste des apps installées tant que l’autorisation n’est pas accordée. Accordez-la pour configurer le proxy par app.",
    ),
    "installedAppsPermissionRequired": MessageLookupByLibrary.simpleMessage(
      "Autorisation de la liste des apps requise",
    ),
    "intelligentSelected": MessageLookupByLibrary.simpleMessage(
      "Sélection intelligente",
    ),
    "interfaceName": MessageLookupByLibrary.simpleMessage("Nom de l’interface"),
    "interfaceNameDesc": MessageLookupByLibrary.simpleMessage(
      "Le nom de l’interface est l’interface réseau utilisée par les connexions sortantes.",
    ),
    "interfaceNameMode": MessageLookupByLibrary.simpleMessage(
      "Interface sortante",
    ),
    "interfaceNameModeClear": MessageLookupByLibrary.simpleMessage("Aucune"),
    "interfaceNameModeCustom": MessageLookupByLibrary.simpleMessage(
      "Personnalisée",
    ),
    "interfaceNameModeFollow": MessageLookupByLibrary.simpleMessage(
      "Suivre la configuration",
    ),
    "internet": MessageLookupByLibrary.simpleMessage("Internet"),
    "interval": MessageLookupByLibrary.simpleMessage("Intervalle"),
    "invalidBackupFile": MessageLookupByLibrary.simpleMessage(
      "Fichier de sauvegarde non valide. Choisissez un fichier de sauvegarde exporté par cette application, puis réessayez.",
    ),
    "invalidCidrContent": MessageLookupByLibrary.simpleMessage(
      "Saisissez une plage d’IP au format CIDR, par exemple 192.168.0.0/16",
    ),
    "invalidDscpContent": MessageLookupByLibrary.simpleMessage(
      "Une marque DSCP ne peut pas dépasser 63",
    ),
    "invalidIconSet": MessageLookupByLibrary.simpleMessage(
      "Jeu d’icônes non valide",
    ),
    "invalidLinkTip": MessageLookupByLibrary.simpleMessage(
      "Ce n’est ni un lien d’abonnement ni un lien de partage de proxy. Collez un lien d’abonnement ou de partage de proxy complet, puis réessayez.",
    ),
    "invalidListenContent": MessageLookupByLibrary.simpleMessage(
      "Saisissez une adresse et un port, par exemple 0.0.0.0:1053",
    ),
    "invalidNetworkContent": MessageLookupByLibrary.simpleMessage(
      "Seuls tcp ou udp sont pris en charge",
    ),
    "invalidPolicy": m41,
    "invalidProfileQrcode": MessageLookupByLibrary.simpleMessage(
      "Ce code QR ne contient pas de lien de profil. Scannez un code QR contenant un lien d’abonnement ou de profil, ou importez par lien.",
    ),
    "invalidRangeContent": MessageLookupByLibrary.simpleMessage(
      "Saisissez des nombres ou des plages tels que 80 ou 8000-9000, séparés par /",
    ),
    "invalidRuleSet": m42,
    "invalidSubRule": m43,
    "ipAddress": MessageLookupByLibrary.simpleMessage("Adresse IP"),
    "ipAsn": MessageLookupByLibrary.simpleMessage("ASN"),
    "ipExit": MessageLookupByLibrary.simpleMessage("Sortie"),
    "ipFlagAbuser": MessageLookupByLibrary.simpleMessage("Antécédents d’abus"),
    "ipFlagProxy": MessageLookupByLibrary.simpleMessage("Proxy"),
    "ipFlagTor": MessageLookupByLibrary.simpleMessage("Tor"),
    "ipFlagVpn": MessageLookupByLibrary.simpleMessage("VPN"),
    "ipFlags": MessageLookupByLibrary.simpleMessage("Indicateurs"),
    "ipOrganization": MessageLookupByLibrary.simpleMessage("Organisation"),
    "ipQualityFailed": MessageLookupByLibrary.simpleMessage(
      "Impossible de déterminer le type de l’IP",
    ),
    "ipQualityGood": MessageLookupByLibrary.simpleMessage("Bonne"),
    "ipQualityLevel": MessageLookupByLibrary.simpleMessage("Niveau"),
    "ipQualityNormal": MessageLookupByLibrary.simpleMessage("Normale"),
    "ipQualityRetry": MessageLookupByLibrary.simpleMessage(
      "Vérifier à nouveau",
    ),
    "ipQualityRisky": MessageLookupByLibrary.simpleMessage("À risque"),
    "ipQualitySource": MessageLookupByLibrary.simpleMessage("Réponse de"),
    "ipQualitySources": MessageLookupByLibrary.simpleMessage("Sources"),
    "ipSourceIpMismatch": MessageLookupByLibrary.simpleMessage(
      "IP sortante différente",
    ),
    "ipSourceNoType": MessageLookupByLibrary.simpleMessage("Aucun type"),
    "ipSourceRateLimited": MessageLookupByLibrary.simpleMessage(
      "Limite de débit atteinte",
    ),
    "ipType": MessageLookupByLibrary.simpleMessage("Type"),
    "ipTypeBusiness": MessageLookupByLibrary.simpleMessage("Entreprise"),
    "ipTypeHosting": MessageLookupByLibrary.simpleMessage("Centre de données"),
    "ipTypeMobile": MessageLookupByLibrary.simpleMessage("Réseau mobile"),
    "ipTypeResidential": MessageLookupByLibrary.simpleMessage("Résidentielle"),
    "ipVersion": MessageLookupByLibrary.simpleMessage("Version d’IP"),
    "ipv6Desc": MessageLookupByLibrary.simpleMessage(
      "Le trafic IPv6 n’est reçu que si IPv6 est activé.",
    ),
    "ipv6InboundDesc": MessageLookupByLibrary.simpleMessage(
      "Avec IPv6 activé, le VPN autorise le trafic IPv6 entrant.",
    ),
    "ipv6Timeout": MessageLookupByLibrary.simpleMessage(
      "Délai d’expiration IPv6 (ms)",
    ),
    "itemsCount": m44,
    "ja": MessageLookupByLibrary.simpleMessage("Japonais"),
    "justNow": MessageLookupByLibrary.simpleMessage("À l’instant"),
    "keepAliveIdle": MessageLookupByLibrary.simpleMessage(
      "Inactivité keep-alive TCP",
    ),
    "keepAliveIntervalDesc": MessageLookupByLibrary.simpleMessage(
      "Intervalle keep-alive TCP",
    ),
    "kernel": MessageLookupByLibrary.simpleMessage("Noyau"),
    "key": MessageLookupByLibrary.simpleMessage("Clé"),
    "ko": MessageLookupByLibrary.simpleMessage("Coréen"),
    "label": MessageLookupByLibrary.simpleMessage("Libellé"),
    "language": MessageLookupByLibrary.simpleMessage("Langue"),
    "large": MessageLookupByLibrary.simpleMessage("Grande"),
    "launchInterrupted": MessageLookupByLibrary.simpleMessage(
      "Démarrage inachevé",
    ),
    "launchInterruptedTip": MessageLookupByLibrary.simpleMessage(
      "L’app s’est arrêtée de façon inattendue lors de son dernier démarrage. La configuration automatique a été ignorée pour ce lancement ; vous pouvez la démarrer manuellement pour réessayer.",
    ),
    "light": MessageLookupByLibrary.simpleMessage("Clair"),
    "lineIssueTip": m45,
    "lineWrap": MessageLookupByLibrary.simpleMessage("Retour à la ligne"),
    "link": MessageLookupByLibrary.simpleMessage("Lien"),
    "linkDesc": MessageLookupByLibrary.simpleMessage(
      "Obtenir un profil depuis un lien d’abonnement ou un lien de partage de proxy",
    ),
    "liquidGlass": MessageLookupByLibrary.simpleMessage("Liquid Glass"),
    "listDisplay": MessageLookupByLibrary.simpleMessage(
      "Affichage de la liste",
    ),
    "listen": MessageLookupByLibrary.simpleMessage("Écoute"),
    "listenRoutingMark": MessageLookupByLibrary.simpleMessage(
      "Marque de routage d’écoute",
    ),
    "listenRoutingMarkDesc": MessageLookupByLibrary.simpleMessage(
      "La marque de routage d’écoute ne fonctionne que sous Linux.",
    ),
    "liveConnections": MessageLookupByLibrary.simpleMessage(
      "Connexions en direct",
    ),
    "loading": MessageLookupByLibrary.simpleMessage("Chargement…"),
    "local": MessageLookupByLibrary.simpleMessage("Local"),
    "localNetworkDeniedTip": MessageLookupByLibrary.simpleMessage(
      "Autorisation du réseau local refusée : la pile gvisor est utilisée, le LAN est inaccessible.",
    ),
    "locationPermission": MessageLookupByLibrary.simpleMessage(
      "Autorisation de localisation",
    ),
    "locationPermissionDeniedMessage": MessageLookupByLibrary.simpleMessage(
      "L’autorisation de localisation a été refusée ; le nom du Wi-Fi actuel ne peut donc pas être lu. Veuillez l’activer manuellement dans les réglages du système.",
    ),
    "locationPermissionDesc": MessageLookupByLibrary.simpleMessage(
      "Le système exige l’autorisation de localisation pour lire le nom du Wi-Fi. Sur Android, choisissez « Toujours autoriser », sinon le nom du Wi-Fi ne peut pas être lu lorsque l’app est en arrière-plan.",
    ),
    "locationPermissionGuide": m46,
    "locationPermissionRequired": MessageLookupByLibrary.simpleMessage(
      "Autorisation de localisation requise",
    ),
    "log": MessageLookupByLibrary.simpleMessage("Journal"),
    "logLevel": MessageLookupByLibrary.simpleMessage(
      "Niveau de journalisation",
    ),
    "logcat": MessageLookupByLibrary.simpleMessage("Logcat"),
    "logcatDesc": MessageLookupByLibrary.simpleMessage(
      "Désactiver Logcat masque l’entrée Journaux.",
    ),
    "logs": MessageLookupByLibrary.simpleMessage("Journaux"),
    "logsAndDiagnostics": MessageLookupByLibrary.simpleMessage(
      "Journaux et diagnostic",
    ),
    "logsRetentionNote": m47,
    "loopback": MessageLookupByLibrary.simpleMessage(
      "Exemption de bouclage UWP",
    ),
    "loose": MessageLookupByLibrary.simpleMessage("Aérée"),
    "mainScreen": MessageLookupByLibrary.simpleMessage("Principal"),
    "matchCase": MessageLookupByLibrary.simpleMessage("Respecter la casse"),
    "matchSourceIp": MessageLookupByLibrary.simpleMessage(
      "Faire correspondre l’IP source",
    ),
    "matchTarget": MessageLookupByLibrary.simpleMessage("MATCH-TARGET"),
    "maxFailedTimes": MessageLookupByLibrary.simpleMessage("Échecs maximum"),
    "maxLengthTip": m48,
    "maximize": MessageLookupByLibrary.simpleMessage("Agrandir"),
    "memoryInfo": MessageLookupByLibrary.simpleMessage("Infos mémoire"),
    "mihomoOnly": MessageLookupByLibrary.simpleMessage("mihomo uniquement"),
    "mihomoOnlyNote": MessageLookupByLibrary.simpleMessage(
      "S\'applique uniquement lorsque le noyau est mihomo.",
    ),
    "minimize": MessageLookupByLibrary.simpleMessage("Réduire"),
    "minimizeOnExit": MessageLookupByLibrary.simpleMessage(
      "Réduire à la fermeture",
    ),
    "minutes": MessageLookupByLibrary.simpleMessage("minutes"),
    "minutesAgo": m49,
    "minutesAgoShort": m50,
    "mode": MessageLookupByLibrary.simpleMessage("Mode"),
    "monthsAgo": m51,
    "monthsAgoShort": m52,
    "more": MessageLookupByLibrary.simpleMessage("Plus"),
    "name": MessageLookupByLibrary.simpleMessage("Nom"),
    "nameResolution": MessageLookupByLibrary.simpleMessage("Résolution"),
    "network": MessageLookupByLibrary.simpleMessage("Réseau"),
    "networkAccessDeniedError": m53,
    "networkBadResponseError": m54,
    "networkCancelledError": MessageLookupByLibrary.simpleMessage(
      "La requête a été annulée",
    ),
    "networkConnectionError": MessageLookupByLibrary.simpleMessage(
      "Impossible de se connecter au serveur. Vérifiez votre connexion réseau ou vos réglages de proxy",
    ),
    "networkHostLookupError": MessageLookupByLibrary.simpleMessage(
      "Impossible de résoudre l’adresse du serveur. Vérifiez que l’URL est correcte et que le DNS fonctionne",
    ),
    "networkNotFoundError": m55,
    "networkRateLimitedError": MessageLookupByLibrary.simpleMessage(
      "Trop de requêtes (HTTP 429). Patientez un instant puis réessayez",
    ),
    "networkRequestFailed": m56,
    "networkServerError": m57,
    "networkSpeed": MessageLookupByLibrary.simpleMessage("Débit réseau"),
    "networkTakeover": MessageLookupByLibrary.simpleMessage(
      "Prise en charge du trafic",
    ),
    "networkTimeoutError": MessageLookupByLibrary.simpleMessage(
      "La requête a expiré. Vérifiez votre réseau ou votre proxy, puis réessayez",
    ),
    "networkTlsError": MessageLookupByLibrary.simpleMessage(
      "Échec de la connexion sécurisée. Le certificat du serveur est peut-être invalide, ou la connexion est interceptée. Vérifiez que le lien est correct et que l’heure du système est exacte, puis réessayez.",
    ),
    "nextMatch": MessageLookupByLibrary.simpleMessage("Résultat suivant"),
    "noData": MessageLookupByLibrary.simpleMessage("Aucune donnée"),
    "noLongerRemind": MessageLookupByLibrary.simpleMessage(
      "Ne plus me le rappeler",
    ),
    "noNetworkApp": MessageLookupByLibrary.simpleMessage("Apps sans réseau"),
    "noProfileSelected": MessageLookupByLibrary.simpleMessage(
      "Aucun profil sélectionné",
    ),
    "noResolve": MessageLookupByLibrary.simpleMessage("Ne pas résoudre l’IP"),
    "noResolveHostname": MessageLookupByLibrary.simpleMessage(
      "Ne pas résoudre le nom d’hôte",
    ),
    "noSearchResults": MessageLookupByLibrary.simpleMessage("Aucun résultat"),
    "nodes": MessageLookupByLibrary.simpleMessage("Nœuds"),
    "none": MessageLookupByLibrary.simpleMessage("Aucun"),
    "notRunning": MessageLookupByLibrary.simpleMessage("À l’arrêt"),
    "notSelectedTip": MessageLookupByLibrary.simpleMessage(
      "Le groupe de proxys actuel n’est pas sélectionnable",
    ),
    "nullProfileDesc": MessageLookupByLibrary.simpleMessage(
      "Ajoutez un profil pour commencer",
    ),
    "nullTip": m58,
    "numberRangeTip": m59,
    "numberTip": m60,
    "obfs": MessageLookupByLibrary.simpleMessage("Obfuscation"),
    "obfsHost": MessageLookupByLibrary.simpleMessage("Hôte d’obfuscation"),
    "obfsMode": MessageLookupByLibrary.simpleMessage("Mode d’obfuscation"),
    "obfsParam": MessageLookupByLibrary.simpleMessage(
      "Paramètre d’obfuscation",
    ),
    "obfsPassword": MessageLookupByLibrary.simpleMessage(
      "Mot de passe d’obfuscation",
    ),
    "onDemand": MessageLookupByLibrary.simpleMessage("À la demande"),
    "onlyStatisticsProxy": MessageLookupByLibrary.simpleMessage(
      "Ne compter que le trafic proxy",
    ),
    "optional": MessageLookupByLibrary.simpleMessage("Facultatif"),
    "options": MessageLookupByLibrary.simpleMessage("Options"),
    "other": MessageLookupByLibrary.simpleMessage("Autre"),
    "outbound": MessageLookupByLibrary.simpleMessage("Sortant"),
    "outboundIp": MessageLookupByLibrary.simpleMessage("IP sortante"),
    "outboundProbeFailed": MessageLookupByLibrary.simpleMessage(
      "Échec de la sonde de sortie",
    ),
    "outboundProbeFailedNextStep": MessageLookupByLibrary.simpleMessage(
      "Le noyau fonctionne toujours ; la cible de la sonde est peut-être injoignable. Réessayez la sonde ou changez de nœud.",
    ),
    "overrideEntries": MessageLookupByLibrary.simpleMessage(
      "Entrées de remplacement",
    ),
    "parsePureIp": MessageLookupByLibrary.simpleMessage(
      "Analyser les IP seules",
    ),
    "password": MessageLookupByLibrary.simpleMessage("Mot de passe"),
    "paste": MessageLookupByLibrary.simpleMessage("Coller"),
    "pickFromAlbum": MessageLookupByLibrary.simpleMessage(
      "Choisir dans l’album",
    ),
    "pinWindow": MessageLookupByLibrary.simpleMessage("Épingler la fenêtre"),
    "pleaseUploadValidQrcode": MessageLookupByLibrary.simpleMessage(
      "Veuillez importer un code QR valide",
    ),
    "plugin": MessageLookupByLibrary.simpleMessage("Plugin"),
    "pluginHost": MessageLookupByLibrary.simpleMessage("Hôte du plugin"),
    "pluginMode": MessageLookupByLibrary.simpleMessage("Mode du plugin"),
    "ports": MessageLookupByLibrary.simpleMessage("Ports"),
    "preSharedKey": MessageLookupByLibrary.simpleMessage("Clé prépartagée"),
    "prerequisites": MessageLookupByLibrary.simpleMessage("Prérequis"),
    "previousMatch": MessageLookupByLibrary.simpleMessage("Résultat précédent"),
    "privateKey": MessageLookupByLibrary.simpleMessage("Clé privée"),
    "privateKeyPassphrase": MessageLookupByLibrary.simpleMessage(
      "Phrase secrète de la clé privée",
    ),
    "process": MessageLookupByLibrary.simpleMessage("Processus"),
    "profile": MessageLookupByLibrary.simpleMessage("Profil"),
    "profileAutoUpdateIntervalInvalidValidationDesc":
        MessageLookupByLibrary.simpleMessage(
          "Veuillez saisir un intervalle valide. Saisissez un nombre de minutes supérieur à 0, par exemple 60.",
        ),
    "profileAutoUpdateIntervalNullValidationDesc":
        MessageLookupByLibrary.simpleMessage(
          "Veuillez saisir l’intervalle de mise à jour automatique",
        ),
    "profileCoreAndroidNote": MessageLookupByLibrary.simpleMessage(
      "Sur Android, le runtime VPN sing-box prend le relais.",
    ),
    "profileCoreWindowsNote": MessageLookupByLibrary.simpleMessage(
      "Sous Windows, sing-box fonctionne comme un sous-processus ; placez d\'abord son binaire.",
    ),
    "profileDeleted": m61,
    "profileHasUpdate": MessageLookupByLibrary.simpleMessage(
      "Le profil a été modifié. Désactiver la mise à jour automatique ?",
    ),
    "profileImportedNextStepCurrent": MessageLookupByLibrary.simpleMessage(
      "C’est maintenant le profil actuel. Touchez l’anneau sur l’écran d’accueil pour vous connecter.",
    ),
    "profileImportedNextStepOther": MessageLookupByLibrary.simpleMessage(
      "Sélectionnez-le sur la page des profils pour l’utiliser.",
    ),
    "profileImportedSummary": m62,
    "profileImportedSummaryUnknown": m63,
    "profileNameNullValidationDesc": MessageLookupByLibrary.simpleMessage(
      "Veuillez saisir le nom du profil",
    ),
    "profileUrlInvalidValidationDesc": MessageLookupByLibrary.simpleMessage(
      "Veuillez saisir une URL de profil valide. Par exemple https://example.com/subscription. Vérifiez que le lien est complet, puis réessayez.",
    ),
    "profileUrlNullValidationDesc": MessageLookupByLibrary.simpleMessage(
      "Veuillez saisir l’URL du profil",
    ),
    "profiles": MessageLookupByLibrary.simpleMessage("Profils"),
    "profilesImportedCount": m64,
    "profilesSort": MessageLookupByLibrary.simpleMessage("Trier les profils"),
    "project": MessageLookupByLibrary.simpleMessage("Projet"),
    "protocol": MessageLookupByLibrary.simpleMessage("Protocole"),
    "protocolParam": MessageLookupByLibrary.simpleMessage(
      "Paramètre du protocole",
    ),
    "proxies": MessageLookupByLibrary.simpleMessage("Proxys"),
    "proxiesProfileLabel": m65,
    "proxyGroup": MessageLookupByLibrary.simpleMessage("Groupe de proxys"),
    "proxyProviders": MessageLookupByLibrary.simpleMessage(
      "Fournisseurs de proxys",
    ),
    "proxySettings": MessageLookupByLibrary.simpleMessage(
      "Proxy et test de vitesse",
    ),
    "proxyType": MessageLookupByLibrary.simpleMessage("Type de proxy"),
    "pruneCache": MessageLookupByLibrary.simpleMessage("Nettoyer le cache"),
    "pruneCacheDone": m66,
    "pruneCacheTip": MessageLookupByLibrary.simpleMessage(
      "Élaguer les fichiers de cache orphelins qu\'aucun profil ni fournisseur ne référence ? Les fichiers référencés sont conservés.",
    ),
    "publicKey": MessageLookupByLibrary.simpleMessage("Clé publique"),
    "pureBlack": MessageLookupByLibrary.simpleMessage("Noir pur"),
    "pureBlackMode": MessageLookupByLibrary.simpleMessage("Mode noir pur"),
    "qrcode": MessageLookupByLibrary.simpleMessage("Code QR"),
    "qrcodeDesc": MessageLookupByLibrary.simpleMessage(
      "Scannez un code QR pour obtenir un profil",
    ),
    "quickActions": MessageLookupByLibrary.simpleMessage("Actions rapides"),
    "quickEdit": MessageLookupByLibrary.simpleMessage("Modification rapide"),
    "recentRequests": MessageLookupByLibrary.simpleMessage("Requêtes récentes"),
    "redo": MessageLookupByLibrary.simpleMessage("Rétablir"),
    "regex": MessageLookupByLibrary.simpleMessage("Regex"),
    "remote": MessageLookupByLibrary.simpleMessage("Distant"),
    "remoteDestination": MessageLookupByLibrary.simpleMessage(
      "Destination distante",
    ),
    "remoteDnsResolve": MessageLookupByLibrary.simpleMessage(
      "Résolution DNS distante",
    ),
    "remove": MessageLookupByLibrary.simpleMessage("Retirer"),
    "rename": MessageLookupByLibrary.simpleMessage("Renommer"),
    "replace": MessageLookupByLibrary.simpleMessage("Remplacer"),
    "replaceAll": MessageLookupByLibrary.simpleMessage("Tout remplacer"),
    "request": MessageLookupByLibrary.simpleMessage("Requête"),
    "requests": MessageLookupByLibrary.simpleMessage("Requêtes"),
    "requestsAndUpdates": MessageLookupByLibrary.simpleMessage(
      "Requêtes et mises à jour",
    ),
    "required": MessageLookupByLibrary.simpleMessage("Obligatoire"),
    "reset": MessageLookupByLibrary.simpleMessage("Réinitialiser"),
    "resetPageChangesTip": MessageLookupByLibrary.simpleMessage(
      "Cette page contient des modifications. Voulez-vous vraiment réinitialiser ?",
    ),
    "resetSettings": MessageLookupByLibrary.simpleMessage(
      "Rétablir les réglages par défaut",
    ),
    "resetSettingsDataDesc": MessageLookupByLibrary.simpleMessage(
      "Les abonnements, les profils et les données du compte ne sont pas affectés.",
    ),
    "resetSettingsDesc": MessageLookupByLibrary.simpleMessage(
      "Tous les réglages seront rétablis à leurs valeurs par défaut (les valeurs d\'usine ajustées).",
    ),
    "resetSettingsDone": MessageLookupByLibrary.simpleMessage(
      "Réglages par défaut rétablis",
    ),
    "resetSettingsReconnectDesc": MessageLookupByLibrary.simpleMessage(
      "La connexion en cours sera interrompue, puis rétablie avec les réglages par défaut.",
    ),
    "resourceUpdateInterval": MessageLookupByLibrary.simpleMessage(
      "Intervalle de mise à jour automatique",
    ),
    "resourceUpdateIntervalTip": MessageLookupByLibrary.simpleMessage(
      "L’intervalle de mise à jour automatique doit être supérieur à 0",
    ),
    "resources": MessageLookupByLibrary.simpleMessage("Ressources"),
    "respectRules": MessageLookupByLibrary.simpleMessage(
      "Respecter les règles",
    ),
    "respectRulesDesc": MessageLookupByLibrary.simpleMessage(
      "Respecter les règles fait passer les connexions DNS selon les règles et nécessite un Proxy Server Nameserver.",
    ),
    "restart": MessageLookupByLibrary.simpleMessage("Redémarrer"),
    "restartCoreTip": MessageLookupByLibrary.simpleMessage(
      "Voulez-vous vraiment redémarrer le cœur ?",
    ),
    "restore": MessageLookupByLibrary.simpleMessage("Restaurer"),
    "restoreAllData": MessageLookupByLibrary.simpleMessage(
      "Restaurer toutes les données",
    ),
    "restoreConvertedProfiles": m67,
    "restoreDefaults": MessageLookupByLibrary.simpleMessage(
      "Rétablir les valeurs par défaut",
    ),
    "restoreOnlyConfig": MessageLookupByLibrary.simpleMessage(
      "Restaurer uniquement les profils",
    ),
    "restoreOverwriteAllTip": MessageLookupByLibrary.simpleMessage(
      "La restauration écrase toutes les données actuelles (profils et réglages) par la sauvegarde. Les données écrasées sont irrécupérables. Un instantané des données actuelles est d\'abord enregistré pour permettre un retour en arrière. Continuer ?",
    ),
    "restoreOverwriteProfilesTip": MessageLookupByLibrary.simpleMessage(
      "La restauration écrase les profils actuels par ceux de la sauvegarde. Les profils écrasés sont irrécupérables. Un instantané des données actuelles est d\'abord enregistré pour permettre un retour en arrière. Continuer ?",
    ),
    "restoreSnapshotSaved": m68,
    "restoreSuccess": MessageLookupByLibrary.simpleMessage(
      "Restauration réussie",
    ),
    "restoreUnconvertedProfiles": m69,
    "result": MessageLookupByLibrary.simpleMessage("Résultat"),
    "retry": MessageLookupByLibrary.simpleMessage("Réessayer"),
    "retryProbe": MessageLookupByLibrary.simpleMessage("Réessayer la sonde"),
    "routeAddress": MessageLookupByLibrary.simpleMessage("Adresses de route"),
    "routeExcludeAddress": MessageLookupByLibrary.simpleMessage(
      "Adresses de route exclues",
    ),
    "routingTemplateDefault": MessageLookupByLibrary.simpleMessage(
      "Vessel par défaut",
    ),
    "routingTemplateKeepOriginal": MessageLookupByLibrary.simpleMessage(
      "Conserver la configuration d\'origine",
    ),
    "ru": MessageLookupByLibrary.simpleMessage("Russe"),
    "rule": MessageLookupByLibrary.simpleMessage("Règle"),
    "ruleActionAndDesc": MessageLookupByLibrary.simpleMessage(
      "Règle logique ET",
    ),
    "ruleActionDomainDesc": MessageLookupByLibrary.simpleMessage(
      "Correspond au domaine complet",
    ),
    "ruleActionDomainKeywordDesc": MessageLookupByLibrary.simpleMessage(
      "Correspond à un mot-clé de domaine",
    ),
    "ruleActionDomainRegexDesc": MessageLookupByLibrary.simpleMessage(
      "Correspond à une regex de domaine",
    ),
    "ruleActionDomainSuffixDesc": MessageLookupByLibrary.simpleMessage(
      "Correspond à un suffixe de domaine",
    ),
    "ruleActionDomainWildcardDesc": MessageLookupByLibrary.simpleMessage(
      "Correspondance par caractères génériques ; seuls * et ? sont pris en charge",
    ),
    "ruleActionDscpDesc": MessageLookupByLibrary.simpleMessage(
      "Correspond à la marque DSCP (entrant UDP tproxy uniquement)",
    ),
    "ruleActionDstPortDesc": MessageLookupByLibrary.simpleMessage(
      "Correspond à la plage de ports de destination",
    ),
    "ruleActionGeoipDesc": MessageLookupByLibrary.simpleMessage(
      "Correspond au code pays de l’IP",
    ),
    "ruleActionGeositeDesc": MessageLookupByLibrary.simpleMessage(
      "Correspond aux domaines de Geosite",
    ),
    "ruleActionInNameDesc": MessageLookupByLibrary.simpleMessage(
      "Correspond au nom entrant",
    ),
    "ruleActionInPortDesc": MessageLookupByLibrary.simpleMessage(
      "Correspond au port entrant",
    ),
    "ruleActionInTypeDesc": MessageLookupByLibrary.simpleMessage(
      "Correspond au type entrant",
    ),
    "ruleActionInUserDesc": MessageLookupByLibrary.simpleMessage(
      "Correspond au nom d’utilisateur entrant ; séparez plusieurs noms par /",
    ),
    "ruleActionIpAsnDesc": MessageLookupByLibrary.simpleMessage(
      "Correspond à l’ASN de l’IP",
    ),
    "ruleActionIpCidr6Desc": MessageLookupByLibrary.simpleMessage(
      "Correspond à une plage d’adresses IP ; IP-CIDR6 n’est qu’un alias",
    ),
    "ruleActionIpCidrDesc": MessageLookupByLibrary.simpleMessage(
      "Correspond à une plage d’adresses IP",
    ),
    "ruleActionIpSuffixDesc": MessageLookupByLibrary.simpleMessage(
      "Correspond à une plage de suffixes d’IP",
    ),
    "ruleActionMatchDesc": MessageLookupByLibrary.simpleMessage(
      "Correspond à toutes les requêtes, sans condition",
    ),
    "ruleActionNetworkDesc": MessageLookupByLibrary.simpleMessage(
      "Correspond à TCP ou UDP",
    ),
    "ruleActionNotDesc": MessageLookupByLibrary.simpleMessage(
      "Règle logique NON",
    ),
    "ruleActionOrDesc": MessageLookupByLibrary.simpleMessage(
      "Règle logique OU",
    ),
    "ruleActionProcessNameDesc": MessageLookupByLibrary.simpleMessage(
      "Correspond au nom du processus ; correspond au nom du paquet sur Android",
    ),
    "ruleActionProcessNameRegexDesc": MessageLookupByLibrary.simpleMessage(
      "Correspond par regex au nom du processus ; correspond au nom du paquet sur Android",
    ),
    "ruleActionProcessNameWildcardDesc": MessageLookupByLibrary.simpleMessage(
      "Correspond par caractères génériques au nom du processus ; seuls * et ? sont pris en charge",
    ),
    "ruleActionProcessPathDesc": MessageLookupByLibrary.simpleMessage(
      "Correspond au chemin complet du processus",
    ),
    "ruleActionProcessPathRegexDesc": MessageLookupByLibrary.simpleMessage(
      "Correspond par regex au chemin du processus",
    ),
    "ruleActionProcessPathWildcardDesc": MessageLookupByLibrary.simpleMessage(
      "Correspond par caractères génériques au chemin du processus ; seuls * et ? sont pris en charge",
    ),
    "ruleActionRematchNameDesc": MessageLookupByLibrary.simpleMessage(
      "Correspond au nom de rematch ; séparez plusieurs noms par /",
    ),
    "ruleActionRuleSetDesc": MessageLookupByLibrary.simpleMessage(
      "Référence un jeu de règles ; nécessite rule-providers",
    ),
    "ruleActionSrcGeoipDesc": MessageLookupByLibrary.simpleMessage(
      "Correspond au code pays de l’IP source",
    ),
    "ruleActionSrcIpAsnDesc": MessageLookupByLibrary.simpleMessage(
      "Correspond à l’ASN de l’IP source",
    ),
    "ruleActionSrcIpCidrDesc": MessageLookupByLibrary.simpleMessage(
      "Correspond à une plage d’adresses IP source",
    ),
    "ruleActionSrcIpSuffixDesc": MessageLookupByLibrary.simpleMessage(
      "Correspond à une plage de suffixes d’IP source",
    ),
    "ruleActionSrcPortDesc": MessageLookupByLibrary.simpleMessage(
      "Correspond à la plage de ports source",
    ),
    "ruleActionSubRuleDesc": MessageLookupByLibrary.simpleMessage(
      "Correspond vers une sous-règle ; attention aux parenthèses",
    ),
    "ruleActionUidDesc": MessageLookupByLibrary.simpleMessage(
      "Correspond à l’ID d’utilisateur Linux",
    ),
    "rulePresetBittorrentDirect": MessageLookupByLibrary.simpleMessage(
      "BitTorrent en direct",
    ),
    "rulePresetBlockDot": MessageLookupByLibrary.simpleMessage(
      "Bloquer DNS over TLS",
    ),
    "rulePresetBlockLoopback": MessageLookupByLibrary.simpleMessage(
      "Bloquer le bouclage du proxy",
    ),
    "rulePresetBlockQuic": MessageLookupByLibrary.simpleMessage("Bloquer QUIC"),
    "rulePresetBlockStun": MessageLookupByLibrary.simpleMessage("Bloquer STUN"),
    "rulePresetLanDirect": MessageLookupByLibrary.simpleMessage(
      "LAN en direct",
    ),
    "rulePresetSystemServicesDirect": MessageLookupByLibrary.simpleMessage(
      "Apple et Microsoft en direct",
    ),
    "ruleProviders": MessageLookupByLibrary.simpleMessage(
      "Fournisseurs de règles",
    ),
    "ruleSetEmptyTip": MessageLookupByLibrary.simpleMessage(
      "Le jeu de règles ne contient aucune entrée exploitable",
    ),
    "ruleSetInvalidTip": MessageLookupByLibrary.simpleMessage(
      "Ce fichier mrs est illisible. Assurez-vous que le fichier est complet et au format mrs, puis réessayez.",
    ),
    "ruleSetMixedTip": MessageLookupByLibrary.simpleMessage(
      "Le jeu de règles mélange des domaines et des plages d’IP : son type est indéterminable",
    ),
    "ruleTarget": MessageLookupByLibrary.simpleMessage("Cible de la règle"),
    "rules": MessageLookupByLibrary.simpleMessage("Règles"),
    "runTime": MessageLookupByLibrary.simpleMessage("Durée d’exécution"),
    "running": MessageLookupByLibrary.simpleMessage("En cours d’exécution"),
    "runningCore": MessageLookupByLibrary.simpleMessage(
      "Noyau en cours d\'exécution",
    ),
    "runtimeConfig": MessageLookupByLibrary.simpleMessage(
      "Configuration d’exécution",
    ),
    "safeMode": MessageLookupByLibrary.simpleMessage("Mode sans échec"),
    "safeModeAppTitle": m70,
    "saturation": MessageLookupByLibrary.simpleMessage("Saturation"),
    "save": MessageLookupByLibrary.simpleMessage("Enregistrer"),
    "saveChanges": MessageLookupByLibrary.simpleMessage(
      "Enregistrer les modifications ?",
    ),
    "search": MessageLookupByLibrary.simpleMessage("Rechercher"),
    "seconds": MessageLookupByLibrary.simpleMessage("secondes"),
    "secondsCount": m71,
    "selectAll": MessageLookupByLibrary.simpleMessage("Tout sélectionner"),
    "selected": MessageLookupByLibrary.simpleMessage("Sélectionné"),
    "server": MessageLookupByLibrary.simpleMessage("Serveur"),
    "serviceCheck": MessageLookupByLibrary.simpleMessage("Vérifier"),
    "serviceFailed": MessageLookupByLibrary.simpleMessage(
      "Échec de la vérification",
    ),
    "serviceStatus": MessageLookupByLibrary.simpleMessage("État des services"),
    "settings": MessageLookupByLibrary.simpleMessage("Paramètres"),
    "shareLinkUnreadable": m72,
    "shareLinksInvalid": MessageLookupByLibrary.simpleMessage(
      "Aucun proxy n’a pu être lu dans les liens. Assurez-vous que les liens sont complets et non expirés, puis réessayez.",
    ),
    "show": MessageLookupByLibrary.simpleMessage("Afficher"),
    "showLess": MessageLookupByLibrary.simpleMessage("Réduire"),
    "showMore": MessageLookupByLibrary.simpleMessage("Développer"),
    "showNotificationStopAction": MessageLookupByLibrary.simpleMessage(
      "Bouton Arrêter dans la notification",
    ),
    "showPassword": MessageLookupByLibrary.simpleMessage(
      "Afficher le mot de passe",
    ),
    "silentLaunch": MessageLookupByLibrary.simpleMessage(
      "Lancement silencieux",
    ),
    "silentLaunchDesc": MessageLookupByLibrary.simpleMessage(
      "Le lancement silencieux démarre l’app sans afficher la fenêtre.",
    ),
    "singBoxBinaryMissing": MessageLookupByLibrary.simpleMessage(
      "Binaire sing-box introuvable",
    ),
    "singBoxDegradationKindChain": MessageLookupByLibrary.simpleMessage(
      "Chaînes",
    ),
    "singBoxDegradationKindGroupDropped": MessageLookupByLibrary.simpleMessage(
      "Groupes supprimés",
    ),
    "singBoxDegradationKindGroupMember": MessageLookupByLibrary.simpleMessage(
      "Membres de groupe",
    ),
    "singBoxDegradationKindGroupNested": MessageLookupByLibrary.simpleMessage(
      "Groupes imbriqués",
    ),
    "singBoxDegradationKindGroupType": MessageLookupByLibrary.simpleMessage(
      "Types de groupe",
    ),
    "singBoxDegradationKindNodeProtocol": MessageLookupByLibrary.simpleMessage(
      "Protocoles de nœud",
    ),
    "singBoxDegradationKindOther": MessageLookupByLibrary.simpleMessage(
      "Autre",
    ),
    "singBoxDegradationKindRouting": MessageLookupByLibrary.simpleMessage(
      "Routage",
    ),
    "singBoxDegradationReasonChain": MessageLookupByLibrary.simpleMessage(
      "La cible de la chaîne est indisponible sous sing-box, la chaîne ne s\'applique pas. Pour que cela prenne effet, passez au cœur mihomo.",
    ),
    "singBoxDegradationReasonChainGroup": MessageLookupByLibrary.simpleMessage(
      "Le dialer-proxy de groupe n\'a pas d\'équivalent sing-box. Pour que cela prenne effet, passez au cœur mihomo.",
    ),
    "singBoxDegradationReasonGroupCycle": MessageLookupByLibrary.simpleMessage(
      "Ses membres forment un cycle de références ; le groupe entier n\'est pas repris. Corrigez les références des membres et réimportez, ou passez au cœur mihomo.",
    ),
    "singBoxDegradationReasonGroupDropped": MessageLookupByLibrary.simpleMessage(
      "Tous les membres sont indisponibles, le groupe a donc été supprimé. Vérifiez que les nœuds membres fonctionnent et réimportez, ou passez au cœur mihomo.",
    ),
    "singBoxDegradationReasonGroupMember": m73,
    "singBoxDegradationReasonGroupMemberReject":
        MessageLookupByLibrary.simpleMessage(
          "REJECT n\'a pas de sortie sing-box et a été retiré. Pour que cela prenne effet, passez au cœur mihomo.",
        ),
    "singBoxDegradationReasonGroupNested": MessageLookupByLibrary.simpleMessage(
      "Ses membres incluent d\'autres groupes ; les groupes imbriqués ne sont pas repris. Dépliez les groupes imbriqués en nœuds et réimportez, ou passez au cœur mihomo.",
    ),
    "singBoxDegradationReasonGroupType": m74,
    "singBoxDegradationReasonNodeProtocol": m75,
    "singBoxDegradationReasonNodeUnusable": MessageLookupByLibrary.simpleMessage(
      "Il manque un champ requis par sing-box (l\'adresse locale WireGuard). Ajoutez l’adresse locale WireGuard et réimportez.",
    ),
    "singBoxDegradationReasonRouting": m76,
    "singBoxDegradationRoutingItemName": MessageLookupByLibrary.simpleMessage(
      "Règles de routage de l\'abonnement",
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
      "Tout est repris par sing-box",
    ),
    "singBoxDegradationsCount": m81,
    "singBoxDegradationsImportSummary": m82,
    "singBoxDegradationsImportTitle": MessageLookupByLibrary.simpleMessage(
      "Importé, avec des dégradations sing-box",
    ),
    "singBoxDegradationsNative": MessageLookupByLibrary.simpleMessage(
      "Configuration sing-box native, utilisée telle quelle : rien n’est traduit, aucune liste de dégradation ne s’applique",
    ),
    "singBoxDegradationsTitle": MessageLookupByLibrary.simpleMessage(
      "Dégradations sing-box",
    ),
    "singBoxDegradationsView": MessageLookupByLibrary.simpleMessage(
      "Voir la liste",
    ),
    "singBoxDetailEmptyOrUnknownClash": MessageLookupByLibrary.simpleMessage(
      "La configuration est vide ou n’est pas une configuration Clash reconnaissable",
    ),
    "singBoxDetailMihomoStopFailed": MessageLookupByLibrary.simpleMessage(
      "mihomo n’a pas pu être arrêté, donc sing-box n’a pas été démarré, afin d’éviter que les deux cœurs tournent en même temps.",
    ),
    "singBoxDetailMihomoStopUnreleased": MessageLookupByLibrary.simpleMessage(
      "mihomo a répondu à l’arrêt, mais son état ou ses ports ne sont pas encore libérés, donc sing-box n’a pas été démarré.",
    ),
    "singBoxDetailNativeForMihomo": MessageLookupByLibrary.simpleMessage(
      "Cette configuration est une configuration sing-box native que mihomo ne peut pas utiliser ; passez au cœur sing-box",
    ),
    "singBoxDetailNativeNoClashApi": MessageLookupByLibrary.simpleMessage(
      "La configuration native ne déclare pas clash_api (experimental.clash_api), donc Vessel ne peut pas prendre le contrôle de son panneau",
    ),
    "singBoxDetailNoUsableOutbound": MessageLookupByLibrary.simpleMessage(
      "Aucune sortie utilisable par sing-box ; la configuration ne contient que des sorties direct/block",
    ),
    "singBoxDetailNoUsableOutboundSummary":
        MessageLookupByLibrary.simpleMessage("Aucune sortie utilisable"),
    "singBoxDetailPanelUnresponsive": MessageLookupByLibrary.simpleMessage(
      "sing-box a démarré, mais son API de panneau ne répond pas",
    ),
    "singBoxDetailStartAlreadyRunning": MessageLookupByLibrary.simpleMessage(
      "sing-box est déjà en cours d’exécution.",
    ),
    "singBoxDetailStartChannelTimeout": m83,
    "singBoxDetailStartExitedEarly": m84,
    "singBoxDetailStartSlow": m85,
    "singBoxDetailSwitchPortNotReleased": m86,
    "singBoxDownload": MessageLookupByLibrary.simpleMessage(
      "Télécharger sing-box",
    ),
    "singBoxDownloadChecksumMismatch": MessageLookupByLibrary.simpleMessage(
      "L’archive sing-box téléchargée ne correspond pas à sa somme de contrôle et a été supprimée. Veuillez réessayer.",
    ),
    "singBoxDownloadFailedAllRoutes": m87,
    "singBoxDownloadFailedGeneric": MessageLookupByLibrary.simpleMessage(
      "Échec du téléchargement de sing-box. Vérifiez le réseau puis réessayez.",
    ),
    "singBoxDownloadFailedHttp": m88,
    "singBoxDownloadHint": MessageLookupByLibrary.simpleMessage(
      "sing-box n’est pas inclus. Téléchargez la version officielle épinglée (environ 33 Mo) dans le dossier de données de l’application ; elle survit aux mises à jour. Vous pouvez aussi placer sing-box.exe manuellement, voir tools/singbox/README.md.",
    ),
    "singBoxDownloadNoBinaryInArchive": MessageLookupByLibrary.simpleMessage(
      "L’archive sing-box téléchargée ne contient aucun sing-box.exe utilisable. Téléchargez à nouveau. Si l’échec persiste, placez sing-box.exe manuellement comme indiqué dans les notes de téléchargement.",
    ),
    "singBoxDownloadRetry": MessageLookupByLibrary.simpleMessage(
      "Réessayer le téléchargement",
    ),
    "singBoxDownloadRouteAppProxy": MessageLookupByLibrary.simpleMessage(
      "Proxy du cœur",
    ),
    "singBoxDownloadRouteDirect": MessageLookupByLibrary.simpleMessage(
      "Direct",
    ),
    "singBoxDownloadRouteSystemProxy": MessageLookupByLibrary.simpleMessage(
      "Proxy système",
    ),
    "singBoxDownloadTimeout": MessageLookupByLibrary.simpleMessage(
      "Le téléchargement de sing-box a expiré. Vérifiez le réseau puis réessayez.",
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
      "La configuration n’est pas un JSON valide et ne peut pas être utilisée comme configuration sing-box native. Corrigez la configuration et réimportez-la, ou passez au cœur mihomo.",
    ),
    "singBoxNativeMissingOutbounds": MessageLookupByLibrary.simpleMessage(
      "La configuration ne contient pas d’outbounds et ne peut pas être utilisée comme configuration sing-box native. Ajoutez des outbounds et réimportez, ou passez au cœur mihomo.",
    ),
    "singBoxNativeTopNotObject": MessageLookupByLibrary.simpleMessage(
      "Le niveau supérieur de la configuration n’est pas un objet JSON et ne peut pas être utilisé comme configuration sing-box native. Faites du niveau supérieur un objet JSON et réimportez, ou passez au cœur mihomo.",
    ),
    "singBoxPanelUnavailable": MessageLookupByLibrary.simpleMessage(
      "Panneau indisponible sous sing-box",
    ),
    "singBoxPortBusyLeftover": m100,
    "singBoxPortBusyNamedProgram": m101,
    "singBoxPortBusyOwnMihomo": m102,
    "singBoxPortBusyUnknown": m103,
    "singBoxPortBusyUnknownProgram": m104,
    "singBoxStatusCrashNextStep": MessageLookupByLibrary.simpleMessage(
      "Reconnectez-vous. Si cela se répète, consultez les journaux ou passez au cœur mihomo.",
    ),
    "singBoxStatusCrashNoLog": MessageLookupByLibrary.simpleMessage(
      "aucune sortie de journal",
    ),
    "singBoxStatusCrashed": m105,
    "singBoxStatusRunningNativeProxy": m106,
    "singBoxStatusRunningNativeTun": m107,
    "singBoxStatusRunningRenderedProxy": m108,
    "singBoxStatusRunningRenderedTun": m109,
    "singBoxStatusRunningSystemProxy": m110,
    "singBoxStatusRunningTun": MessageLookupByLibrary.simpleMessage(
      "sing-box est en cours d’exécution (Android TUN)",
    ),
    "singBoxStatusUntranslatedSuffix": m111,
    "singBoxStopUnconfirmed": MessageLookupByLibrary.simpleMessage(
      "sing-box n’a pas confirmé l’arrêt et fonctionne toujours. Touchez à nouveau déconnecter pour réessayer.",
    ),
    "singleAdd": MessageLookupByLibrary.simpleMessage("Ajout unique"),
    "singleImport": MessageLookupByLibrary.simpleMessage("Importation unique"),
    "singleValueTip": m112,
    "skipCertVerify": MessageLookupByLibrary.simpleMessage(
      "Ignorer la vérification du certificat",
    ),
    "skipDomain": MessageLookupByLibrary.simpleMessage("Domaines ignorés"),
    "skipDstAddress": MessageLookupByLibrary.simpleMessage(
      "Adresses de destination ignorées",
    ),
    "skipSrcAddress": MessageLookupByLibrary.simpleMessage(
      "Adresses sources ignorées",
    ),
    "sliders": MessageLookupByLibrary.simpleMessage("Curseurs"),
    "sniffer": MessageLookupByLibrary.simpleMessage("Sniffer"),
    "sort": MessageLookupByLibrary.simpleMessage("Trier"),
    "source": MessageLookupByLibrary.simpleMessage("Source"),
    "specialProxy": MessageLookupByLibrary.simpleMessage("Proxy spécial"),
    "specialRules": MessageLookupByLibrary.simpleMessage("Règles spéciales"),
    "speedStatistics": MessageLookupByLibrary.simpleMessage(
      "Statistiques de débit",
    ),
    "speedTest": MessageLookupByLibrary.simpleMessage("Test de débit"),
    "speedTestReading": m113,
    "speedTestTrafficNotice": MessageLookupByLibrary.simpleMessage(
      "Un test de débit télécharge environ 20 à 100 Mo via ce nœud. Sur un réseau mobile, surveillez votre forfait data.",
    ),
    "speedTestUnavailableUnderSingBox": MessageLookupByLibrary.simpleMessage(
      "Le test de débit est indisponible avec le noyau sing-box",
    ),
    "speedTestUnmeasurable": MessageLookupByLibrary.simpleMessage(
      "Non mesurable",
    ),
    "speedTesting": MessageLookupByLibrary.simpleMessage("Test en cours…"),
    "splitStrategy": MessageLookupByLibrary.simpleMessage(
      "Stratégie de répartition",
    ),
    "splitStrategyNotEmpty": MessageLookupByLibrary.simpleMessage(
      "La stratégie de répartition ne peut pas être vide",
    ),
    "ssidsEmpty": MessageLookupByLibrary.simpleMessage("Les SSID sont vides"),
    "stackMode": MessageLookupByLibrary.simpleMessage("Mode de pile"),
    "stackTrace": MessageLookupByLibrary.simpleMessage("Trace de pile"),
    "standard": MessageLookupByLibrary.simpleMessage("Standard"),
    "start": MessageLookupByLibrary.simpleMessage("Démarrer"),
    "startVpn": MessageLookupByLibrary.simpleMessage("Démarrage du VPN…"),
    "startupAndBackground": MessageLookupByLibrary.simpleMessage(
      "Démarrage et arrière-plan",
    ),
    "status": MessageLookupByLibrary.simpleMessage("État"),
    "statusDesc": MessageLookupByLibrary.simpleMessage(
      "Si DNS est désactivé, le DNS du système est utilisé.",
    ),
    "stop": MessageLookupByLibrary.simpleMessage("Arrêter"),
    "stopVpn": MessageLookupByLibrary.simpleMessage("Arrêt du VPN…"),
    "strategy": MessageLookupByLibrary.simpleMessage("Stratégie"),
    "strictRoute": MessageLookupByLibrary.simpleMessage("Route stricte"),
    "strictRouteDesc": MessageLookupByLibrary.simpleMessage(
      "La route stricte empêche le trafic tel que le DNS de contourner TUN et, avec IPv6 désactivé, bloque les connexions IPv6 de cet appareil.",
    ),
    "style": MessageLookupByLibrary.simpleMessage("Style"),
    "submit": MessageLookupByLibrary.simpleMessage("Valider"),
    "subscriptionInfo": MessageLookupByLibrary.simpleMessage(
      "Infos d’abonnement",
    ),
    "subscriptions": MessageLookupByLibrary.simpleMessage("Abonnements"),
    "sudoPasswordTitle": MessageLookupByLibrary.simpleMessage(
      "Saisissez votre mot de passe pour sudo",
    ),
    "suspended": MessageLookupByLibrary.simpleMessage("Suspendu…"),
    "sync": MessageLookupByLibrary.simpleMessage("Synchroniser"),
    "system": MessageLookupByLibrary.simpleMessage("Système"),
    "systemApp": MessageLookupByLibrary.simpleMessage("Apps système"),
    "systemProxy": MessageLookupByLibrary.simpleMessage("Proxy système"),
    "tapToAuthorize": MessageLookupByLibrary.simpleMessage(
      "Appuyez pour autoriser",
    ),
    "target": MessageLookupByLibrary.simpleMessage("Cible"),
    "tcpConcurrent": MessageLookupByLibrary.simpleMessage("TCP simultané"),
    "testUrl": MessageLookupByLibrary.simpleMessage("URL de test"),
    "testUrlApplyNote": MessageLookupByLibrary.simpleMessage(
      "Un changement ici atteint le noyau à la prochaine application de la configuration ou au prochain démarrage de l\'application.",
    ),
    "textScale": MessageLookupByLibrary.simpleMessage("Taille du texte"),
    "textScalePreview": MessageLookupByLibrary.simpleMessage(
      "Le texte de l’app ressemblera à ceci",
    ),
    "theme": MessageLookupByLibrary.simpleMessage("Thème"),
    "themeMode": MessageLookupByLibrary.simpleMessage("Mode du thème"),
    "tight": MessageLookupByLibrary.simpleMessage("Serrée"),
    "time": MessageLookupByLibrary.simpleMessage("Heure"),
    "timeout": MessageLookupByLibrary.simpleMessage("Expiré"),
    "tip": MessageLookupByLibrary.simpleMessage("Astuce"),
    "toggle": MessageLookupByLibrary.simpleMessage("Basculer"),
    "tolerance": MessageLookupByLibrary.simpleMessage("Tolérance"),
    "tools": MessageLookupByLibrary.simpleMessage("Outils"),
    "torch": MessageLookupByLibrary.simpleMessage("Lampe torche"),
    "total": MessageLookupByLibrary.simpleMessage("Total"),
    "totalTraffic": MessageLookupByLibrary.simpleMessage("Trafic total"),
    "traffic": MessageLookupByLibrary.simpleMessage("Trafic"),
    "trafficUsage": MessageLookupByLibrary.simpleMessage("Trafic utilisé"),
    "transport": MessageLookupByLibrary.simpleMessage("Transport"),
    "tun": MessageLookupByLibrary.simpleMessage("TUN"),
    "tunAuthorizationFailed": MessageLookupByLibrary.simpleMessage(
      "TUN n’a pas pu être autorisé et a donc été désactivé. Rouvrez l’application en tant qu’administrateur, puis réactivez le TUN.",
    ),
    "tunDesc": MessageLookupByLibrary.simpleMessage(
      "TUN ne fonctionne qu’en mode administrateur.",
    ),
    "tunOverrideDesc": MessageLookupByLibrary.simpleMessage(
      "Les entrées ajoutées ici remplacent les réglages TUN de tous les profils ; tout ce qui n’est pas ajouté garde le réglage du profil. Les entrées qu’un profil personnalisé ajoute lui-même priment.",
    ),
    "turnOff": MessageLookupByLibrary.simpleMessage("Désactiver"),
    "turnOn": MessageLookupByLibrary.simpleMessage("Activer"),
    "udpRelayMode": MessageLookupByLibrary.simpleMessage("Mode de relais UDP"),
    "udpTimeout": MessageLookupByLibrary.simpleMessage("Délai UDP"),
    "udpTimeoutDesc": MessageLookupByLibrary.simpleMessage(
      "Le délai UDP est en secondes et ne fonctionne qu’avec les piles gvisor, system et mixed.",
    ),
    "unavailableUnderSingBox": MessageLookupByLibrary.simpleMessage(
      "Indisponible sous sing-box",
    ),
    "undo": MessageLookupByLibrary.simpleMessage("Annuler"),
    "unifiedDelay": MessageLookupByLibrary.simpleMessage("Délai unifié"),
    "universalImportAndroidNote": MessageLookupByLibrary.simpleMessage(
      "Sur Android, le runtime VPN sing-box prend le relais.",
    ),
    "universalImportConfirm": MessageLookupByLibrary.simpleMessage(
      "Confirmer l\'import",
    ),
    "universalImportConfirmHint": MessageLookupByLibrary.simpleMessage(
      "Après une analyse réussie, confirmez l\'import ici.",
    ),
    "universalImportDefaultLabel": MessageLookupByLibrary.simpleMessage(
      "Import Vessel",
    ),
    "universalImportDetected": m114,
    "universalImportDownloadFailed": m115,
    "universalImportDownloadParse": MessageLookupByLibrary.simpleMessage(
      "Télécharger et analyser",
    ),
    "universalImportExportCancelled": MessageLookupByLibrary.simpleMessage(
      "Export annulé.",
    ),
    "universalImportExportFailed": m116,
    "universalImportExportSaved": m117,
    "universalImportExportSingBox": MessageLookupByLibrary.simpleMessage(
      "Exporter la configuration sing-box",
    ),
    "universalImportFailed": m118,
    "universalImportFileReadFailed": m119,
    "universalImportFromFile": MessageLookupByLibrary.simpleMessage(
      "Importer depuis un fichier",
    ),
    "universalImportFromFileDesc": MessageLookupByLibrary.simpleMessage(
      "YAML Clash / JSON sing-box / texte de lien",
    ),
    "universalImportFromPaste": MessageLookupByLibrary.simpleMessage(
      "Analyser le texte collé",
    ),
    "universalImportFromPasteDesc": MessageLookupByLibrary.simpleMessage(
      "Collez le contenu, puis touchez « Analyser le texte »",
    ),
    "universalImportFromUrl": MessageLookupByLibrary.simpleMessage(
      "Importer depuis une URL d\'abonnement",
    ),
    "universalImportFromUrlDesc": MessageLookupByLibrary.simpleMessage(
      "Prend en charge Clash / sing-box / les liens de partage",
    ),
    "universalImportListSeparator": MessageLookupByLibrary.simpleMessage(", "),
    "universalImportNameLabel": MessageLookupByLibrary.simpleMessage(
      "Nom du profil",
    ),
    "universalImportNativeNote": MessageLookupByLibrary.simpleMessage(
      "; les configurations natives sont enregistrées telles quelles, sans conversion, et les modèles de routage ne s\'appliquent pas",
    ),
    "universalImportNoNodes": MessageLookupByLibrary.simpleMessage(
      "Aucun nœud n\'a pu être analysé. Vérifiez le format du contenu.",
    ),
    "universalImportNoNodesToImport": MessageLookupByLibrary.simpleMessage(
      "Il n\'y a aucun nœud à importer.",
    ),
    "universalImportParseFailed": m120,
    "universalImportParseText": MessageLookupByLibrary.simpleMessage(
      "Analyser le texte",
    ),
    "universalImportPasteHint": MessageLookupByLibrary.simpleMessage(
      "Collez le texte de configuration…",
    ),
    "universalImportPickFile": MessageLookupByLibrary.simpleMessage(
      "Choisir un fichier",
    ),
    "universalImportPreviewTitle": MessageLookupByLibrary.simpleMessage(
      "Résultat de l\'analyse",
    ),
    "universalImportSkippedSuffix": m121,
    "universalImportSubtitle": MessageLookupByLibrary.simpleMessage(
      "Clash / sing-box / liens de partage / abonnements, en un seul import",
    ),
    "universalImportTemplateLabel": MessageLookupByLibrary.simpleMessage(
      "Modèle de routage",
    ),
    "universalImportTitle": MessageLookupByLibrary.simpleMessage(
      "Import universel",
    ),
    "universalImportUnsupportedSuffix": m122,
    "universalImportUntranslatedSuffix": m123,
    "universalImportUrlEmpty": MessageLookupByLibrary.simpleMessage(
      "Saisissez d\'abord une URL d\'abonnement.",
    ),
    "unknown": MessageLookupByLibrary.simpleMessage("Inconnu"),
    "unknownNetworkError": MessageLookupByLibrary.simpleMessage(
      "Erreur réseau inconnue. Vérifiez la connexion réseau et réessayez. Si l’échec persiste, consultez les journaux.",
    ),
    "unmaximize": MessageLookupByLibrary.simpleMessage("Restaurer"),
    "unnamed": MessageLookupByLibrary.simpleMessage("Sans nom"),
    "unpinWindow": MessageLookupByLibrary.simpleMessage(
      "Désépingler la fenêtre",
    ),
    "update": MessageLookupByLibrary.simpleMessage("Mettre à jour"),
    "upload": MessageLookupByLibrary.simpleMessage("Envoi"),
    "url": MessageLookupByLibrary.simpleMessage("URL"),
    "urlTip": m124,
    "useHosts": MessageLookupByLibrary.simpleMessage("Utiliser hosts"),
    "useSystemHosts": MessageLookupByLibrary.simpleMessage(
      "Utiliser les hosts du système",
    ),
    "usedTraffic": MessageLookupByLibrary.simpleMessage("Trafic utilisé"),
    "username": MessageLookupByLibrary.simpleMessage("Nom d’utilisateur"),
    "value": MessageLookupByLibrary.simpleMessage("Valeur"),
    "view": MessageLookupByLibrary.simpleMessage("Afficher"),
    "vpnConfigChangeDetected": MessageLookupByLibrary.simpleMessage(
      "Modification de la configuration liée au VPN détectée",
    ),
    "vpnEnableDesc": MessageLookupByLibrary.simpleMessage(
      "Le VPN fait passer automatiquement tout le trafic du système par VpnService.",
    ),
    "vpnIpv6": MessageLookupByLibrary.simpleMessage("VPN IPv6"),
    "whitelistMode": MessageLookupByLibrary.simpleMessage("Mode liste blanche"),
    "writeToSystem": MessageLookupByLibrary.simpleMessage(
      "Écrire dans le système",
    ),
    "yearsAgo": m125,
    "yearsAgoShort": m126,
    "zhCN": MessageLookupByLibrary.simpleMessage("Chinois simplifié"),
  };
}
