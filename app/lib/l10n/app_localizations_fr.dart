// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get navKeypad => 'Clavier';

  @override
  String get navRecents => 'Récents';

  @override
  String get navAccounts => 'Comptes';

  @override
  String get navSettings => 'Paramètres';

  @override
  String get navAbout => 'À propos';

  @override
  String get bannerBatteryRestricted =>
      'L’utilisation de la batterie est réglée sur « Restreinte », Sippier ne peut donc pas recevoir d’appels en arrière-plan. Réglez-la sur « Optimisée » ou « Non restreinte » sous « Utilisation de la batterie par l’appli ».';

  @override
  String get bannerBatterySaverNeedsUnrestricted =>
      'L’économiseur de batterie a besoin d’une utilisation de la batterie « Non restreinte ». Sinon, Android retarde ses réveils, les enregistrements expirent et des appels sont manqués.';

  @override
  String get bannerLockScreen =>
      'Autorisez Sippier à afficher les appels entrants sur l’écran de verrouillage.';

  @override
  String bannerUpdateAvailable(String version) {
    return 'Sippier $version est disponible.';
  }

  @override
  String bannerUpdateInstalling(String version) {
    return 'Téléchargement de Sippier $version… Il redémarre une fois installé.';
  }

  @override
  String bannerUpdateFailed(String version) {
    return 'Sippier $version n’a pas pu être installé.';
  }

  @override
  String get buttonChange => 'Modifier';

  @override
  String get buttonKeepAwakeInstead => 'Garder éveillé à la place';

  @override
  String get buttonAllow => 'Autoriser';

  @override
  String get buttonCancel => 'Annuler';

  @override
  String get buttonSave => 'Enregistrer';

  @override
  String get buttonExport => 'Exporter';

  @override
  String get buttonImport => 'Importer';

  @override
  String get buttonLater => 'Plus tard';

  @override
  String get buttonInstall => 'Installer';

  @override
  String get buttonWhatsNew => 'Nouveautés';

  @override
  String get buttonTryAgain => 'Réessayer';

  @override
  String get headerGeneral => 'Général';

  @override
  String get language => 'Langue';

  @override
  String languageSystem(String language) {
    return 'Langue du système ($language)';
  }

  @override
  String get languageName => 'Français';

  @override
  String get launchAtLogin => 'Ouvrir à la connexion';

  @override
  String get launchAtLoginMenuBar =>
      'Démarre dans la barre des menus, prêt pour les appels';

  @override
  String get launchAtLoginTray =>
      'Démarre dans la zone de notification, prêt pour les appels';

  @override
  String get checkForUpdates => 'Rechercher les mises à jour';

  @override
  String get checkForUpdatesHint =>
      'À chaque démarrage, cherche une version plus récente sur GitHub';

  @override
  String get headerAudio => 'Audio';

  @override
  String get ringtone => 'Sonnerie';

  @override
  String get ringtoneAndroidHint =>
      'À régler dans les paramètres de notification d’Android';

  @override
  String get headerBackgroundCalls => 'Appels en arrière-plan';

  @override
  String get keepPhoneAwake => 'Garder le téléphone éveillé';

  @override
  String get keepPhoneAwakeOn =>
      'Le plus fiable pour les appels entrants, mais le téléphone ne se met jamais en veille tant que Sippier fonctionne.';

  @override
  String get keepPhoneAwakeOff =>
      'Économiseur de batterie : Sippier réveille le téléphone peu avant chaque renouvellement de l’enregistrement. Nécessite une utilisation de la batterie « Non restreinte ». Avec certains fournisseurs et réseaux, des appels peuvent malgré tout être manqués.';

  @override
  String batterySaverWakeUps(String intervals) {
    return 'L’économiseur de batterie le réveille toutes les $intervals.';
  }

  @override
  String batterySaverWakeUp(String interval, String account) {
    return '$interval pour $account';
  }

  @override
  String durationSeconds(int seconds) {
    return '$seconds s';
  }

  @override
  String durationMinutes(String minutes) {
    return '$minutes min';
  }

  @override
  String get headerDiagnostics => 'Diagnostic';

  @override
  String get sipTrace => 'Trace SIP';

  @override
  String get sipTraceHint =>
      'Écrit chaque message SIP dans le fichier journal. Contient votre numéro et des empreintes d’authentification, jamais de mots de passe.';

  @override
  String get log => 'Journal';

  @override
  String get logPathCopied => 'Chemin du fichier journal copié';

  @override
  String get copyLogPath => 'Copier le chemin du fichier journal';

  @override
  String get licences => 'Licences open source';

  @override
  String licenceCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count licences',
      one: '1 licence',
    );
    return '$_temp0';
  }

  @override
  String get aboutSippier => 'À propos de Sippier';

  @override
  String get aboutSippierHint => 'Version, auteur, site web et licences';

  @override
  String aboutVersion(String version) {
    return 'Version $version';
  }

  @override
  String get aboutTagline => 'Un téléphone SIP simple et open source.';

  @override
  String get aboutAuthor => 'Auteur';

  @override
  String get aboutWebsite => 'Site web';

  @override
  String get aboutLicence => 'Licence';

  @override
  String get aboutDisclaimer => 'Exclusion de responsabilité';

  @override
  String get aboutDisclaimerText =>
      'Sippier est fourni tel quel, sans garantie, et dans la mesure permise par la loi, codejo et les contributeurs ne sont pas responsables des dommages résultant de son utilisation (Apache License 2.0, sections 7 et 8).\n\nVous êtes responsable des appels passés avec vos comptes et de ce que votre fournisseur facture pour ceux-ci, y compris les appels passés par erreur ou à cause d’un défaut de Sippier.\n\nNe comptez pas sur Sippier pour les appels d’urgence. Qu’un appel vers un numéro d’urgence aboutisse, et la localisation que voit le service d’urgence, dépendent de votre fournisseur et de votre réseau ; sans enregistrement, cela ne fonctionne pas du tout.\n\nDes appels entrants peuvent être manqués, par exemple lorsque l’appareil est en veille ou hors ligne, ou que Sippier n’est pas lancé.';

  @override
  String get termsTitle => 'Avant de commencer';

  @override
  String get termsIntro =>
      'Pour utiliser Sippier, veuillez lire et accepter ces conditions.';

  @override
  String get termsReadLicence => 'Lire la licence';

  @override
  String get termsAccept => 'Accepter';

  @override
  String get termsQuit => 'Quitter';

  @override
  String get addAccount => 'Ajouter un compte';

  @override
  String get editAccount => 'Modifier le compte';

  @override
  String get removeAccount => 'Supprimer le compte';

  @override
  String get accountsEmpty =>
      'Sippier fonctionne avec n’importe quel fournisseur SIP. Ajoutez les informations de compte de votre fournisseur.';

  @override
  String get accountsExport => 'Exporter les comptes';

  @override
  String get accountsImport => 'Importer des comptes';

  @override
  String get accountsFileType => 'Comptes Sippier';

  @override
  String get accountsExportTitle => 'Exporter avec les mots de passe ?';

  @override
  String get accountsExportWarning =>
      'Le fichier contient les mots de passe de vos comptes, non chiffrés. Toute personne qui l’obtient peut utiliser vos lignes. Conservez-le en lieu sûr et supprimez-le dès que vous n’en avez plus besoin.';

  @override
  String accountsExported(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count comptes exportés',
      one: '1 compte exporté',
    );
    return '$_temp0';
  }

  @override
  String get fileWriteFailed => 'Impossible d’écrire le fichier.';

  @override
  String accountsImportTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Importer $count comptes ?',
      one: 'Importer 1 compte ?',
    );
    return '$_temp0';
  }

  @override
  String get accountsImportReplaces =>
      'Un compte ayant la même adresse qu’un compte existant le remplace, mot de passe compris.';

  @override
  String accountsImported(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count comptes importés',
      one: '1 compte importé',
    );
    return '$_temp0';
  }

  @override
  String get accountsImportInvalid =>
      'Ce n’est pas un fichier de comptes Sippier.';

  @override
  String get accountsImportNewer =>
      'Ce fichier provient d’une version plus récente de Sippier. Mettez Sippier à jour pour l’importer.';

  @override
  String removeAccountQuestion(String account) {
    return 'Supprimer $account ?';
  }

  @override
  String get removeAccountExplanation =>
      'Le compte et son mot de passe enregistré sont supprimés de cet appareil.';

  @override
  String get buttonRemove => 'Supprimer';

  @override
  String get regOff => 'Désactivé';

  @override
  String get regIdle => 'Non enregistré';

  @override
  String get regRegistering => 'Enregistrement…';

  @override
  String get regRegistered => 'Enregistré';

  @override
  String regFailed(String reason) {
    return 'Échec : $reason';
  }

  @override
  String get recentsClear => 'Effacer l’historique';

  @override
  String get recentsEmpty => 'Aucun appel pour l’instant.';

  @override
  String get callBack => 'Rappeler';

  @override
  String get recentsClearQuestion => 'Effacer l’historique des appels ?';

  @override
  String get buttonClear => 'Effacer';

  @override
  String get callMissed => 'Manqué';

  @override
  String get callIncoming => 'Entrant';

  @override
  String get callOutgoing => 'Sortant';

  @override
  String get dialerNoAccount => 'Ajoutez un compte SIP pour passer des appels.';

  @override
  String get dialerNumberHint => 'Numéro';

  @override
  String get dialerDelete => 'Effacer';

  @override
  String get dialerCall => 'Appeler';

  @override
  String callVia(String account) {
    return 'via $account';
  }

  @override
  String get callHideKeypad => 'Masquer le clavier';

  @override
  String get callMute => 'Muet';

  @override
  String get callKeypad => 'Clavier';

  @override
  String get callSpeaker => 'Haut-parleur';

  @override
  String get callHold => 'Attente';

  @override
  String get callResume => 'Reprendre';

  @override
  String get callEnd => 'Raccrocher';

  @override
  String get callDecline => 'Refuser';

  @override
  String get callAnswer => 'Répondre';

  @override
  String get callAnswerAndHold =>
      'Répondre et mettre l’appel en cours en attente';

  @override
  String get callActive => 'Actif';

  @override
  String get callOnHold => 'En attente';

  @override
  String get callHeldByOtherSide => 'Mis en attente par l’interlocuteur';

  @override
  String get callIncomingCall => 'Appel entrant';

  @override
  String get callCalling => 'Appel en cours…';

  @override
  String get callRinging => 'Ça sonne…';

  @override
  String get callConnecting => 'Connexion…';

  @override
  String get audioSystemDefault => 'Par défaut du système';

  @override
  String audioSystemDefaultDevice(String device) {
    return 'Par défaut du système ($device)';
  }

  @override
  String audioNotConnected(String device) {
    return '$device (non connecté)';
  }

  @override
  String get audioMicrophone => 'Microphone';

  @override
  String get audioSpeaker => 'Haut-parleur';

  @override
  String get audioRingingOn => 'Sonnerie sur';

  @override
  String get ringtoneAccountsOwn => 'Chaque compte peut avoir la sienne';

  @override
  String ringtoneDefault(String tone) {
    return 'Par défaut ($tone)';
  }

  @override
  String get ringtoneChooseFile => 'Choisir un fichier…';

  @override
  String get ringtoneFileTypeSounds => 'Sons';

  @override
  String get ringtoneFileTypeWav => 'Sons WAV';

  @override
  String get ringtonePlay => 'Écouter';

  @override
  String get ringtoneStop => 'Arrêter';

  @override
  String get ringtoneBubbles => 'Bulles';

  @override
  String get ringtoneMarimba => 'Marimba';

  @override
  String get ringtoneGlass => 'Verre';

  @override
  String get ringtoneClassic => 'Classique';

  @override
  String providerSaid(String detail) {
    return 'Réponse du fournisseur : $detail';
  }

  @override
  String get fieldRequired => 'Obligatoire';

  @override
  String get fieldHostPort => 'Hôte ou hôte:port, sans « sip: »';

  @override
  String get fieldName => 'Nom (facultatif)';

  @override
  String get fieldNameHint => 'p. ex. Ligne du bureau';

  @override
  String get fieldUser => 'Nom d’utilisateur ou numéro';

  @override
  String get fieldPassword => 'Mot de passe';

  @override
  String get fieldPasswordKeep =>
      'Laisser vide pour conserver le mot de passe enregistré';

  @override
  String get fieldDomain => 'Domaine';

  @override
  String get fieldAuthUser => 'Identifiant d’authentification (s’il diffère)';

  @override
  String get fieldOutboundProxy => 'Proxy sortant (facultatif)';

  @override
  String get fieldAdvanced => 'Avancé';

  @override
  String get fieldMediaEncryption => 'Chiffrement des médias';

  @override
  String get encryptionOff => 'Désactivé';

  @override
  String get encryptionIfOffered => 'SRTP si proposé';

  @override
  String get encryptionRequired => 'SRTP obligatoire';

  @override
  String get fieldRegInterval => 'Intervalle d’enregistrement (secondes)';

  @override
  String get fieldRegIntervalMin => 'Au moins 60';

  @override
  String get fieldCodecs => 'Codecs par ordre de préférence';

  @override
  String get fieldCodecsHint => 'Noms baresip, p. ex. G722/16000/1,PCMA,PCMU';

  @override
  String get fieldStun => 'Serveur STUN (facultatif)';

  @override
  String get checkUserDomain =>
      'Seulement la partie avant @ ; la partie après va dans Domaine';

  @override
  String get checkWithoutSip => 'Sans « sip: »';

  @override
  String get checkNoSpaces => 'Sans espaces';

  @override
  String problemNotRetried(String summary) {
    return '$summary (pas de nouvel essai)';
  }

  @override
  String problemNotRetriedAdvice(String advice) {
    return '$advice Sippier ne réessaie pas de lui-même, afin qu’un mauvais mot de passe ne puisse pas vous bloquer. Enregistrez le compte pour réessayer.';
  }

  @override
  String get problemLoginRejected => 'Connexion refusée';

  @override
  String get problemLoginRejectedAdvice =>
      'Comparez le nom d’utilisateur, l’identifiant d’authentification et le mot de passe avec les informations de votre fournisseur. Certains fournisseurs bloquent la connexion pendant quelques minutes après des échecs répétés : vérifiez donc avant de réessayer.';

  @override
  String get problemUnknownUser => 'Nom d’utilisateur inconnu';

  @override
  String get problemUnknownUserAdvice =>
      'Le fournisseur ne connaît pas ce nom d’utilisateur pour ce domaine. Vérifiez les deux.';

  @override
  String get problemIntervalTooShort =>
      'Intervalle d’enregistrement trop court';

  @override
  String get problemIntervalTooShortAdvice =>
      'Augmentez l’intervalle d’enregistrement sous Avancé.';

  @override
  String get problemNoAnswer => 'Le fournisseur ne répond pas';

  @override
  String get problemNoAnswerAdvice =>
      'Vérifiez le domaine et le proxy sortant. S’ils sont corrects, le fournisseur est peut-être en panne ; Sippier continue d’essayer.';

  @override
  String get problemNoNetwork => 'Pas de réseau';

  @override
  String get problemNoNetworkAdvice =>
      'Sippier s’enregistre à nouveau dès que le réseau revient.';

  @override
  String get problemServerNotFound => 'Serveur introuvable';

  @override
  String get problemServerNotFoundAdvice =>
      'Vérifiez le domaine et le proxy sortant.';

  @override
  String get problemFailed => 'Échec de l’enregistrement';

  @override
  String get problemFailedAdvice =>
      'La réponse du fournisseur figure ci-dessous.';

  @override
  String errorCoreStart(String error) {
    return 'Le cœur SIP n’a pas pu démarrer : $error';
  }

  @override
  String errorEndCallsFirst(String account) {
    return 'Terminez les appels sur $account avant de le modifier.';
  }

  @override
  String get errorMicrophone =>
      'Sippier a besoin d’accéder au microphone pour les appels.';

  @override
  String get callFailedBusy => 'Occupé';

  @override
  String callFailedNotFound(String reason) {
    return 'Numéro introuvable ($reason)';
  }

  @override
  String callFailedNotReachable(String reason) {
    return 'Injoignable pour le moment ($reason)';
  }

  @override
  String callFailedRejected(String reason) {
    return 'Le fournisseur a refusé l’appel ($reason). Si cette ligne est aussi configurée sur un autre appareil, p. ex. votre box ou routeur, le fournisseur n’en accepte peut-être qu’un seul.';
  }

  @override
  String callFailed(String reason) {
    return 'Échec de l’appel : $reason';
  }

  @override
  String get statusInCall => 'En communication';

  @override
  String get statusNoAccounts => 'Aucun compte';

  @override
  String statusRegisteredOne(String account) {
    return 'Enregistré : $account';
  }

  @override
  String statusRegisteredAll(int count) {
    return '$count comptes enregistrés';
  }

  @override
  String statusRegisteredSome(int registered, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: '$total comptes enregistrés',
      one: '1 compte enregistré',
    );
    return '$registered sur $_temp0';
  }

  @override
  String get trayOpen => 'Ouvrir Sippier';

  @override
  String get trayQuit => 'Quitter Sippier';
}
