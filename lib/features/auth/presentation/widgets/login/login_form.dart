part of '../../pages/login/login_page.dart';

class _LoginForm extends StatefulWidget {
  final GlobalKey<FormBuilderState> formKey;
  final VoidCallback onLoginButtonPressed;

  const _LoginForm({required this.formKey, required this.onLoginButtonPressed});

  @override
  State<_LoginForm> createState() => _LoginFormState();
}

class _LoginFormState extends State<_LoginForm> {
  final emailFocus = FocusNode();
  final passwordFocus = FocusNode();

  @override
  void dispose() {
    emailFocus.dispose();
    passwordFocus.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FormBuilder(
      key: widget.formKey,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [_emailField(context), 16.verticalSpace, _passwordField()],
      ),
    );
  }

  AuthTextFormField _emailField(BuildContext context) {
    return AuthTextFormField(
      label: AppStrings.email,
      hint: "example@email.com",
      focusNode: emailFocus,
      keyboardType: TextInputType.emailAddress,
      textDirection: ui.TextDirection.ltr,
      validator: FormBuilderValidators.compose([
        FormBuilderValidators.required(errorText: AppStrings.errorEmpty.tr()),
        FormBuilderValidators.email(
          errorText: AppStrings.invalidEmailError.tr(),
        ),
      ]),
      onSubmitted: (_) => passwordFocus.requestFocus(),
    );
  }

  AuthTextFormField _passwordField() {
    return AuthTextFormField(
      label: AppStrings.password,
      hint: "************",
      focusNode: passwordFocus,
      keyboardType: TextInputType.visiblePassword,
      obscureText: true,
      textDirection: ui.TextDirection.ltr,
      validator: FormBuilderValidators.compose([
        FormBuilderValidators.required(errorText: AppStrings.errorEmpty.tr()),
        FormBuilderValidators.minLength(
          12,
          errorText: AppStrings.errorPasswordLength.tr(),
        ),
      ]),
      onSubmitted: (_) => widget.onLoginButtonPressed(),
    );
  }
}
