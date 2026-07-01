// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get verifiedBadge => 'Verified';

  @override
  String get accountSection => 'My Account';

  @override
  String get settingsSection => 'Settings';

  @override
  String get helpSection => 'Help';

  @override
  String get menuPersonalInfo => 'Personal Info';

  @override
  String get menuMyPolicies => 'My Policies';

  @override
  String get menuPaymentHistory => 'Payment History';

  @override
  String get notifications => 'Notifications';

  @override
  String get changePassword => 'Change Password';

  @override
  String get setupPin => 'Set up PIN';

  @override
  String get language => 'Language';

  @override
  String get darkMode => 'Dark Mode';

  @override
  String get helpContactAgent => 'Contact Agent';

  @override
  String get helpFaq => 'FAQ';

  @override
  String get logout => 'Log Out';

  @override
  String get logoutConfirmTitle => 'Log out?';

  @override
  String get logoutConfirmBody => 'You will need to sign in again next time.';

  @override
  String get cancel => 'Cancel';

  @override
  String get comingSoon => 'This feature is coming soon';

  @override
  String get editProfileTitle => 'Edit Profile';

  @override
  String get editProfileSubtitle => 'Update your personal details';

  @override
  String get fullName => 'Full name';

  @override
  String get phone => 'Phone number';

  @override
  String get save => 'Save';

  @override
  String get saving => 'Saving...';

  @override
  String get profileUpdated => 'Profile updated successfully';

  @override
  String get nameRequired => 'Please enter your name';

  @override
  String get changePasswordSubtitle => 'Set a new password for your account';

  @override
  String get currentPassword => 'Current password';

  @override
  String get newPassword => 'New password';

  @override
  String get confirmPassword => 'Confirm new password';

  @override
  String get passwordMismatch => 'New passwords do not match';

  @override
  String get passwordTooShort => 'Password must be at least 4 characters';

  @override
  String get passwordChanged => 'Password changed successfully';

  @override
  String get languageThai => 'ไทย';

  @override
  String get languageEnglish => 'EN';

  @override
  String get loginSubtitle => 'Sign in to manage your policies';

  @override
  String get quickSignInTitle => 'Quick sign in';

  @override
  String get scanFingerprint => 'Scan fingerprint';

  @override
  String get usePin => 'Use PIN';

  @override
  String get signInWithPassword => 'Sign in with password';

  @override
  String get usernameLabel => 'Username';

  @override
  String get passwordLabel => 'Password';

  @override
  String get testAccountInfo =>
      'Test account: username customer / password 1234';

  @override
  String get demoUsernameOnly => 'This demo only supports username sign in';

  @override
  String get biometricAuthFailed => 'Authentication failed';

  @override
  String get signingIn => 'Signing in...';

  @override
  String get signIn => 'Sign in';

  @override
  String get forgotPasswordLink => 'Forgot password?';

  @override
  String get orContinueWith => 'Or continue with';

  @override
  String get continueWithGoogle => 'Continue with Google';

  @override
  String get continueWithLine => 'Continue with LINE';

  @override
  String get noAccountYet => 'Don\'t have an account?';

  @override
  String get signUp => 'Sign up';

  @override
  String get appFooter => 'Bangkok Life Assurance PCL · v1.0.0';

  @override
  String get registerSubtitle => 'Fill in your details to create a new account';

  @override
  String get fullNameHint => 'e.g. John Smith';

  @override
  String get emailLabel => 'Email';

  @override
  String get emailHint => 'you@example.com';

  @override
  String get phoneHint => '08X-XXX-XXXX';

  @override
  String get passwordHintMin8 => 'At least 8 characters';

  @override
  String get confirmPasswordLabel => 'Confirm password';

  @override
  String get confirmPasswordHint => 'Enter password again';

  @override
  String get agreeToTerms => 'I agree to ';

  @override
  String get termsAndPrivacy => 'Terms & Privacy Policy';

  @override
  String get creatingAccount => 'Creating account...';

  @override
  String get createAccount => 'Create account';

  @override
  String get registerValidationRequired =>
      'Please fill in name, email and password';

  @override
  String get passwordMin8Required => 'Password must be at least 8 characters';

  @override
  String get passwordConfirmMismatch => 'Passwords do not match';

  @override
  String get registerSuccess => 'Registration successful! You can sign in now.';

  @override
  String get forgotPasswordTitle => 'Forgot Password';

  @override
  String get forgotPasswordSubtitle =>
      'Enter your registered email and we\'ll send you a password reset link';

  @override
  String get pleaseEnterEmail => 'Please enter your email';

  @override
  String get sending => 'Sending...';

  @override
  String get sendResetLink => 'Send reset link';

  @override
  String get backToSignIn => 'Back to sign in';

  @override
  String get resetPasswordTitle => 'Reset Password';

  @override
  String get resetPasswordSubtitle => 'Create a new password for your account';

  @override
  String forAccountEmail(String email) {
    return 'For account $email';
  }

  @override
  String get newPasswordLabel => 'New password';

  @override
  String get confirmNewPasswordLabel => 'Confirm new password';

  @override
  String get passwordHintHelper =>
      'Use at least 8 characters, including letters and numbers';

  @override
  String get enterPinTitle => 'Enter PIN';

  @override
  String get enterPinSubtitle => 'Enter your 6-digit PIN to sign in';

  @override
  String get confirmPinTitle => 'Confirm PIN';

  @override
  String get confirmPinSubtitle => 'Enter your PIN again to confirm';

  @override
  String get testPinInfo => 'Test PIN: 123456';

  @override
  String get incorrectPin => 'Incorrect PIN';

  @override
  String get pinMismatch => 'PINs don\'t match. Please try again.';

  @override
  String get pinSetupSuccess => 'PIN set successfully';

  @override
  String get helloGreeting => 'Hello 👋';

  @override
  String get totalCoverageLabel => 'Total Coverage';

  @override
  String get activePoliciesLabel => 'Active Policies';

  @override
  String get activePoliciesMockValue => '2 policies';

  @override
  String get annualPremiumLabel => 'Annual Premium';

  @override
  String get premiumDueMock => 'Premium due ฿50,000';

  @override
  String get policyDueDateMock => 'BLA Savings 10/5 · Jul 15, 2569';

  @override
  String get payShort => 'Pay';

  @override
  String get recentNotificationsLabel => 'Recent Notifications';

  @override
  String get seeAllLabel => 'See all';

  @override
  String get payPremium => 'Pay';

  @override
  String get fileClaim => 'File Claim';

  @override
  String get navPolicies => 'Policies';

  @override
  String get contactUs => 'Contact';

  @override
  String get notifPremiumDueTitle => 'Premium due soon';

  @override
  String get notifPremiumDueSubtitleMock => 'BLA Savings 10/5 · ฿50,000';

  @override
  String get notifDaysLeftMock => 'In 17 days';

  @override
  String get notifClaimApprovedTitle => 'Claim approved';

  @override
  String get notifClaimApprovedSubtitleMock => 'CLM-48213 · Medical expenses';

  @override
  String get notifDaysAgoMock => '2 days ago';

  @override
  String get notifPolicyActiveSubtitleMock => 'BLA Whole Life Mankong 99';

  @override
  String get notifWeekAgoMock => '1 week ago';

  @override
  String get myPoliciesTitle => 'My Policies';

  @override
  String totalPoliciesSubtitle(int total) {
    return 'Total $total policies';
  }

  @override
  String get searchPolicyHint => 'Search plan name or policy number';

  @override
  String get filterAll => 'All';

  @override
  String get totalPremiumActiveLabel => 'Total Premium (Active)';

  @override
  String premiumPerYear(String amount) {
    return '฿$amount/year';
  }

  @override
  String get noPoliciesFound => 'No matching policies found';

  @override
  String get retry => 'Retry';

  @override
  String get policyDetailsTitle => 'Policy Details';

  @override
  String get coverageAmountLabel => 'Coverage Amount';

  @override
  String get policyInfoSectionTitle => 'Policy Information';

  @override
  String get insuredLabel => 'Insured';

  @override
  String get premiumLabel => 'Premium';

  @override
  String get startDateLabel => 'Start Date';

  @override
  String get endDateLabel => 'End Date';

  @override
  String get startDateMock => 'Jan 1, 2565';

  @override
  String get endDateMock => 'Jan 1, 2664';

  @override
  String get paymentsPageTitle => 'Payments';

  @override
  String get paymentsSubtitle => 'Pay premiums and view history';

  @override
  String get paymentDueDaysMock => 'Due in 17 days';

  @override
  String get mockPlanName => 'BLA Savings 10/5';

  @override
  String get dueDateInfoMock => 'Due Jul 15, 2569 · BLA-2569-0002';

  @override
  String get payNowButton => 'Pay Now';

  @override
  String get paymentMethodsSection => 'Payment Methods';

  @override
  String get promptpayQrTitle => 'PromptPay / QR';

  @override
  String get bankTransferSubtitle => 'Bank account debit';

  @override
  String get defaultBadge => 'Default';

  @override
  String get creditCardTitleMock => 'Credit card ••6789';

  @override
  String get addPaymentMethod => 'Add payment method';

  @override
  String get paymentHistorySection => 'Payment History';

  @override
  String loadFailedPayments(String error) {
    return 'Failed to load history: $error';
  }

  @override
  String get claimsTitle => 'Claims';

  @override
  String get claimsSubtitle => 'File and track claim status';

  @override
  String get totalClaimsLabel => 'Total Claims';

  @override
  String claimsCountLabel(int count) {
    return '$count claims';
  }

  @override
  String get approvedLabel => 'Approved';

  @override
  String get fileNewClaimButton => 'File New Claim';

  @override
  String get claimHistorySection => 'Claim History';

  @override
  String get noClaimHistory => 'No claim history yet';

  @override
  String loadFailedClaims(String error) {
    return 'Failed to load claims: $error';
  }

  @override
  String get claimAmountLabel => 'Amount (Baht)';

  @override
  String get claimReasonLabel => 'Reason / Details';

  @override
  String get claimReasonHint =>
      'Describe the reason and details of your claim...';

  @override
  String get filingInProgress => 'Filing...';

  @override
  String get confirmFiling => 'Confirm Filing';

  @override
  String get amountMustBePositive => 'Please enter an amount greater than 0';

  @override
  String filingFailed(String error) {
    return 'Filing failed: $error';
  }

  @override
  String get claimFiledSuccess => 'Claim filed successfully';

  @override
  String get claimReferenceLabel => 'Reference Number';

  @override
  String get close => 'Close';

  @override
  String get navHome => 'Home';

  @override
  String get navProfile => 'Profile';

  @override
  String get statusActive => 'Active';

  @override
  String get statusLapsed => 'Lapsed';

  @override
  String get statusPending => 'Pending';

  @override
  String get claimStatusSubmitted => 'Submitted';

  @override
  String get claimStatusReviewing => 'Reviewing';

  @override
  String get claimStatusApproved => 'Approved';

  @override
  String get claimStatusRejected => 'Rejected';

  @override
  String get claimRequestLabel => 'Claim Request';
}
