import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_th.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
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

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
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
    Locale('th')
  ];

  /// No description provided for @verifiedBadge.
  ///
  /// In en, this message translates to:
  /// **'Verified'**
  String get verifiedBadge;

  /// No description provided for @accountSection.
  ///
  /// In en, this message translates to:
  /// **'My Account'**
  String get accountSection;

  /// No description provided for @settingsSection.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settingsSection;

  /// No description provided for @helpSection.
  ///
  /// In en, this message translates to:
  /// **'Help'**
  String get helpSection;

  /// No description provided for @menuPersonalInfo.
  ///
  /// In en, this message translates to:
  /// **'Personal Info'**
  String get menuPersonalInfo;

  /// No description provided for @menuMyPolicies.
  ///
  /// In en, this message translates to:
  /// **'My Policies'**
  String get menuMyPolicies;

  /// No description provided for @menuPaymentHistory.
  ///
  /// In en, this message translates to:
  /// **'Payment History'**
  String get menuPaymentHistory;

  /// No description provided for @notifications.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get notifications;

  /// No description provided for @changePassword.
  ///
  /// In en, this message translates to:
  /// **'Change Password'**
  String get changePassword;

  /// No description provided for @setupPin.
  ///
  /// In en, this message translates to:
  /// **'Set up PIN'**
  String get setupPin;

  /// No description provided for @language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// No description provided for @darkMode.
  ///
  /// In en, this message translates to:
  /// **'Dark Mode'**
  String get darkMode;

  /// No description provided for @helpContactAgent.
  ///
  /// In en, this message translates to:
  /// **'Contact Agent'**
  String get helpContactAgent;

  /// No description provided for @helpFaq.
  ///
  /// In en, this message translates to:
  /// **'FAQ'**
  String get helpFaq;

  /// No description provided for @logout.
  ///
  /// In en, this message translates to:
  /// **'Log Out'**
  String get logout;

  /// No description provided for @logoutConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Log out?'**
  String get logoutConfirmTitle;

  /// No description provided for @logoutConfirmBody.
  ///
  /// In en, this message translates to:
  /// **'You will need to sign in again next time.'**
  String get logoutConfirmBody;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @comingSoon.
  ///
  /// In en, this message translates to:
  /// **'This feature is coming soon'**
  String get comingSoon;

  /// No description provided for @editProfileTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit Profile'**
  String get editProfileTitle;

  /// No description provided for @editProfileSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Update your personal details'**
  String get editProfileSubtitle;

  /// No description provided for @fullName.
  ///
  /// In en, this message translates to:
  /// **'Full name'**
  String get fullName;

  /// No description provided for @phone.
  ///
  /// In en, this message translates to:
  /// **'Phone number'**
  String get phone;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @saving.
  ///
  /// In en, this message translates to:
  /// **'Saving...'**
  String get saving;

  /// No description provided for @profileUpdated.
  ///
  /// In en, this message translates to:
  /// **'Profile updated successfully'**
  String get profileUpdated;

  /// No description provided for @nameRequired.
  ///
  /// In en, this message translates to:
  /// **'Please enter your name'**
  String get nameRequired;

  /// No description provided for @changePasswordSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Set a new password for your account'**
  String get changePasswordSubtitle;

  /// No description provided for @currentPassword.
  ///
  /// In en, this message translates to:
  /// **'Current password'**
  String get currentPassword;

  /// No description provided for @newPassword.
  ///
  /// In en, this message translates to:
  /// **'New password'**
  String get newPassword;

  /// No description provided for @confirmPassword.
  ///
  /// In en, this message translates to:
  /// **'Confirm new password'**
  String get confirmPassword;

  /// No description provided for @passwordMismatch.
  ///
  /// In en, this message translates to:
  /// **'New passwords do not match'**
  String get passwordMismatch;

  /// No description provided for @passwordTooShort.
  ///
  /// In en, this message translates to:
  /// **'Password must be at least 4 characters'**
  String get passwordTooShort;

  /// No description provided for @passwordChanged.
  ///
  /// In en, this message translates to:
  /// **'Password changed successfully'**
  String get passwordChanged;

  /// No description provided for @languageThai.
  ///
  /// In en, this message translates to:
  /// **'ไทย'**
  String get languageThai;

  /// No description provided for @languageEnglish.
  ///
  /// In en, this message translates to:
  /// **'EN'**
  String get languageEnglish;

  /// No description provided for @loginSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Sign in to manage your policies'**
  String get loginSubtitle;

  /// No description provided for @quickSignInTitle.
  ///
  /// In en, this message translates to:
  /// **'Quick sign in'**
  String get quickSignInTitle;

  /// No description provided for @scanFingerprint.
  ///
  /// In en, this message translates to:
  /// **'Scan fingerprint'**
  String get scanFingerprint;

  /// No description provided for @usePin.
  ///
  /// In en, this message translates to:
  /// **'Use PIN'**
  String get usePin;

  /// No description provided for @signInWithPassword.
  ///
  /// In en, this message translates to:
  /// **'Sign in with password'**
  String get signInWithPassword;

  /// No description provided for @usernameLabel.
  ///
  /// In en, this message translates to:
  /// **'Username'**
  String get usernameLabel;

  /// No description provided for @passwordLabel.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get passwordLabel;

  /// No description provided for @testAccountInfo.
  ///
  /// In en, this message translates to:
  /// **'Test account: username customer / password 1234'**
  String get testAccountInfo;

  /// No description provided for @demoUsernameOnly.
  ///
  /// In en, this message translates to:
  /// **'This demo only supports username sign in'**
  String get demoUsernameOnly;

  /// No description provided for @biometricAuthFailed.
  ///
  /// In en, this message translates to:
  /// **'Authentication failed'**
  String get biometricAuthFailed;

  /// No description provided for @signingIn.
  ///
  /// In en, this message translates to:
  /// **'Signing in...'**
  String get signingIn;

  /// No description provided for @signIn.
  ///
  /// In en, this message translates to:
  /// **'Sign in'**
  String get signIn;

  /// No description provided for @forgotPasswordLink.
  ///
  /// In en, this message translates to:
  /// **'Forgot password?'**
  String get forgotPasswordLink;

  /// No description provided for @orContinueWith.
  ///
  /// In en, this message translates to:
  /// **'Or continue with'**
  String get orContinueWith;

  /// No description provided for @continueWithGoogle.
  ///
  /// In en, this message translates to:
  /// **'Continue with Google'**
  String get continueWithGoogle;

  /// No description provided for @continueWithLine.
  ///
  /// In en, this message translates to:
  /// **'Continue with LINE'**
  String get continueWithLine;

  /// No description provided for @noAccountYet.
  ///
  /// In en, this message translates to:
  /// **'Don\'t have an account?'**
  String get noAccountYet;

  /// No description provided for @signUp.
  ///
  /// In en, this message translates to:
  /// **'Sign up'**
  String get signUp;

  /// No description provided for @appFooter.
  ///
  /// In en, this message translates to:
  /// **'Bangkok Life Assurance PCL · v1.0.0'**
  String get appFooter;

  /// No description provided for @registerSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Fill in your details to create a new account'**
  String get registerSubtitle;

  /// No description provided for @fullNameHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. John Smith'**
  String get fullNameHint;

  /// No description provided for @emailLabel.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get emailLabel;

  /// No description provided for @emailHint.
  ///
  /// In en, this message translates to:
  /// **'you@example.com'**
  String get emailHint;

  /// No description provided for @phoneHint.
  ///
  /// In en, this message translates to:
  /// **'08X-XXX-XXXX'**
  String get phoneHint;

  /// No description provided for @passwordHintMin8.
  ///
  /// In en, this message translates to:
  /// **'At least 8 characters'**
  String get passwordHintMin8;

  /// No description provided for @confirmPasswordLabel.
  ///
  /// In en, this message translates to:
  /// **'Confirm password'**
  String get confirmPasswordLabel;

  /// No description provided for @confirmPasswordHint.
  ///
  /// In en, this message translates to:
  /// **'Enter password again'**
  String get confirmPasswordHint;

  /// No description provided for @agreeToTerms.
  ///
  /// In en, this message translates to:
  /// **'I agree to '**
  String get agreeToTerms;

  /// No description provided for @termsAndPrivacy.
  ///
  /// In en, this message translates to:
  /// **'Terms & Privacy Policy'**
  String get termsAndPrivacy;

  /// No description provided for @creatingAccount.
  ///
  /// In en, this message translates to:
  /// **'Creating account...'**
  String get creatingAccount;

  /// No description provided for @createAccount.
  ///
  /// In en, this message translates to:
  /// **'Create account'**
  String get createAccount;

  /// No description provided for @registerValidationRequired.
  ///
  /// In en, this message translates to:
  /// **'Please fill in name, email and password'**
  String get registerValidationRequired;

  /// No description provided for @passwordMin8Required.
  ///
  /// In en, this message translates to:
  /// **'Password must be at least 8 characters'**
  String get passwordMin8Required;

  /// No description provided for @passwordConfirmMismatch.
  ///
  /// In en, this message translates to:
  /// **'Passwords do not match'**
  String get passwordConfirmMismatch;

  /// No description provided for @registerSuccess.
  ///
  /// In en, this message translates to:
  /// **'Registration successful! You can sign in now.'**
  String get registerSuccess;

  /// No description provided for @forgotPasswordTitle.
  ///
  /// In en, this message translates to:
  /// **'Forgot Password'**
  String get forgotPasswordTitle;

  /// No description provided for @forgotPasswordSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Enter your registered email and we\'ll send you a password reset link'**
  String get forgotPasswordSubtitle;

  /// No description provided for @pleaseEnterEmail.
  ///
  /// In en, this message translates to:
  /// **'Please enter your email'**
  String get pleaseEnterEmail;

  /// No description provided for @sending.
  ///
  /// In en, this message translates to:
  /// **'Sending...'**
  String get sending;

  /// No description provided for @sendResetLink.
  ///
  /// In en, this message translates to:
  /// **'Send reset link'**
  String get sendResetLink;

  /// No description provided for @backToSignIn.
  ///
  /// In en, this message translates to:
  /// **'Back to sign in'**
  String get backToSignIn;

  /// No description provided for @resetPasswordTitle.
  ///
  /// In en, this message translates to:
  /// **'Reset Password'**
  String get resetPasswordTitle;

  /// No description provided for @resetPasswordSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Create a new password for your account'**
  String get resetPasswordSubtitle;

  /// No description provided for @forAccountEmail.
  ///
  /// In en, this message translates to:
  /// **'For account {email}'**
  String forAccountEmail(String email);

  /// No description provided for @newPasswordLabel.
  ///
  /// In en, this message translates to:
  /// **'New password'**
  String get newPasswordLabel;

  /// No description provided for @confirmNewPasswordLabel.
  ///
  /// In en, this message translates to:
  /// **'Confirm new password'**
  String get confirmNewPasswordLabel;

  /// No description provided for @passwordHintHelper.
  ///
  /// In en, this message translates to:
  /// **'Use at least 8 characters, including letters and numbers'**
  String get passwordHintHelper;

  /// No description provided for @enterPinTitle.
  ///
  /// In en, this message translates to:
  /// **'Enter PIN'**
  String get enterPinTitle;

  /// No description provided for @enterPinSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Enter your 6-digit PIN to sign in'**
  String get enterPinSubtitle;

  /// No description provided for @confirmPinTitle.
  ///
  /// In en, this message translates to:
  /// **'Confirm PIN'**
  String get confirmPinTitle;

  /// No description provided for @confirmPinSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Enter your PIN again to confirm'**
  String get confirmPinSubtitle;

  /// No description provided for @testPinInfo.
  ///
  /// In en, this message translates to:
  /// **'Test PIN: 123456'**
  String get testPinInfo;

  /// No description provided for @incorrectPin.
  ///
  /// In en, this message translates to:
  /// **'Incorrect PIN'**
  String get incorrectPin;

  /// No description provided for @pinMismatch.
  ///
  /// In en, this message translates to:
  /// **'PINs don\'t match. Please try again.'**
  String get pinMismatch;

  /// No description provided for @pinSetupSuccess.
  ///
  /// In en, this message translates to:
  /// **'PIN set successfully'**
  String get pinSetupSuccess;

  /// No description provided for @helloGreeting.
  ///
  /// In en, this message translates to:
  /// **'Hello 👋'**
  String get helloGreeting;

  /// No description provided for @totalCoverageLabel.
  ///
  /// In en, this message translates to:
  /// **'Total Coverage'**
  String get totalCoverageLabel;

  /// No description provided for @activePoliciesLabel.
  ///
  /// In en, this message translates to:
  /// **'Active Policies'**
  String get activePoliciesLabel;

  /// No description provided for @activePoliciesMockValue.
  ///
  /// In en, this message translates to:
  /// **'2 policies'**
  String get activePoliciesMockValue;

  /// No description provided for @annualPremiumLabel.
  ///
  /// In en, this message translates to:
  /// **'Annual Premium'**
  String get annualPremiumLabel;

  /// No description provided for @premiumDueMock.
  ///
  /// In en, this message translates to:
  /// **'Premium due ฿50,000'**
  String get premiumDueMock;

  /// No description provided for @policyDueDateMock.
  ///
  /// In en, this message translates to:
  /// **'BLA Savings 10/5 · Jul 15, 2569'**
  String get policyDueDateMock;

  /// No description provided for @payShort.
  ///
  /// In en, this message translates to:
  /// **'Pay'**
  String get payShort;

  /// No description provided for @recentNotificationsLabel.
  ///
  /// In en, this message translates to:
  /// **'Recent Notifications'**
  String get recentNotificationsLabel;

  /// No description provided for @seeAllLabel.
  ///
  /// In en, this message translates to:
  /// **'See all'**
  String get seeAllLabel;

  /// No description provided for @payPremium.
  ///
  /// In en, this message translates to:
  /// **'Pay'**
  String get payPremium;

  /// No description provided for @fileClaim.
  ///
  /// In en, this message translates to:
  /// **'File Claim'**
  String get fileClaim;

  /// No description provided for @navPolicies.
  ///
  /// In en, this message translates to:
  /// **'Policies'**
  String get navPolicies;

  /// No description provided for @contactUs.
  ///
  /// In en, this message translates to:
  /// **'Contact'**
  String get contactUs;

  /// No description provided for @notifPremiumDueTitle.
  ///
  /// In en, this message translates to:
  /// **'Premium due soon'**
  String get notifPremiumDueTitle;

  /// No description provided for @notifPremiumDueSubtitleMock.
  ///
  /// In en, this message translates to:
  /// **'BLA Savings 10/5 · ฿50,000'**
  String get notifPremiumDueSubtitleMock;

  /// No description provided for @notifDaysLeftMock.
  ///
  /// In en, this message translates to:
  /// **'In 17 days'**
  String get notifDaysLeftMock;

  /// No description provided for @notifClaimApprovedTitle.
  ///
  /// In en, this message translates to:
  /// **'Claim approved'**
  String get notifClaimApprovedTitle;

  /// No description provided for @notifClaimApprovedSubtitleMock.
  ///
  /// In en, this message translates to:
  /// **'CLM-48213 · Medical expenses'**
  String get notifClaimApprovedSubtitleMock;

  /// No description provided for @notifDaysAgoMock.
  ///
  /// In en, this message translates to:
  /// **'2 days ago'**
  String get notifDaysAgoMock;

  /// No description provided for @notifPolicyActiveSubtitleMock.
  ///
  /// In en, this message translates to:
  /// **'BLA Whole Life Mankong 99'**
  String get notifPolicyActiveSubtitleMock;

  /// No description provided for @notifWeekAgoMock.
  ///
  /// In en, this message translates to:
  /// **'1 week ago'**
  String get notifWeekAgoMock;

  /// No description provided for @myPoliciesTitle.
  ///
  /// In en, this message translates to:
  /// **'My Policies'**
  String get myPoliciesTitle;

  /// No description provided for @totalPoliciesSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Total {total} policies'**
  String totalPoliciesSubtitle(int total);

  /// No description provided for @searchPolicyHint.
  ///
  /// In en, this message translates to:
  /// **'Search plan name or policy number'**
  String get searchPolicyHint;

  /// No description provided for @filterAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get filterAll;

  /// No description provided for @totalPremiumActiveLabel.
  ///
  /// In en, this message translates to:
  /// **'Total Premium (Active)'**
  String get totalPremiumActiveLabel;

  /// No description provided for @premiumPerYear.
  ///
  /// In en, this message translates to:
  /// **'฿{amount}/year'**
  String premiumPerYear(String amount);

  /// No description provided for @noPoliciesFound.
  ///
  /// In en, this message translates to:
  /// **'No matching policies found'**
  String get noPoliciesFound;

  /// No description provided for @retry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get retry;

  /// No description provided for @policyDetailsTitle.
  ///
  /// In en, this message translates to:
  /// **'Policy Details'**
  String get policyDetailsTitle;

  /// No description provided for @coverageAmountLabel.
  ///
  /// In en, this message translates to:
  /// **'Coverage Amount'**
  String get coverageAmountLabel;

  /// No description provided for @policyInfoSectionTitle.
  ///
  /// In en, this message translates to:
  /// **'Policy Information'**
  String get policyInfoSectionTitle;

  /// No description provided for @insuredLabel.
  ///
  /// In en, this message translates to:
  /// **'Insured'**
  String get insuredLabel;

  /// No description provided for @premiumLabel.
  ///
  /// In en, this message translates to:
  /// **'Premium'**
  String get premiumLabel;

  /// No description provided for @startDateLabel.
  ///
  /// In en, this message translates to:
  /// **'Start Date'**
  String get startDateLabel;

  /// No description provided for @endDateLabel.
  ///
  /// In en, this message translates to:
  /// **'End Date'**
  String get endDateLabel;

  /// No description provided for @startDateMock.
  ///
  /// In en, this message translates to:
  /// **'Jan 1, 2565'**
  String get startDateMock;

  /// No description provided for @endDateMock.
  ///
  /// In en, this message translates to:
  /// **'Jan 1, 2664'**
  String get endDateMock;

  /// No description provided for @paymentsPageTitle.
  ///
  /// In en, this message translates to:
  /// **'Payments'**
  String get paymentsPageTitle;

  /// No description provided for @paymentsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Pay premiums and view history'**
  String get paymentsSubtitle;

  /// No description provided for @paymentDueDaysMock.
  ///
  /// In en, this message translates to:
  /// **'Due in 17 days'**
  String get paymentDueDaysMock;

  /// No description provided for @mockPlanName.
  ///
  /// In en, this message translates to:
  /// **'BLA Savings 10/5'**
  String get mockPlanName;

  /// No description provided for @dueDateInfoMock.
  ///
  /// In en, this message translates to:
  /// **'Due Jul 15, 2569 · BLA-2569-0002'**
  String get dueDateInfoMock;

  /// No description provided for @payNowButton.
  ///
  /// In en, this message translates to:
  /// **'Pay Now'**
  String get payNowButton;

  /// No description provided for @paymentMethodsSection.
  ///
  /// In en, this message translates to:
  /// **'Payment Methods'**
  String get paymentMethodsSection;

  /// No description provided for @promptpayQrTitle.
  ///
  /// In en, this message translates to:
  /// **'PromptPay / QR'**
  String get promptpayQrTitle;

  /// No description provided for @bankTransferSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Bank account debit'**
  String get bankTransferSubtitle;

  /// No description provided for @defaultBadge.
  ///
  /// In en, this message translates to:
  /// **'Default'**
  String get defaultBadge;

  /// No description provided for @creditCardTitleMock.
  ///
  /// In en, this message translates to:
  /// **'Credit card ••6789'**
  String get creditCardTitleMock;

  /// No description provided for @addPaymentMethod.
  ///
  /// In en, this message translates to:
  /// **'Add payment method'**
  String get addPaymentMethod;

  /// No description provided for @paymentHistorySection.
  ///
  /// In en, this message translates to:
  /// **'Payment History'**
  String get paymentHistorySection;

  /// No description provided for @loadFailedPayments.
  ///
  /// In en, this message translates to:
  /// **'Failed to load history: {error}'**
  String loadFailedPayments(String error);

  /// No description provided for @claimsTitle.
  ///
  /// In en, this message translates to:
  /// **'Claims'**
  String get claimsTitle;

  /// No description provided for @claimsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'File and track claim status'**
  String get claimsSubtitle;

  /// No description provided for @totalClaimsLabel.
  ///
  /// In en, this message translates to:
  /// **'Total Claims'**
  String get totalClaimsLabel;

  /// No description provided for @claimsCountLabel.
  ///
  /// In en, this message translates to:
  /// **'{count} claims'**
  String claimsCountLabel(int count);

  /// No description provided for @approvedLabel.
  ///
  /// In en, this message translates to:
  /// **'Approved'**
  String get approvedLabel;

  /// No description provided for @fileNewClaimButton.
  ///
  /// In en, this message translates to:
  /// **'File New Claim'**
  String get fileNewClaimButton;

  /// No description provided for @claimHistorySection.
  ///
  /// In en, this message translates to:
  /// **'Claim History'**
  String get claimHistorySection;

  /// No description provided for @noClaimHistory.
  ///
  /// In en, this message translates to:
  /// **'No claim history yet'**
  String get noClaimHistory;

  /// No description provided for @loadFailedClaims.
  ///
  /// In en, this message translates to:
  /// **'Failed to load claims: {error}'**
  String loadFailedClaims(String error);

  /// No description provided for @claimAmountLabel.
  ///
  /// In en, this message translates to:
  /// **'Amount (Baht)'**
  String get claimAmountLabel;

  /// No description provided for @claimReasonLabel.
  ///
  /// In en, this message translates to:
  /// **'Reason / Details'**
  String get claimReasonLabel;

  /// No description provided for @claimReasonHint.
  ///
  /// In en, this message translates to:
  /// **'Describe the reason and details of your claim...'**
  String get claimReasonHint;

  /// No description provided for @filingInProgress.
  ///
  /// In en, this message translates to:
  /// **'Filing...'**
  String get filingInProgress;

  /// No description provided for @confirmFiling.
  ///
  /// In en, this message translates to:
  /// **'Confirm Filing'**
  String get confirmFiling;

  /// No description provided for @amountMustBePositive.
  ///
  /// In en, this message translates to:
  /// **'Please enter an amount greater than 0'**
  String get amountMustBePositive;

  /// No description provided for @filingFailed.
  ///
  /// In en, this message translates to:
  /// **'Filing failed: {error}'**
  String filingFailed(String error);

  /// No description provided for @claimFiledSuccess.
  ///
  /// In en, this message translates to:
  /// **'Claim filed successfully'**
  String get claimFiledSuccess;

  /// No description provided for @claimReferenceLabel.
  ///
  /// In en, this message translates to:
  /// **'Reference Number'**
  String get claimReferenceLabel;

  /// No description provided for @close.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get close;

  /// No description provided for @navHome.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get navHome;

  /// No description provided for @navProfile.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get navProfile;

  /// No description provided for @statusActive.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get statusActive;

  /// No description provided for @statusLapsed.
  ///
  /// In en, this message translates to:
  /// **'Lapsed'**
  String get statusLapsed;

  /// No description provided for @statusPending.
  ///
  /// In en, this message translates to:
  /// **'Pending'**
  String get statusPending;

  /// No description provided for @claimStatusSubmitted.
  ///
  /// In en, this message translates to:
  /// **'Submitted'**
  String get claimStatusSubmitted;

  /// No description provided for @claimStatusReviewing.
  ///
  /// In en, this message translates to:
  /// **'Reviewing'**
  String get claimStatusReviewing;

  /// No description provided for @claimStatusApproved.
  ///
  /// In en, this message translates to:
  /// **'Approved'**
  String get claimStatusApproved;

  /// No description provided for @claimStatusRejected.
  ///
  /// In en, this message translates to:
  /// **'Rejected'**
  String get claimStatusRejected;

  /// No description provided for @claimRequestLabel.
  ///
  /// In en, this message translates to:
  /// **'Claim Request'**
  String get claimRequestLabel;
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
      <String>['en', 'th'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'th':
      return AppLocalizationsTh();
  }

  throw FlutterError(
      'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
      'an issue with the localizations generation tool. Please file an issue '
      'on GitHub with a reproducible sample app and the gen-l10n configuration '
      'that was used.');
}
