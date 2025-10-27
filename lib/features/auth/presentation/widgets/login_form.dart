part of '../pages/login_page.dart';

class _LoginForm extends StatefulWidget {
  const _LoginForm();

  @override
  State<_LoginForm> createState() => _LoginFormState();
}

class _LoginFormState extends State<_LoginForm> {
  final formKey = GlobalKey<FormBuilderState>();
  final mobilePhoneFocus = FocusNode();
  final passwordFocus = FocusNode();

  @override
  void dispose() {
    mobilePhoneFocus.dispose();
    passwordFocus.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FormBuilder(
      key: formKey,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          _mobileNumberField(context),
          7.verticalSpace,
          _passwordField(),
          24.verticalSpace,
          _loginButton(context),
          17.verticalSpace,
          _enterAsGuestButton(context),
        ],
      ),
    );
  }

  AuthTextFormField _mobileNumberField(BuildContext context) {
    return AuthTextFormField(
      label: AppStrings.mobileNumber,
      hint: "44444444",
      focusNode: mobilePhoneFocus,
      keyboardType: TextInputType.phone,
      textDirection: ui.TextDirection.ltr,
      inputFormatters: [FilteringTextInputFormatter.digitsOnly],

      validator: FormBuilderValidators.compose([
        FormBuilderValidators.required(errorText: AppStrings.errorEmpty.tr()),
        FormBuilderValidators.match(
          RegExp(r'^[3-7]\d{7}$'),
          errorText: AppStrings.errorPhoneNumber.tr(),
        ),
      ]),
      onSubmitted: (_) => passwordFocus.requestFocus(),
    );
  }

  AuthTextFormField _passwordField() {
    return AuthTextFormField(
      label: AppStrings.password,
      hint: "********",
      focusNode: passwordFocus,
      keyboardType: TextInputType.visiblePassword,
      obscureText: true,
      textDirection: ui.TextDirection.ltr,
      validator: FormBuilderValidators.compose([
        FormBuilderValidators.required(errorText: AppStrings.errorEmpty.tr()),
        FormBuilderValidators.minLength(
          8,
          errorText: AppStrings.errorPasswordLength.tr(),
        ),
      ]),
      onSubmitted: (_) => _onLoginButtonPressed(),
    );
  }

  Widget _loginButton(BuildContext context) {
    return BlocConsumer<AuthCubit, AuthState>(
      builder: (context, state) {
        return AuthElevatedButton(
          onPressed: _onLoginButtonPressed,
          text: AppStrings.login.tr(),
          textStyle: AppStyles.f20w700.copyWith(
            color: Theme.of(context).colorScheme.onPrimary,
            height: 1.6,
          ),
          buttonColor: Theme.of(context).colorScheme.primary,
          isLoading: state.maybeWhen(
            authLoading: () => true,
            orElse: () => false,
          ),
        );
      },
      listener: (context, state) {
        state.maybeWhen(
          authError: (message) {
            AppToast.show(
              context: context,
              type: AppToastType.error,
              description: message,
            );
          },
          authenticated: (_) async {
            await getIt<SharedPreferencesWithCache>().setBool(
              AppPreferences.shouldRedirectToHome,
              true,
            );
            if (!context.mounted) return;
            context.goNamed(AppRoutes.home);
          },
          orElse: () {},
        );
      },
    );
  }

  void _onLoginButtonPressed() {
    final isSuccess = formKey.currentState?.saveAndValidate();
    if (isSuccess != true) return;
    final formValues = formKey.currentState!.value;
    final mobileNumber = formValues[AppStrings.mobileNumber] as String;
    final password = formValues[AppStrings.password] as String;
    context.read<AuthCubit>().login(
      mobileNumber: '974$mobileNumber',
      password: password,
    );
  }

  AuthElevatedButton _enterAsGuestButton(BuildContext context) {
    return AuthElevatedButton(
      onPressed: () => context.goNamed(AppRoutes.home),
      text: AppStrings.enterAsGuest.tr(),
      textStyle: AppStyles.f20w700.copyWith(
        color: Theme.of(context).colorScheme.onTertiary,
        height: 1.6,
      ),
      buttonColor: Theme.of(context).colorScheme.tertiary,
    );
  }
}
