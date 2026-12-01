import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_id.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'generated/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('id'),
  ];

  /// No description provided for @appName.
  ///
  /// In id, this message translates to:
  /// **'DompetIQ'**
  String get appName;

  /// No description provided for @appTagline.
  ///
  /// In id, this message translates to:
  /// **'Kelola keuangan lebih cerdas'**
  String get appTagline;

  /// No description provided for @navHome.
  ///
  /// In id, this message translates to:
  /// **'Beranda'**
  String get navHome;

  /// No description provided for @navTransactions.
  ///
  /// In id, this message translates to:
  /// **'Transaksi'**
  String get navTransactions;

  /// No description provided for @navBudget.
  ///
  /// In id, this message translates to:
  /// **'Anggaran'**
  String get navBudget;

  /// No description provided for @navProfile.
  ///
  /// In id, this message translates to:
  /// **'Profil'**
  String get navProfile;

  /// No description provided for @navTools.
  ///
  /// In id, this message translates to:
  /// **'Lainnya'**
  String get navTools;

  /// No description provided for @navSavings.
  ///
  /// In id, this message translates to:
  /// **'Tabungan'**
  String get navSavings;

  /// No description provided for @navCards.
  ///
  /// In id, this message translates to:
  /// **'Kartu'**
  String get navCards;

  /// No description provided for @navReport.
  ///
  /// In id, this message translates to:
  /// **'Laporan'**
  String get navReport;

  /// No description provided for @commonSave.
  ///
  /// In id, this message translates to:
  /// **'Simpan'**
  String get commonSave;

  /// No description provided for @commonCancel.
  ///
  /// In id, this message translates to:
  /// **'Batal'**
  String get commonCancel;

  /// No description provided for @commonDelete.
  ///
  /// In id, this message translates to:
  /// **'Hapus'**
  String get commonDelete;

  /// No description provided for @commonEdit.
  ///
  /// In id, this message translates to:
  /// **'Ubah'**
  String get commonEdit;

  /// No description provided for @commonAdd.
  ///
  /// In id, this message translates to:
  /// **'Tambah'**
  String get commonAdd;

  /// No description provided for @commonRetry.
  ///
  /// In id, this message translates to:
  /// **'Coba Lagi'**
  String get commonRetry;

  /// No description provided for @commonLoading.
  ///
  /// In id, this message translates to:
  /// **'Memuat...'**
  String get commonLoading;

  /// No description provided for @commonError.
  ///
  /// In id, this message translates to:
  /// **'Terjadi kesalahan'**
  String get commonError;

  /// No description provided for @commonBack.
  ///
  /// In id, this message translates to:
  /// **'Kembali'**
  String get commonBack;

  /// No description provided for @commonDone.
  ///
  /// In id, this message translates to:
  /// **'Selesai'**
  String get commonDone;

  /// No description provided for @commonClose.
  ///
  /// In id, this message translates to:
  /// **'Tutup'**
  String get commonClose;

  /// No description provided for @commonYes.
  ///
  /// In id, this message translates to:
  /// **'Ya'**
  String get commonYes;

  /// No description provided for @commonNo.
  ///
  /// In id, this message translates to:
  /// **'Tidak'**
  String get commonNo;

  /// No description provided for @commonOk.
  ///
  /// In id, this message translates to:
  /// **'OK'**
  String get commonOk;

  /// No description provided for @commonNext.
  ///
  /// In id, this message translates to:
  /// **'Lanjut'**
  String get commonNext;

  /// No description provided for @commonPrevious.
  ///
  /// In id, this message translates to:
  /// **'Sebelumnya'**
  String get commonPrevious;

  /// No description provided for @authLogin.
  ///
  /// In id, this message translates to:
  /// **'Masuk'**
  String get authLogin;

  /// No description provided for @authRegister.
  ///
  /// In id, this message translates to:
  /// **'Daftar'**
  String get authRegister;

  /// No description provided for @authUsername.
  ///
  /// In id, this message translates to:
  /// **'Username'**
  String get authUsername;

  /// No description provided for @authPassword.
  ///
  /// In id, this message translates to:
  /// **'Password'**
  String get authPassword;

  /// No description provided for @authEmail.
  ///
  /// In id, this message translates to:
  /// **'Email'**
  String get authEmail;

  /// No description provided for @authForgotPassword.
  ///
  /// In id, this message translates to:
  /// **'Lupa Password?'**
  String get authForgotPassword;

  /// No description provided for @authWelcome.
  ///
  /// In id, this message translates to:
  /// **'Selamat Datang'**
  String get authWelcome;

  /// No description provided for @authSignInToContinue.
  ///
  /// In id, this message translates to:
  /// **'Masuk untuk melanjutkan'**
  String get authSignInToContinue;

  /// No description provided for @authCreateAccount.
  ///
  /// In id, this message translates to:
  /// **'Buat Akun'**
  String get authCreateAccount;

  /// No description provided for @authAlreadyHaveAccount.
  ///
  /// In id, this message translates to:
  /// **'Sudah punya akun? Masuk'**
  String get authAlreadyHaveAccount;

  /// No description provided for @authDontHaveAccount.
  ///
  /// In id, this message translates to:
  /// **'Belum punya akun? Daftar'**
  String get authDontHaveAccount;

  /// No description provided for @authAllFieldsRequired.
  ///
  /// In id, this message translates to:
  /// **'Semua field wajib diisi'**
  String get authAllFieldsRequired;

  /// No description provided for @authInvalidEmail.
  ///
  /// In id, this message translates to:
  /// **'Format email tidak valid'**
  String get authInvalidEmail;

  /// No description provided for @authUsernameRules.
  ///
  /// In id, this message translates to:
  /// **'Username 3-15 karakter (huruf, angka, underscore)'**
  String get authUsernameRules;

  /// No description provided for @authPasswordMin.
  ///
  /// In id, this message translates to:
  /// **'Password minimal 6 karakter'**
  String get authPasswordMin;

  /// No description provided for @authPasswordsDontMatch.
  ///
  /// In id, this message translates to:
  /// **'Password tidak cocok'**
  String get authPasswordsDontMatch;

  /// No description provided for @transactionIncome.
  ///
  /// In id, this message translates to:
  /// **'Pemasukan'**
  String get transactionIncome;

  /// No description provided for @transactionSpending.
  ///
  /// In id, this message translates to:
  /// **'Pengeluaran'**
  String get transactionSpending;

  /// No description provided for @transactionAmount.
  ///
  /// In id, this message translates to:
  /// **'Nominal'**
  String get transactionAmount;

  /// No description provided for @transactionNote.
  ///
  /// In id, this message translates to:
  /// **'Catatan'**
  String get transactionNote;

  /// No description provided for @transactionCategory.
  ///
  /// In id, this message translates to:
  /// **'Kategori'**
  String get transactionCategory;

  /// No description provided for @transactionAccount.
  ///
  /// In id, this message translates to:
  /// **'Rekening'**
  String get transactionAccount;

  /// No description provided for @transactionDate.
  ///
  /// In id, this message translates to:
  /// **'Tanggal'**
  String get transactionDate;

  /// No description provided for @transactionAddIncome.
  ///
  /// In id, this message translates to:
  /// **'Tambah Pemasukan'**
  String get transactionAddIncome;

  /// No description provided for @transactionAddSpending.
  ///
  /// In id, this message translates to:
  /// **'Tambah Pengeluaran'**
  String get transactionAddSpending;

  /// No description provided for @transactionEdit.
  ///
  /// In id, this message translates to:
  /// **'Edit Transaksi'**
  String get transactionEdit;

  /// No description provided for @transactionDetail.
  ///
  /// In id, this message translates to:
  /// **'Detail Transaksi'**
  String get transactionDetail;

  /// No description provided for @transactionNoTransactions.
  ///
  /// In id, this message translates to:
  /// **'Belum ada transaksi'**
  String get transactionNoTransactions;

  /// No description provided for @transactionFilters.
  ///
  /// In id, this message translates to:
  /// **'Filter'**
  String get transactionFilters;

  /// No description provided for @transactionAll.
  ///
  /// In id, this message translates to:
  /// **'Semua'**
  String get transactionAll;

  /// No description provided for @transactionSearch.
  ///
  /// In id, this message translates to:
  /// **'Cari catatan atau nominal'**
  String get transactionSearch;

  /// No description provided for @transactionDelete.
  ///
  /// In id, this message translates to:
  /// **'Hapus transaksi'**
  String get transactionDelete;

  /// No description provided for @transactionOverBudget.
  ///
  /// In id, this message translates to:
  /// **'Melebihi anggaran'**
  String get transactionOverBudget;

  /// No description provided for @budgetTitle.
  ///
  /// In id, this message translates to:
  /// **'Anggaran'**
  String get budgetTitle;

  /// No description provided for @budgetAdd.
  ///
  /// In id, this message translates to:
  /// **'Tambah anggaran'**
  String get budgetAdd;

  /// No description provided for @budgetNoBudget.
  ///
  /// In id, this message translates to:
  /// **'Belum ada anggaran'**
  String get budgetNoBudget;

  /// No description provided for @budgetEmptyMessage.
  ///
  /// In id, this message translates to:
  /// **'Tambahkan alokasi untuk kategori pengeluaran'**
  String get budgetEmptyMessage;

  /// No description provided for @budgetAllocated.
  ///
  /// In id, this message translates to:
  /// **'Dialokasikan'**
  String get budgetAllocated;

  /// No description provided for @budgetSpent.
  ///
  /// In id, this message translates to:
  /// **'Terpakai'**
  String get budgetSpent;

  /// No description provided for @budgetRemaining.
  ///
  /// In id, this message translates to:
  /// **'Sisa'**
  String get budgetRemaining;

  /// No description provided for @budgetOverBudget.
  ///
  /// In id, this message translates to:
  /// **'Melebihi anggaran'**
  String get budgetOverBudget;

  /// No description provided for @budgetMonthly.
  ///
  /// In id, this message translates to:
  /// **'Bulanan'**
  String get budgetMonthly;

  /// No description provided for @budgetWeekly.
  ///
  /// In id, this message translates to:
  /// **'Mingguan'**
  String get budgetWeekly;

  /// No description provided for @budgetAllocation.
  ///
  /// In id, this message translates to:
  /// **'Alokasi'**
  String get budgetAllocation;

  /// No description provided for @budgetCategory.
  ///
  /// In id, this message translates to:
  /// **'Kategori'**
  String get budgetCategory;

  /// No description provided for @budgetDelete.
  ///
  /// In id, this message translates to:
  /// **'Hapus anggaran?'**
  String get budgetDelete;

  /// No description provided for @savingsTitle.
  ///
  /// In id, this message translates to:
  /// **'Target Tabungan'**
  String get savingsTitle;

  /// No description provided for @savingsAddGoal.
  ///
  /// In id, this message translates to:
  /// **'Tambah target'**
  String get savingsAddGoal;

  /// No description provided for @savingsNoGoal.
  ///
  /// In id, this message translates to:
  /// **'Belum ada target tabungan'**
  String get savingsNoGoal;

  /// No description provided for @savingsCreateTarget.
  ///
  /// In id, this message translates to:
  /// **'Tap + untuk membuat target'**
  String get savingsCreateTarget;

  /// No description provided for @savingsReached.
  ///
  /// In id, this message translates to:
  /// **'Tercapai'**
  String get savingsReached;

  /// No description provided for @savingsTarget.
  ///
  /// In id, this message translates to:
  /// **'Target'**
  String get savingsTarget;

  /// No description provided for @savingsSaved.
  ///
  /// In id, this message translates to:
  /// **'Terkumpul'**
  String get savingsSaved;

  /// No description provided for @savingsDeadline.
  ///
  /// In id, this message translates to:
  /// **'Batas waktu'**
  String get savingsDeadline;

  /// No description provided for @savingsAddMoney.
  ///
  /// In id, this message translates to:
  /// **'Tambah uang'**
  String get savingsAddMoney;

  /// No description provided for @savingsHistory.
  ///
  /// In id, this message translates to:
  /// **'Riwayat'**
  String get savingsHistory;

  /// No description provided for @savingsEditGoal.
  ///
  /// In id, this message translates to:
  /// **'Edit target'**
  String get savingsEditGoal;

  /// No description provided for @savingsDeleteGoal.
  ///
  /// In id, this message translates to:
  /// **'Hapus target?'**
  String get savingsDeleteGoal;

  /// No description provided for @savingsNewGoal.
  ///
  /// In id, this message translates to:
  /// **'Target tabungan baru'**
  String get savingsNewGoal;

  /// No description provided for @savingsEditSavingsGoal.
  ///
  /// In id, this message translates to:
  /// **'Edit target tabungan'**
  String get savingsEditSavingsGoal;

  /// No description provided for @cardsTitle.
  ///
  /// In id, this message translates to:
  /// **'Kartu'**
  String get cardsTitle;

  /// No description provided for @cardsAddCard.
  ///
  /// In id, this message translates to:
  /// **'Tambah kartu'**
  String get cardsAddCard;

  /// No description provided for @cardsNoCards.
  ///
  /// In id, this message translates to:
  /// **'Belum ada kartu'**
  String get cardsNoCards;

  /// No description provided for @cardsActive.
  ///
  /// In id, this message translates to:
  /// **'Aktif'**
  String get cardsActive;

  /// No description provided for @cardsInactive.
  ///
  /// In id, this message translates to:
  /// **'Nonaktif'**
  String get cardsInactive;

  /// No description provided for @cardsPrimary.
  ///
  /// In id, this message translates to:
  /// **'Utama'**
  String get cardsPrimary;

  /// No description provided for @cardsCloseCard.
  ///
  /// In id, this message translates to:
  /// **'Tutup kartu'**
  String get cardsCloseCard;

  /// No description provided for @cardsShowDetails.
  ///
  /// In id, this message translates to:
  /// **'Lihat detail'**
  String get cardsShowDetails;

  /// No description provided for @settingsTitle.
  ///
  /// In id, this message translates to:
  /// **'Pengaturan'**
  String get settingsTitle;

  /// No description provided for @settingsAppearance.
  ///
  /// In id, this message translates to:
  /// **'Tampilan'**
  String get settingsAppearance;

  /// No description provided for @settingsSystem.
  ///
  /// In id, this message translates to:
  /// **'Sistem'**
  String get settingsSystem;

  /// No description provided for @settingsLight.
  ///
  /// In id, this message translates to:
  /// **'Terang'**
  String get settingsLight;

  /// No description provided for @settingsDark.
  ///
  /// In id, this message translates to:
  /// **'Gelap'**
  String get settingsDark;

  /// No description provided for @settingsSecurity.
  ///
  /// In id, this message translates to:
  /// **'Keamanan'**
  String get settingsSecurity;

  /// No description provided for @settingsBiometric.
  ///
  /// In id, this message translates to:
  /// **'Kunci biometrik'**
  String get settingsBiometric;

  /// No description provided for @settingsChangePassword.
  ///
  /// In id, this message translates to:
  /// **'Ubah Password'**
  String get settingsChangePassword;

  /// No description provided for @settingsChangePin.
  ///
  /// In id, this message translates to:
  /// **'Ubah PIN'**
  String get settingsChangePin;

  /// No description provided for @settingsNotifications.
  ///
  /// In id, this message translates to:
  /// **'Notifikasi'**
  String get settingsNotifications;

  /// No description provided for @settingsResetData.
  ///
  /// In id, this message translates to:
  /// **'Reset Data'**
  String get settingsResetData;

  /// No description provided for @settingsDeleteAccount.
  ///
  /// In id, this message translates to:
  /// **'Hapus Akun'**
  String get settingsDeleteAccount;

  /// No description provided for @settingsAbout.
  ///
  /// In id, this message translates to:
  /// **'Tentang'**
  String get settingsAbout;

  /// No description provided for @settingsCheckUpdates.
  ///
  /// In id, this message translates to:
  /// **'Cek pembaruan'**
  String get settingsCheckUpdates;

  /// No description provided for @settingsVersion.
  ///
  /// In id, this message translates to:
  /// **'Versi'**
  String get settingsVersion;

  /// No description provided for @toolsTitle.
  ///
  /// In id, this message translates to:
  /// **'Fitur Lainnya'**
  String get toolsTitle;

  /// No description provided for @toolsTransactions.
  ///
  /// In id, this message translates to:
  /// **'Transaksi'**
  String get toolsTransactions;

  /// No description provided for @toolsCards.
  ///
  /// In id, this message translates to:
  /// **'Kartu'**
  String get toolsCards;

  /// No description provided for @toolsBudget.
  ///
  /// In id, this message translates to:
  /// **'Anggaran'**
  String get toolsBudget;

  /// No description provided for @toolsSavings.
  ///
  /// In id, this message translates to:
  /// **'Tabungan'**
  String get toolsSavings;

  /// No description provided for @toolsBalanceTransfer.
  ///
  /// In id, this message translates to:
  /// **'Transfer Saldo'**
  String get toolsBalanceTransfer;

  /// No description provided for @toolsReport.
  ///
  /// In id, this message translates to:
  /// **'Laporan Bulanan'**
  String get toolsReport;

  /// No description provided for @toolsProfile.
  ///
  /// In id, this message translates to:
  /// **'Profil'**
  String get toolsProfile;

  /// No description provided for @toolsSettings.
  ///
  /// In id, this message translates to:
  /// **'Pengaturan'**
  String get toolsSettings;

  /// No description provided for @reportTitle.
  ///
  /// In id, this message translates to:
  /// **'Laporan Bulanan'**
  String get reportTitle;

  /// No description provided for @reportIncome.
  ///
  /// In id, this message translates to:
  /// **'Pemasukan'**
  String get reportIncome;

  /// No description provided for @reportSpending.
  ///
  /// In id, this message translates to:
  /// **'Pengeluaran'**
  String get reportSpending;

  /// No description provided for @reportNet.
  ///
  /// In id, this message translates to:
  /// **'Bersih'**
  String get reportNet;

  /// No description provided for @reportNoData.
  ///
  /// In id, this message translates to:
  /// **'Tidak ada data'**
  String get reportNoData;

  /// No description provided for @profileTitle.
  ///
  /// In id, this message translates to:
  /// **'Profil'**
  String get profileTitle;

  /// No description provided for @profileEdit.
  ///
  /// In id, this message translates to:
  /// **'Edit Profil'**
  String get profileEdit;

  /// No description provided for @profileLogout.
  ///
  /// In id, this message translates to:
  /// **'Keluar'**
  String get profileLogout;

  /// No description provided for @homeAvailableBalance.
  ///
  /// In id, this message translates to:
  /// **'Saldo Tersedia'**
  String get homeAvailableBalance;

  /// No description provided for @homeSavedInSavings.
  ///
  /// In id, this message translates to:
  /// **'Tersimpan di Tabungan'**
  String get homeSavedInSavings;

  /// No description provided for @homeTotal.
  ///
  /// In id, this message translates to:
  /// **'total'**
  String get homeTotal;

  /// No description provided for @homeIncome.
  ///
  /// In id, this message translates to:
  /// **'Pemasukan'**
  String get homeIncome;

  /// No description provided for @homeSpending.
  ///
  /// In id, this message translates to:
  /// **'Pengeluaran'**
  String get homeSpending;

  /// No description provided for @homeProgress.
  ///
  /// In id, this message translates to:
  /// **'Progres'**
  String get homeProgress;

  /// No description provided for @homeTransaction.
  ///
  /// In id, this message translates to:
  /// **'Transaksi'**
  String get homeTransaction;

  /// No description provided for @homeNoTransactions.
  ///
  /// In id, this message translates to:
  /// **'Belum ada transaksi'**
  String get homeNoTransactions;

  /// No description provided for @balanceTransferTitle.
  ///
  /// In id, this message translates to:
  /// **'Transfer Saldo'**
  String get balanceTransferTitle;

  /// No description provided for @balanceTransferFrom.
  ///
  /// In id, this message translates to:
  /// **'Dari'**
  String get balanceTransferFrom;

  /// No description provided for @balanceTransferTo.
  ///
  /// In id, this message translates to:
  /// **'Ke'**
  String get balanceTransferTo;

  /// No description provided for @balanceTransferAmount.
  ///
  /// In id, this message translates to:
  /// **'Nominal'**
  String get balanceTransferAmount;

  /// No description provided for @balanceTransferNote.
  ///
  /// In id, this message translates to:
  /// **'Catatan (opsional)'**
  String get balanceTransferNote;

  /// No description provided for @balanceTransferSubmit.
  ///
  /// In id, this message translates to:
  /// **'Transfer'**
  String get balanceTransferSubmit;

  /// No description provided for @balanceTransferChooseAccounts.
  ///
  /// In id, this message translates to:
  /// **'Pilih rekening asal dan tujuan'**
  String get balanceTransferChooseAccounts;

  /// No description provided for @balanceTransferDifferentAccounts.
  ///
  /// In id, this message translates to:
  /// **'Rekening harus berbeda'**
  String get balanceTransferDifferentAccounts;

  /// No description provided for @balanceTransferSuccess.
  ///
  /// In id, this message translates to:
  /// **'Transfer berhasil'**
  String get balanceTransferSuccess;

  /// No description provided for @errorInsufficientBalance.
  ///
  /// In id, this message translates to:
  /// **'Saldo tidak cukup'**
  String get errorInsufficientBalance;

  /// No description provided for @errorAccountUnavailable.
  ///
  /// In id, this message translates to:
  /// **'Rekening tidak tersedia'**
  String get errorAccountUnavailable;

  /// No description provided for @errorDifferentAccounts.
  ///
  /// In id, this message translates to:
  /// **'Rekening harus berbeda'**
  String get errorDifferentAccounts;

  /// No description provided for @errorInvalidTransfer.
  ///
  /// In id, this message translates to:
  /// **'Transfer tidak valid'**
  String get errorInvalidTransfer;

  /// No description provided for @errorServerConnection.
  ///
  /// In id, this message translates to:
  /// **'Gagal terhubung ke server'**
  String get errorServerConnection;

  /// No description provided for @privacyTitle.
  ///
  /// In id, this message translates to:
  /// **'Kebijakan Privasi'**
  String get privacyTitle;

  /// No description provided for @privacyDescription.
  ///
  /// In id, this message translates to:
  /// **'Kebijakan privasi DompetIQ. Aplikasi ini hanya simulasi dan tidak mengakses rekening bank asli.'**
  String get privacyDescription;

  /// No description provided for @privacyBackToHome.
  ///
  /// In id, this message translates to:
  /// **'Kembali ke beranda'**
  String get privacyBackToHome;

  /// No description provided for @privacyLastUpdated.
  ///
  /// In id, this message translates to:
  /// **'Terakhir diperbarui'**
  String get privacyLastUpdated;

  /// No description provided for @privacyLastUpdatedDate.
  ///
  /// In id, this message translates to:
  /// **'29 November 2026'**
  String get privacyLastUpdatedDate;

  /// No description provided for @privacySection1Title.
  ///
  /// In id, this message translates to:
  /// **'1. Tentang DompetIQ'**
  String get privacySection1Title;

  /// No description provided for @privacySection1Body.
  ///
  /// In id, this message translates to:
  /// **'DompetIQ adalah aplikasi pengelola keuangan pribadi yang dirancang sebagai alat bantu simulasi dan pencatatan. Aplikasi ini tidak terhubung ke rekening bank asli dan tidak melakukan transaksi finansial nyata.'**
  String get privacySection1Body;

  /// No description provided for @privacySection2Title.
  ///
  /// In id, this message translates to:
  /// **'2. Data yang Dikumpulkan'**
  String get privacySection2Title;

  /// No description provided for @privacySection2Body.
  ///
  /// In id, this message translates to:
  /// **'DompetIQ hanya menyimpan data yang Anda masukkan secara manual:'**
  String get privacySection2Body;

  /// No description provided for @privacySection2Item1.
  ///
  /// In id, this message translates to:
  /// **'Nama, email, dan username yang Anda daftarkan'**
  String get privacySection2Item1;

  /// No description provided for @privacySection2Item2.
  ///
  /// In id, this message translates to:
  /// **'Catatan transaksi, budget, dan target tabungan yang Anda buat'**
  String get privacySection2Item2;

  /// No description provided for @privacySection2Item3.
  ///
  /// In id, this message translates to:
  /// **'Preferensi aplikasi (tema, visibilitas saldo, dll.)'**
  String get privacySection2Item3;

  /// No description provided for @privacySection2Note.
  ///
  /// In id, this message translates to:
  /// **'Kami tidak mengakses, menyimpan, atau memproses nomor rekening bank, PIN, OTP, atau data finansial asli Anda.'**
  String get privacySection2Note;

  /// No description provided for @privacySection3Title.
  ///
  /// In id, this message translates to:
  /// **'3. Simulasi, Bukan Transaksi Nyata'**
  String get privacySection3Title;

  /// No description provided for @privacySection3Body.
  ///
  /// In id, this message translates to:
  /// **'Semua angka, saldo, dan transaksi di DompetIQ adalah simulasi. Aplikasi ini tidak terhubung ke sistem perbankan, payment gateway, atau lembaga keuangan manapun. Tidak ada uang sungguhan yang berpindah saat Anda menggunakan fitur transfer, tabungan, atau budget di aplikasi ini.'**
  String get privacySection3Body;

  /// No description provided for @privacySection4Title.
  ///
  /// In id, this message translates to:
  /// **'4. Penyimpanan Data'**
  String get privacySection4Title;

  /// No description provided for @privacySection4Body.
  ///
  /// In id, this message translates to:
  /// **'Data disimpan di server DompetIQ dengan autentikasi berbasis sesi. Kami tidak menjual atau membagikan data Anda ke pihak ketiga.'**
  String get privacySection4Body;

  /// No description provided for @privacySection5Title.
  ///
  /// In id, this message translates to:
  /// **'5. Keamanan'**
  String get privacySection5Title;

  /// No description provided for @privacySection5Body.
  ///
  /// In id, this message translates to:
  /// **'Kami menerapkan enkripsi dan autentikasi (termasuk PIN dan biometrik) untuk melindungi akun Anda. Namun, karena aplikasi ini bersifat simulasi, kami menyarankan Anda tidak menggunakan password yang sama dengan akun bank asli Anda.'**
  String get privacySection5Body;

  /// No description provided for @privacySection6Title.
  ///
  /// In id, this message translates to:
  /// **'6. Hak Anda'**
  String get privacySection6Title;

  /// No description provided for @privacySection6Body.
  ///
  /// In id, this message translates to:
  /// **'Anda dapat menghapus akun dan semua data Anda kapan saja melalui menu Settings > Delete Account.'**
  String get privacySection6Body;

  /// No description provided for @privacySection7Title.
  ///
  /// In id, this message translates to:
  /// **'7. Kontak'**
  String get privacySection7Title;

  /// No description provided for @privacySection7Body.
  ///
  /// In id, this message translates to:
  /// **'Jika ada pertanyaan tentang kebijakan privasi ini, hubungi kami melalui email yang tertera di halaman aplikasi.'**
  String get privacySection7Body;

  /// No description provided for @privacyCopyright.
  ///
  /// In id, this message translates to:
  /// **'© 2026 DompetIQ. Semua hak dilindungi.'**
  String get privacyCopyright;

  /// No description provided for @transactionTitle.
  ///
  /// In id, this message translates to:
  /// **'Transaksi'**
  String get transactionTitle;

  /// No description provided for @transactionReset.
  ///
  /// In id, this message translates to:
  /// **'Reset'**
  String get transactionReset;

  /// No description provided for @transactionAllAccounts.
  ///
  /// In id, this message translates to:
  /// **'Semua rekening'**
  String get transactionAllAccounts;

  /// No description provided for @transactionAllCategories.
  ///
  /// In id, this message translates to:
  /// **'Semua kategori'**
  String get transactionAllCategories;

  /// No description provided for @transactionAllDates.
  ///
  /// In id, this message translates to:
  /// **'Semua tanggal'**
  String get transactionAllDates;

  /// No description provided for @transactionAccountLabel.
  ///
  /// In id, this message translates to:
  /// **'Rekening'**
  String get transactionAccountLabel;

  /// No description provided for @transactionCategoryLabel.
  ///
  /// In id, this message translates to:
  /// **'Kategori'**
  String get transactionCategoryLabel;

  /// No description provided for @transactionDateLabel.
  ///
  /// In id, this message translates to:
  /// **'Tanggal'**
  String get transactionDateLabel;

  /// No description provided for @transactionClose.
  ///
  /// In id, this message translates to:
  /// **'Tutup'**
  String get transactionClose;

  /// No description provided for @transactionTransferToSavings.
  ///
  /// In id, this message translates to:
  /// **'Transfer ke Saving Goal'**
  String get transactionTransferToSavings;

  /// No description provided for @transactionSavingGoal.
  ///
  /// In id, this message translates to:
  /// **'Saving Goal'**
  String get transactionSavingGoal;

  /// No description provided for @transactionNominal.
  ///
  /// In id, this message translates to:
  /// **'Nominal'**
  String get transactionNominal;

  /// No description provided for @transactionDateLabel2.
  ///
  /// In id, this message translates to:
  /// **'Tanggal'**
  String get transactionDateLabel2;

  /// No description provided for @transactionCannotEdit.
  ///
  /// In id, this message translates to:
  /// **'Transfer Saving Goal tidak dapat diedit atau dihapus.'**
  String get transactionCannotEdit;

  /// No description provided for @notificationsNoNotifications.
  ///
  /// In id, this message translates to:
  /// **'Belum ada notifikasi'**
  String get notificationsNoNotifications;

  /// No description provided for @notificationsPinSetup.
  ///
  /// In id, this message translates to:
  /// **'Atur PIN keamanan'**
  String get notificationsPinSetup;

  /// No description provided for @notificationsPinReset.
  ///
  /// In id, this message translates to:
  /// **'PIN telah direset'**
  String get notificationsPinReset;

  /// No description provided for @notificationsProtectPin.
  ///
  /// In id, this message translates to:
  /// **'Lindungi akun dengan PIN.'**
  String get notificationsProtectPin;

  /// No description provided for @notificationsPinChanged.
  ///
  /// In id, this message translates to:
  /// **'PIN keamanan Anda telah diubah.'**
  String get notificationsPinChanged;

  /// No description provided for @notificationsRetry.
  ///
  /// In id, this message translates to:
  /// **'Coba Lagi'**
  String get notificationsRetry;

  /// No description provided for @drawerCards.
  ///
  /// In id, this message translates to:
  /// **'Kartu'**
  String get drawerCards;

  /// No description provided for @drawerSavingsGoals.
  ///
  /// In id, this message translates to:
  /// **'Target Tabungan'**
  String get drawerSavingsGoals;

  /// No description provided for @drawerProfileSettings.
  ///
  /// In id, this message translates to:
  /// **'Profil & Pengaturan'**
  String get drawerProfileSettings;

  /// No description provided for @drawerSignOut.
  ///
  /// In id, this message translates to:
  /// **'Keluar'**
  String get drawerSignOut;

  /// No description provided for @dialogDeleteTransactionTitle.
  ///
  /// In id, this message translates to:
  /// **'Hapus transaksi?'**
  String get dialogDeleteTransactionTitle;

  /// No description provided for @dialogDeleteTransactionBody.
  ///
  /// In id, this message translates to:
  /// **'Transaksi ini akan dihapus secara permanen.'**
  String get dialogDeleteTransactionBody;

  /// No description provided for @dialogDelete.
  ///
  /// In id, this message translates to:
  /// **'Hapus'**
  String get dialogDelete;

  /// No description provided for @dialogConfirmAction.
  ///
  /// In id, this message translates to:
  /// **'Apakah Anda yakin ingin {action}?'**
  String dialogConfirmAction(Object action);

  /// No description provided for @homeHideBalance.
  ///
  /// In id, this message translates to:
  /// **'Sembunyikan saldo'**
  String get homeHideBalance;

  /// No description provided for @homeShowBalance.
  ///
  /// In id, this message translates to:
  /// **'Tampilkan saldo'**
  String get homeShowBalance;

  /// No description provided for @homeToggleBalance.
  ///
  /// In id, this message translates to:
  /// **'Ubah visibilitas saldo'**
  String get homeToggleBalance;

  /// No description provided for @homeTransactionSection.
  ///
  /// In id, this message translates to:
  /// **'Transaksi'**
  String get homeTransactionSection;

  /// No description provided for @biometricLocked.
  ///
  /// In id, this message translates to:
  /// **'DompetIQ terkunci'**
  String get biometricLocked;

  /// No description provided for @biometricUnlockHint.
  ///
  /// In id, this message translates to:
  /// **'Buka dengan biometrik atau PIN perangkat.'**
  String get biometricUnlockHint;

  /// No description provided for @biometricUnlock.
  ///
  /// In id, this message translates to:
  /// **'Buka'**
  String get biometricUnlock;

  /// No description provided for @noAccountWithCard.
  ///
  /// In id, this message translates to:
  /// **'Tidak ada rekening dengan kartu'**
  String get noAccountWithCard;

  /// No description provided for @chooseAccountAndAmount.
  ///
  /// In id, this message translates to:
  /// **'Pilih rekening dan masukkan nominal'**
  String get chooseAccountAndAmount;

  /// No description provided for @addToGoal.
  ///
  /// In id, this message translates to:
  /// **'Tambah ke {goal}'**
  String addToGoal(Object goal);

  /// No description provided for @noTransactionsYet.
  ///
  /// In id, this message translates to:
  /// **'Belum ada transaksi'**
  String get noTransactionsYet;

  /// No description provided for @deleteLabel.
  ///
  /// In id, this message translates to:
  /// **'Hapus'**
  String get deleteLabel;

  /// No description provided for @homeNoActiveBudget.
  ///
  /// In id, this message translates to:
  /// **'Belum ada anggaran aktif'**
  String get homeNoActiveBudget;

  /// No description provided for @homeCreateMonthlyBudget.
  ///
  /// In id, this message translates to:
  /// **'Buat anggaran bulanan untuk melacak progres di sini.'**
  String get homeCreateMonthlyBudget;

  /// No description provided for @homeNoCardsYet.
  ///
  /// In id, this message translates to:
  /// **'Belum ada kartu'**
  String get homeNoCardsYet;

  /// No description provided for @homeAddCardToSeeBalance.
  ///
  /// In id, this message translates to:
  /// **'Tambahkan kartu untuk melihat saldo rekening di sini.'**
  String get homeAddCardToSeeBalance;

  /// No description provided for @homeNoSavingsGoalYet.
  ///
  /// In id, this message translates to:
  /// **'Belum ada target tabungan'**
  String get homeNoSavingsGoalYet;

  /// No description provided for @homeCreateSavingsGoal.
  ///
  /// In id, this message translates to:
  /// **'Buat target tabungan untuk melacak progres di sini.'**
  String get homeCreateSavingsGoal;

  /// No description provided for @homeInactive.
  ///
  /// In id, this message translates to:
  /// **'Nonaktif'**
  String get homeInactive;

  /// No description provided for @homeCard.
  ///
  /// In id, this message translates to:
  /// **'Kartu'**
  String get homeCard;

  /// No description provided for @homeGoal.
  ///
  /// In id, this message translates to:
  /// **'Target'**
  String get homeGoal;

  /// No description provided for @homeOfBudget.
  ///
  /// In id, this message translates to:
  /// **'% dari anggaran'**
  String get homeOfBudget;

  /// No description provided for @homeOfTarget.
  ///
  /// In id, this message translates to:
  /// **'% dari target'**
  String get homeOfTarget;

  /// No description provided for @homeOver.
  ///
  /// In id, this message translates to:
  /// **'Melebihi'**
  String get homeOver;

  /// No description provided for @homeBudget.
  ///
  /// In id, this message translates to:
  /// **'Anggaran'**
  String get homeBudget;

  /// No description provided for @homeAccount.
  ///
  /// In id, this message translates to:
  /// **'Rekening'**
  String get homeAccount;

  /// No description provided for @homeSavings.
  ///
  /// In id, this message translates to:
  /// **'Tabungan'**
  String get homeSavings;

  /// No description provided for @recentNoTransactions.
  ///
  /// In id, this message translates to:
  /// **'Belum ada transaksi'**
  String get recentNoTransactions;

  /// No description provided for @recentDelete.
  ///
  /// In id, this message translates to:
  /// **'Hapus'**
  String get recentDelete;

  /// No description provided for @cardVisualInactive.
  ///
  /// In id, this message translates to:
  /// **'Nonaktif'**
  String get cardVisualInactive;

  /// No description provided for @homeTransferToSavings.
  ///
  /// In id, this message translates to:
  /// **'Transfer ke Saving Goal'**
  String get homeTransferToSavings;

  /// No description provided for @homeSavingGoal.
  ///
  /// In id, this message translates to:
  /// **'Saving Goal'**
  String get homeSavingGoal;

  /// No description provided for @homeNominal.
  ///
  /// In id, this message translates to:
  /// **'Nominal'**
  String get homeNominal;

  /// No description provided for @homeDate.
  ///
  /// In id, this message translates to:
  /// **'Tanggal'**
  String get homeDate;

  /// No description provided for @homeCannotEditSavingsTransfer.
  ///
  /// In id, this message translates to:
  /// **'Transfer Saving Goal tidak dapat diedit atau dihapus.'**
  String get homeCannotEditSavingsTransfer;

  /// No description provided for @homeClose.
  ///
  /// In id, this message translates to:
  /// **'Tutup'**
  String get homeClose;

  /// No description provided for @mainUpdateAvailable.
  ///
  /// In id, this message translates to:
  /// **'Update tersedia'**
  String get mainUpdateAvailable;

  /// No description provided for @mainTryAgain.
  ///
  /// In id, this message translates to:
  /// **'Coba Lagi'**
  String get mainTryAgain;

  /// No description provided for @mainUpdate.
  ///
  /// In id, this message translates to:
  /// **'Perbarui'**
  String get mainUpdate;

  /// No description provided for @mainLater.
  ///
  /// In id, this message translates to:
  /// **'Nanti'**
  String get mainLater;

  /// No description provided for @toolsOtherFeature.
  ///
  /// In id, this message translates to:
  /// **'Fitur Lainnya'**
  String get toolsOtherFeature;

  /// No description provided for @editProfileTitle.
  ///
  /// In id, this message translates to:
  /// **'Edit Profil'**
  String get editProfileTitle;

  /// No description provided for @editProfileFullName.
  ///
  /// In id, this message translates to:
  /// **'Nama Lengkap'**
  String get editProfileFullName;

  /// No description provided for @editProfileGender.
  ///
  /// In id, this message translates to:
  /// **'Jenis Kelamin'**
  String get editProfileGender;

  /// No description provided for @editProfileBirthDate.
  ///
  /// In id, this message translates to:
  /// **'Tanggal Lahir'**
  String get editProfileBirthDate;

  /// No description provided for @editProfileEmail.
  ///
  /// In id, this message translates to:
  /// **'Email'**
  String get editProfileEmail;

  /// No description provided for @editProfileUsername.
  ///
  /// In id, this message translates to:
  /// **'Username'**
  String get editProfileUsername;

  /// No description provided for @editProfileMale.
  ///
  /// In id, this message translates to:
  /// **'Laki-laki'**
  String get editProfileMale;

  /// No description provided for @editProfileFemale.
  ///
  /// In id, this message translates to:
  /// **'Perempuan'**
  String get editProfileFemale;

  /// No description provided for @editProfileSave.
  ///
  /// In id, this message translates to:
  /// **'Simpan'**
  String get editProfileSave;

  /// No description provided for @editProfileEnterValidEmail.
  ///
  /// In id, this message translates to:
  /// **'Masukkan email yang valid'**
  String get editProfileEnterValidEmail;

  /// No description provided for @cardDetailBalance.
  ///
  /// In id, this message translates to:
  /// **'Saldo'**
  String get cardDetailBalance;

  /// No description provided for @cardDetailCardNumber.
  ///
  /// In id, this message translates to:
  /// **'Nomor Kartu'**
  String get cardDetailCardNumber;

  /// No description provided for @cardDetailStatus.
  ///
  /// In id, this message translates to:
  /// **'Status'**
  String get cardDetailStatus;

  /// No description provided for @cardDetailActive.
  ///
  /// In id, this message translates to:
  /// **'Aktif'**
  String get cardDetailActive;

  /// No description provided for @cardDetailInactive.
  ///
  /// In id, this message translates to:
  /// **'Nonaktif'**
  String get cardDetailInactive;

  /// No description provided for @cardDetailCloseCard.
  ///
  /// In id, this message translates to:
  /// **'Tutup kartu'**
  String get cardDetailCloseCard;

  /// No description provided for @cardDetailCloseCardQuestion.
  ///
  /// In id, this message translates to:
  /// **'Tutup kartu?'**
  String get cardDetailCloseCardQuestion;

  /// No description provided for @cardDetailCancel.
  ///
  /// In id, this message translates to:
  /// **'Batal'**
  String get cardDetailCancel;

  /// No description provided for @cardDetailRecentActivity.
  ///
  /// In id, this message translates to:
  /// **'Aktivitas terbaru'**
  String get cardDetailRecentActivity;

  /// No description provided for @cardDetailNoRecentActivity.
  ///
  /// In id, this message translates to:
  /// **'Tidak ada aktivitas terbaru'**
  String get cardDetailNoRecentActivity;

  /// No description provided for @cardDetailShowDetails.
  ///
  /// In id, this message translates to:
  /// **'Lihat detail'**
  String get cardDetailShowDetails;

  /// No description provided for @cardDetailDisable.
  ///
  /// In id, this message translates to:
  /// **'Nonaktifkan'**
  String get cardDetailDisable;

  /// No description provided for @cardDetailEnable.
  ///
  /// In id, this message translates to:
  /// **'Aktifkan'**
  String get cardDetailEnable;

  /// No description provided for @cardDetailSettings.
  ///
  /// In id, this message translates to:
  /// **'Pengaturan'**
  String get cardDetailSettings;

  /// No description provided for @pinVerifyTitle.
  ///
  /// In id, this message translates to:
  /// **'Verifikasi PIN'**
  String get pinVerifyTitle;

  /// No description provided for @pinVerifySubtitle.
  ///
  /// In id, this message translates to:
  /// **'Masukkan PIN 4 digit untuk melanjutkan'**
  String get pinVerifySubtitle;

  /// No description provided for @pinVerifyForgotPin.
  ///
  /// In id, this message translates to:
  /// **'Lupa PIN?'**
  String get pinVerifyForgotPin;

  /// No description provided for @pinVerifySessionExpired.
  ///
  /// In id, this message translates to:
  /// **'Sesi berakhir'**
  String get pinVerifySessionExpired;

  /// No description provided for @pinVerifyUnlock.
  ///
  /// In id, this message translates to:
  /// **'Buka'**
  String get pinVerifyUnlock;

  /// No description provided for @forgotPasswordTitle.
  ///
  /// In id, this message translates to:
  /// **'Lupa Password?'**
  String get forgotPasswordTitle;

  /// No description provided for @forgotPinTitle.
  ///
  /// In id, this message translates to:
  /// **'Lupa PIN?'**
  String get forgotPinTitle;

  /// No description provided for @forgotPasswordDesc.
  ///
  /// In id, this message translates to:
  /// **'Masukkan username atau email, kami akan mengirim link reset.'**
  String get forgotPasswordDesc;

  /// No description provided for @forgotPinDesc.
  ///
  /// In id, this message translates to:
  /// **'Masukkan username atau email, kami akan mengirim link pemulihan.'**
  String get forgotPinDesc;

  /// No description provided for @forgotPasswordSend.
  ///
  /// In id, this message translates to:
  /// **'Kirim Link Reset'**
  String get forgotPasswordSend;

  /// No description provided for @forgotPasswordBack.
  ///
  /// In id, this message translates to:
  /// **'Kembali'**
  String get forgotPasswordBack;

  /// No description provided for @forgotPasswordBackToLogin.
  ///
  /// In id, this message translates to:
  /// **'Kembali ke Login'**
  String get forgotPasswordBackToLogin;

  /// No description provided for @forgotPasswordCheckEmail.
  ///
  /// In id, this message translates to:
  /// **'Cek email Anda'**
  String get forgotPasswordCheckEmail;

  /// No description provided for @forgotPasswordSent.
  ///
  /// In id, this message translates to:
  /// **'Kami telah mengirim link reset password. Buka untuk membuat password baru. Link berlaku 15 menit.'**
  String get forgotPasswordSent;

  /// No description provided for @forgotPinSent.
  ///
  /// In id, this message translates to:
  /// **'Jika akun Anda memiliki PIN, link pemulihan telah dikirim ke email terdaftar. Link berlaku 15 menit.'**
  String get forgotPinSent;

  /// No description provided for @settingsLanguage.
  ///
  /// In id, this message translates to:
  /// **'Bahasa'**
  String get settingsLanguage;

  /// No description provided for @cardDetailMakePrimary.
  ///
  /// In id, this message translates to:
  /// **'Jadikan utama'**
  String get cardDetailMakePrimary;

  /// No description provided for @cardDetailMoveBalanceTo.
  ///
  /// In id, this message translates to:
  /// **'Pindahkan saldo ke'**
  String get cardDetailMoveBalanceTo;

  /// No description provided for @homeTransfer.
  ///
  /// In id, this message translates to:
  /// **'Transfer'**
  String get homeTransfer;

  /// No description provided for @transactionAdd.
  ///
  /// In id, this message translates to:
  /// **'Tambah Transaksi'**
  String get transactionAdd;

  /// No description provided for @categorySalary.
  ///
  /// In id, this message translates to:
  /// **'Gaji'**
  String get categorySalary;

  /// No description provided for @categoryBusiness.
  ///
  /// In id, this message translates to:
  /// **'Bisnis'**
  String get categoryBusiness;

  /// No description provided for @categoryInvestment.
  ///
  /// In id, this message translates to:
  /// **'Investasi'**
  String get categoryInvestment;

  /// No description provided for @categoryOtherIncome.
  ///
  /// In id, this message translates to:
  /// **'Pemasukan Lain'**
  String get categoryOtherIncome;

  /// No description provided for @categoryFood.
  ///
  /// In id, this message translates to:
  /// **'Makanan'**
  String get categoryFood;

  /// No description provided for @categoryShop.
  ///
  /// In id, this message translates to:
  /// **'Belanja'**
  String get categoryShop;

  /// No description provided for @categoryTravel.
  ///
  /// In id, this message translates to:
  /// **'Perjalanan'**
  String get categoryTravel;

  /// No description provided for @categoryEducation.
  ///
  /// In id, this message translates to:
  /// **'Pendidikan'**
  String get categoryEducation;

  /// No description provided for @categoryEmergency.
  ///
  /// In id, this message translates to:
  /// **'Darurat'**
  String get categoryEmergency;

  /// No description provided for @categoryOtherSpending.
  ///
  /// In id, this message translates to:
  /// **'Pengeluaran Lain'**
  String get categoryOtherSpending;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'id'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'id':
      return AppLocalizationsId();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
