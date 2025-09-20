sealed class UiState {}

// Generic
class LoadingUiState extends UiState {
  final String appBarTitle;
  final String title;
  final String subtitle;

  LoadingUiState({
    required this.appBarTitle,
    required this.title,
    this.subtitle = '',
  });
}

class NormalUiState extends UiState {}

// email_verification

class PhoneNumber extends UiState {}

// class SignUpOTP extends UiState {}

class BasicInformation extends UiState {}

class SetPin extends UiState {}

// class Login extends UiState {}

class Bill extends UiState {}

class UpdatePassword extends UiState {}

class EmailCodeForm extends UiState {}

class EmailVerifyLoading extends UiState {}

class PhoneCodeForm extends UiState {}

class PhoneVerifyLoading extends UiState {}

class Success extends UiState {}

class EmailCodeResendLoading extends UiState {}

class PhoneCodeResendLoading extends UiState {}

// forgot_password
class ProvideEmailAddress extends UiState {}

class EnterToken extends UiState {}

class EnterNewPassword extends UiState {}

// set_transaction_pin
class TodoPrompt extends UiState {}

class CreatePIN extends UiState {}

// class ConfirmPIN extends UiState {}

class LoginUiState extends UiState {}

// Tier Upgrade
class UpgradePromptUiState extends UiState {}

// class BvnVerificationInfoUiState extends UiState {}

class BvnVerificationVerifyUiState extends UiState {}

class BvnVerificationCompletedUiState extends UiState {}

class VerifyBVNInfoState extends UiState {}
