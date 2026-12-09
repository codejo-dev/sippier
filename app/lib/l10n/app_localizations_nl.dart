// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Dutch Flemish (`nl`).
class AppLocalizationsNl extends AppLocalizations {
  AppLocalizationsNl([String locale = 'nl']) : super(locale);

  @override
  String get navKeypad => 'Toetsenblok';

  @override
  String get navRecents => 'Recent';

  @override
  String get navAccounts => 'Accounts';

  @override
  String get navSettings => 'Instellingen';

  @override
  String get navAbout => 'Over';

  @override
  String get bannerBatteryRestricted =>
      'Batterijgebruik staat op ‘Beperkt’, dus Sippier kan op de achtergrond geen oproepen ontvangen. Zet het op ‘Geoptimaliseerd’ of ‘Onbeperkt’ onder ‘Batterijgebruik van app’.';

  @override
  String get bannerBatterySaverNeedsUnrestricted =>
      'De batterijbesparing heeft batterijgebruik ‘Onbeperkt’ nodig. Anders stelt Android het wekken uit, verlopen registraties en worden oproepen gemist.';

  @override
  String get bannerLockScreen =>
      'Sta Sippier toe om inkomende oproepen op het vergrendelscherm te tonen.';

  @override
  String bannerUpdateAvailable(String version) {
    return 'Sippier $version is beschikbaar.';
  }

  @override
  String bannerUpdateInstalling(String version) {
    return 'Sippier $version wordt gedownload… Het start opnieuw zodra het is geïnstalleerd.';
  }

  @override
  String bannerUpdateFailed(String version) {
    return 'Sippier $version kon niet worden geïnstalleerd.';
  }

  @override
  String get buttonChange => 'Wijzigen';

  @override
  String get buttonKeepAwakeInstead => 'Liever wakker houden';

  @override
  String get buttonAllow => 'Toestaan';

  @override
  String get buttonCancel => 'Annuleren';

  @override
  String get buttonSave => 'Opslaan';

  @override
  String get buttonExport => 'Exporteren';

  @override
  String get buttonImport => 'Importeren';

  @override
  String get buttonLater => 'Later';

  @override
  String get buttonInstall => 'Installeren';

  @override
  String get buttonWhatsNew => 'Wat is er nieuw';

  @override
  String get buttonTryAgain => 'Opnieuw proberen';

  @override
  String get headerGeneral => 'Algemeen';

  @override
  String get language => 'Taal';

  @override
  String languageSystem(String language) {
    return 'Systeemstandaard ($language)';
  }

  @override
  String get languageName => 'Nederlands';

  @override
  String get launchAtLogin => 'Openen bij inloggen';

  @override
  String get launchAtLoginMenuBar =>
      'Start in de menubalk, klaar voor oproepen';

  @override
  String get launchAtLoginTray =>
      'Start in het systeemvak, klaar voor oproepen';

  @override
  String get checkForUpdates => 'Zoeken naar updates';

  @override
  String get checkForUpdatesHint =>
      'Zoekt bij elke start op GitHub naar een nieuwere versie';

  @override
  String get headerAudio => 'Audio';

  @override
  String get ringtone => 'Beltoon';

  @override
  String get ringtoneAndroidHint =>
      'In te stellen in de meldingsinstellingen van Android';

  @override
  String get headerBackgroundCalls => 'Oproepen op de achtergrond';

  @override
  String get keepPhoneAwake => 'Telefoon wakker houden';

  @override
  String get keepPhoneAwakeOn =>
      'Het betrouwbaarst voor inkomende oproepen, maar de telefoon slaapt nooit zolang Sippier draait.';

  @override
  String get keepPhoneAwakeOff =>
      'Batterijbesparing: Sippier wekt de telefoon kort voor elke vernieuwing van de registratie. Vereist batterijgebruik ‘Onbeperkt’. Bij sommige providers en netwerken kunnen toch oproepen worden gemist.';

  @override
  String batterySaverWakeUps(String intervals) {
    return 'De batterijbesparing wekt hem elke $intervals.';
  }

