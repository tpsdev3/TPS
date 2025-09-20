sealed class AppEvent {}

class FailureMessage extends AppEvent {
  final String message;

  FailureMessage(this.message);
}

class SuccessMessage extends AppEvent {
  final String message;

  SuccessMessage(this.message);
}

class GoToRoute extends AppEvent {
  final String route;

  GoToRoute(this.route);
}

// biometrics_authentication
class EnableBiometricsButtonClick extends AppEvent {}

class NotNowButtonClick extends AppEvent {}

class EnableFaceIdYesClick extends AppEvent {}

class EnableFaceIdNoClick extends AppEvent {}

class EnableFingerprintYesClick extends AppEvent {}

class EnableFingerprintNoClick extends AppEvent {}

class CancelFaceIdDialogClick extends AppEvent {}

class CancelFingerprintDialogClick extends AppEvent {}

class ShowEnableFaceId extends AppEvent {}

class ShowEnableFingerprint extends AppEvent {}

class CloseOpenDialog extends AppEvent {}

class GoToHome extends AppEvent {}

class ValidationFailed extends AppEvent {}

// email_verification
class VerifyEmailClick extends AppEvent {}

class ResendEmailCodeClick extends AppEvent {}

class VerifyPhoneClick extends AppEvent {}

class ResendPhoneCodeClick extends AppEvent {}

class SuccessContinueClick extends AppEvent {}

class EmailVerificationSuccess extends AppEvent {}

class EmailVerificationFailed extends AppEvent {}

class PhoneVerificationSuccess extends AppEvent {}

class PhoneVerificationFailed extends AppEvent {}

class ResendEmailCodeSuccess extends AppEvent {}

class ResendEmailCodeFailed extends AppEvent {}

class ResendPhoneCodeSuccess extends AppEvent {}

class ResendPhoneCodeFailed extends AppEvent {}

class GoToBiometricsAuthentication extends AppEvent {}

// forgot_password
class SendResetCodeSuccess extends AppEvent {}

class SendResetCodeError extends AppEvent {}

class ValidationError extends AppEvent {}

class PasswordResetSuccess extends AppEvent {}

class PasswordResetError extends AppEvent {}

class GoToLogin extends AppEvent {}

class SendResetCodeButtonClick extends AppEvent {}

class ResendCodeButtonClick extends AppEvent {}

class SubmitTokenButtonClick extends AppEvent {}

class ResetPasswordButtonClick extends AppEvent {}

// login
class LoginButtonClick extends AppEvent {}

class LoginWithBiometricsClick extends AppEvent {}

class ForgotPasswordClick extends AppEvent {}

class CreateAccountButtonClick extends AppEvent {}

class LoginSuccess extends AppEvent {}

class LoginFailure extends AppEvent {}

class GoToForgotPassword extends AppEvent {}

class GoToCreateAccount extends AppEvent {}

class GoToSetTransactionPIN extends AppEvent {}

class CannotLoginWithBiometrics extends AppEvent {}

// register
class TOSCheckboxClick extends AppEvent {}

class RegisterButtonClick extends AppEvent {}

class GoToTermsOfService extends AppEvent {}

class GoToPrivacyPolicy extends AppEvent {}

class GoToEmailVerification extends AppEvent {}

class RegisterError extends AppEvent {
  final String message;
  RegisterError(this.message);
}

class RegisterSuccess extends AppEvent {
  final String message;
  RegisterSuccess(this.message);
}

// select_giftcard
class ShowNonMatchingError extends AppEvent {}

class ShowSetTransactionPINError extends AppEvent {}

class SetTransactionPINClick extends AppEvent {}

class DoThisLaterClick extends AppEvent {}

class OkClick extends AppEvent {}

class CreatePINFinishClick extends AppEvent {}

class ConfirmPINFinishClick extends AppEvent {}

// upload_giftcard
class ShowEnterPINDialog extends AppEvent {}

class ShowSuccessDialog extends AppEvent {}

// withdrawal
class ShowTransactionSummary extends AppEvent {}

// fund
class GoBack extends AppEvent {
  final bool closeOverlays;

  GoBack([this.closeOverlays = false]);
}

//referral_details
class DisplayRedeemSuccess extends AppEvent {}

//upgrade_tier
class UpgradeToTier2Click extends AppEvent {}

class BVNVerificationProceedClick extends AppEvent {}

class BVNVerificationVerifyClick extends AppEvent {
  final String bvn;

  BVNVerificationVerifyClick(this.bvn);
}

class BVNVerificationCompletedProceedClick extends AppEvent {}

class ShowSecurityQuestionsDialog extends AppEvent {
  final List<String> securityQuestions;

  ShowSecurityQuestionsDialog(this.securityQuestions);
}

class SecurityQuestionProceedClick extends AppEvent {
  final String question;
  final String answer;

  SecurityQuestionProceedClick(this.question, this.answer);
}
