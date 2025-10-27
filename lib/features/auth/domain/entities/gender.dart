import '../../../../core/constants/app_strings.dart';

enum Gender {
  male(name: AppStrings.male, value: 'male'),
  female(name: AppStrings.female, value: 'female');

  final String value, name;

  const Gender({required this.value, required this.name});
}