  @override
  String batterySaverWakeUp(String interval, String account) {
    return '$interval voor $account';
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
  String get headerDiagnostics => 'Diagnose';

  @override
  String get sipTrace => 'SIP-trace';

  @override
  String get sipTraceHint =>
      'Schrijft elk SIP-bericht naar het logbestand. Bevat je nummer en authenticatiehashes, nooit wachtwoorden.';

  @override
  String get log => 'Log';

  @override
  String get logPathCopied => 'Pad van logbestand gekopieerd';

  @override
  String get copyLogPath => 'Pad van logbestand kopiëren';

  @override
  String get licences => 'Opensourcelicenties';

  @override
  String licenceCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count licenties',
      one: '1 licentie',
    );
    return '$_temp0';
  }

  @override
  String get aboutSippier => 'Over Sippier';

  @override
  String get aboutSippierHint => 'Versie, auteur, website en licenties';

  @override
  String aboutVersion(String version) {
    return 'Versie $version';
  }

  @override
  String get aboutTagline => 'Een eenvoudige opensource-SIP-telefoon.';

  @override
  String get aboutAuthor => 'Auteur';

  @override
  String get aboutWebsite => 'Website';

  @override
  String get aboutLicence => 'Licentie';

  @override
  String get aboutDisclaimer => 'Disclaimer';

  @override
  String get aboutDisclaimerText =>
      'Sippier wordt geleverd zoals het is, zonder garantie, en voor zover de wet het toestaat zijn codejo en de bijdragers niet aansprakelijk voor schade door het gebruik ervan (Apache License 2.0, secties 7 en 8).\n\nJe bent zelf verantwoordelijk voor de oproepen met je accounts en voor wat je provider daarvoor rekent, ook voor oproepen per ongeluk of door een fout in Sippier.\n\nVertrouw voor noodoproepen niet op Sippier. Of een oproep naar een alarmnummer doorkomt en welke locatie de hulpdienst ziet, hangt af van je provider en netwerk, en zonder registratie werkt het helemaal niet.\n\nInkomende oproepen kunnen worden gemist, bijvoorbeeld als het apparaat slaapt of offline is, of als Sippier niet draait.';

  @override
  String get termsTitle => 'Voordat je begint';

  @override
  String get termsIntro =>
      'Lees deze voorwaarden en accepteer ze om Sippier te gebruiken.';

  @override
  String get termsReadLicence => 'Licentie lezen';

  @override
  String get termsAccept => 'Accepteren';

  @override
  String get termsQuit => 'Afsluiten';

  @override
  String get addAccount => 'Account toevoegen';

  @override
  String get editAccount => 'Account bewerken';

  @override
  String get removeAccount => 'Account verwijderen';

  @override
  String get accountsEmpty =>
      'Sippier werkt met elke SIP-provider. Voeg de accountgegevens van je provider toe.';

  @override
  String get accountsExport => 'Accounts exporteren';

  @override
  String get accountsImport => 'Accounts importeren';

  @override
  String get accountsFileType => 'Sippier-accounts';

  @override
  String get accountsExportTitle => 'Exporteren met wachtwoorden?';

  @override
  String get accountsExportWarning =>
      'Het bestand bevat de wachtwoorden van je accounts, onversleuteld. Wie het in handen krijgt, kan je lijnen gebruiken. Bewaar het op een veilige plek en verwijder het zodra je het niet meer nodig hebt.';

  @override
  String accountsExported(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count accounts geëxporteerd',
      one: '1 account geëxporteerd',
    );
    return '$_temp0';
  }

  @override
  String get fileWriteFailed => 'Kan het bestand niet schrijven.';

  @override
  String accountsImportTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count accounts importeren?',
      one: '1 account importeren?',
    );
    return '$_temp0';
  }

  @override
  String get accountsImportReplaces =>
      'Een account met hetzelfde adres als een bestaand account vervangt dat, inclusief wachtwoord.';

  @override
  String accountsImported(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count accounts geïmporteerd',
      one: '1 account geïmporteerd',
    );
    return '$_temp0';
  }

  @override
  String get accountsImportInvalid => 'Dat is geen accountbestand van Sippier.';

  @override
  String get accountsImportNewer =>
      'Dat bestand komt van een nieuwere versie van Sippier. Werk Sippier bij om het te importeren.';

  @override
  String removeAccountQuestion(String account) {
    return '$account verwijderen?';
  }

  @override
  String get removeAccountExplanation =>
      'Het account en het opgeslagen wachtwoord worden van dit apparaat verwijderd.';

  @override
  String get buttonRemove => 'Verwijderen';

  @override
  String get regOff => 'Uit';

  @override
  String get regIdle => 'Niet geregistreerd';

  @override
  String get regRegistering => 'Registreren…';

  @override
  String get regRegistered => 'Geregistreerd';

  @override
  String regFailed(String reason) {
    return 'Mislukt: $reason';
  }

  @override
  String get recentsClear => 'Geschiedenis wissen';

  @override
  String get recentsEmpty => 'Nog geen oproepen.';

  @override
  String get callBack => 'Terugbellen';

  @override
  String get recentsClearQuestion => 'Oproepgeschiedenis wissen?';

  @override
  String get buttonClear => 'Wissen';

  @override
  String get callMissed => 'Gemist';

  @override
  String get callIncoming => 'Inkomend';

  @override
  String get callOutgoing => 'Uitgaand';

  @override
  String get dialerNoAccount => 'Voeg een SIP-account toe om te bellen.';

  @override
  String get dialerNumberHint => 'Nummer';

  @override
  String get dialerDelete => 'Wissen';

  @override
  String get dialerCall => 'Bellen';

  @override
  String callVia(String account) {
    return 'via $account';
  }

  @override
  String get callHideKeypad => 'Toetsenblok verbergen';

  @override
  String get callMute => 'Dempen';

  @override
  String get callKeypad => 'Toetsenblok';

  @override
  String get callSpeaker => 'Luidspreker';

  @override
  String get callHold => 'Wacht';

  @override
  String get callResume => 'Hervatten';

  @override
  String get callEnd => 'Ophangen';

  @override
  String get callDecline => 'Weigeren';

  @override
  String get callAnswer => 'Opnemen';

  @override
  String get callAnswerAndHold =>
      'Opnemen en de huidige oproep in de wacht zetten';

  @override
  String get callActive => 'Actief';

  @override
  String get callOnHold => 'In de wacht';

  @override
  String get callHeldByOtherSide => 'In de wacht gezet door de andere kant';

  @override
  String get callIncomingCall => 'Inkomende oproep';

  @override
  String get callCalling => 'Bellen…';

  @override
  String get callRinging => 'Gaat over…';

  @override
  String get callConnecting => 'Verbinden…';

  @override
  String get audioSystemDefault => 'Systeemstandaard';

  @override
  String audioSystemDefaultDevice(String device) {
    return 'Systeemstandaard ($device)';
  }

  @override
  String audioNotConnected(String device) {
    return '$device (niet verbonden)';
  }

  @override
  String get audioMicrophone => 'Microfoon';

  @override
  String get audioSpeaker => 'Luidspreker';

  @override
  String get audioRingingOn => 'Overgaan op';

  @override
  String get ringtoneAccountsOwn => 'Accounts kunnen een eigen beltoon hebben';

  @override
  String ringtoneDefault(String tone) {
    return 'Standaard ($tone)';
  }

  @override
  String get ringtoneChooseFile => 'Bestand kiezen…';

  @override
  String get ringtoneFileTypeSounds => 'Geluiden';

  @override
  String get ringtoneFileTypeWav => 'WAV-geluiden';

  @override
  String get ringtonePlay => 'Afspelen';

  @override
  String get ringtoneStop => 'Stoppen';

  @override
  String get ringtoneBubbles => 'Bubbels';

  @override
  String get ringtoneMarimba => 'Marimba';

  @override
  String get ringtoneGlass => 'Glas';

  @override
  String get ringtoneClassic => 'Klassiek';

  @override
  String providerSaid(String detail) {
    return 'Antwoord van de provider: $detail';
  }

  @override
  String get fieldRequired => 'Verplicht';

  @override
  String get fieldHostPort => 'Host of host:poort, zonder ‘sip:’';

  @override
  String get fieldName => 'Naam (optioneel)';

  @override
  String get fieldNameHint => 'bijv. Kantoorlijn';

  @override
  String get fieldUser => 'Gebruikersnaam of nummer';

  @override
  String get fieldPassword => 'Wachtwoord';

  @override
  String get fieldPasswordKeep =>
      'Leeg laten om het opgeslagen wachtwoord te houden';

  @override
  String get fieldDomain => 'Domein';

  @override
  String get fieldAuthUser => 'Authenticatienaam (indien anders)';

  @override
  String get fieldOutboundProxy => 'Uitgaande proxy (optioneel)';

  @override
  String get fieldAdvanced => 'Geavanceerd';

  @override
  String get fieldMediaEncryption => 'Mediaversleuteling';

  @override
  String get encryptionOff => 'Uit';

  @override
  String get encryptionIfOffered => 'SRTP indien aangeboden';

  @override
  String get encryptionRequired => 'SRTP verplicht';

  @override
  String get fieldRegInterval => 'Registratie-interval (seconden)';

  @override
  String get fieldRegIntervalMin => 'Minstens 60';

  @override
  String get fieldCodecs => 'Codecs in volgorde van voorkeur';

  @override
  String get fieldCodecsHint => 'baresip-namen, bijv. G722/16000/1,PCMA,PCMU';

  @override
  String get fieldStun => 'STUN-server (optioneel)';

  @override
  String get checkUserDomain =>
      'Alleen het deel vóór @; het deel erna hoort bij Domein';

  @override
  String get checkWithoutSip => 'Zonder ‘sip:’';

  @override
  String get checkNoSpaces => 'Geen spaties';

  @override
  String problemNotRetried(String summary) {
    return '$summary (niet opnieuw geprobeerd)';
  }

  @override
  String problemNotRetriedAdvice(String advice) {
    return '$advice Sippier probeert het niet uit zichzelf opnieuw, zodat een verkeerd wachtwoord je niet kan buitensluiten. Sla het account op om het opnieuw te proberen.';
  }

  @override
  String get problemLoginRejected => 'Aanmelding geweigerd';

  @override
  String get problemLoginRejectedAdvice =>
      'Vergelijk gebruikersnaam, authenticatienaam en wachtwoord met de gegevens van je provider. Sommige providers blokkeren de verbinding een paar minuten na herhaalde mislukte pogingen, dus controleer ze voordat je het opnieuw probeert.';

  @override
  String get problemUnknownUser => 'Onbekende gebruikersnaam';

  @override
  String get problemUnknownUserAdvice =>
      'De provider kent deze gebruikersnaam niet op dit domein. Controleer beide.';

  @override
  String get problemIntervalTooShort => 'Registratie-interval te kort';

  @override
  String get problemIntervalTooShortAdvice =>
      'Verhoog het registratie-interval onder Geavanceerd.';

  @override
  String get problemNoAnswer => 'Provider antwoordt niet';

  @override
  String get problemNoAnswerAdvice =>
      'Controleer domein en uitgaande proxy. Als die kloppen, is de provider misschien onbereikbaar; Sippier blijft het proberen.';

  @override
  String get problemNoNetwork => 'Geen netwerk';

  @override
  String get problemNoNetworkAdvice =>
      'Sippier registreert opnieuw zodra het netwerk terug is.';

  @override
  String get problemServerNotFound => 'Server niet gevonden';

  @override
  String get problemServerNotFoundAdvice =>
      'Controleer domein en uitgaande proxy.';

  @override
  String get problemFailed => 'Registratie mislukt';

  @override
  String get problemFailedAdvice =>
      'Het antwoord van de provider staat hieronder.';

  @override
  String errorCoreStart(String error) {
    return 'De SIP-kern kon niet starten: $error';
  }

  @override
  String errorEndCallsFirst(String account) {
    return 'Beëindig de oproepen op $account voordat je het bewerkt.';
  }

  @override
  String get errorMicrophone =>
      'Sippier heeft toegang tot de microfoon nodig om te bellen.';

  @override
  String get callFailedBusy => 'In gesprek';

  @override
  String callFailedNotFound(String reason) {
    return 'Nummer niet gevonden ($reason)';
  }

  @override
  String callFailedNotReachable(String reason) {
    return 'Nu niet bereikbaar ($reason)';
  }

  @override
  String callFailedRejected(String reason) {
    return 'De provider heeft de oproep geweigerd ($reason). Als deze lijn ook op een ander apparaat is ingesteld, bijv. je router, accepteert de provider misschien maar één ervan.';
  }

  @override
  String callFailed(String reason) {
    return 'Oproep mislukt: $reason';
  }

  @override
  String get statusInCall => 'In gesprek';

  @override
  String get statusNoAccounts => 'Geen accounts';

  @override
  String statusRegisteredOne(String account) {
    return 'Geregistreerd: $account';
  }

  @override
  String statusRegisteredAll(int count) {
    return '$count accounts geregistreerd';
  }

  @override
  String statusRegisteredSome(int registered, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: '$total accounts',
      one: '1 account',
    );
    return '$registered van $_temp0 geregistreerd';
  }

  @override
  String get trayOpen => 'Sippier openen';

  @override
  String get trayQuit => 'Sippier afsluiten';
}
