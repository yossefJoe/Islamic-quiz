// import '../../injection/service_locator.dart';

// class Validators {
//   static String? validateEmail(String? value) {
//     if (value == null || value.trim().isEmpty) {
//       return LocaleKeys.validationEmailRequired;
//     }

//     const pattern = r'^[\w-\.]+@([\w-]+\.)+[\w]{2,4}$';
//     final regex = RegExp(pattern);

//     if (!regex.hasMatch(value.trim())) {
//       return LocaleKeys.validationInvalidEmail;
//     }

//     return null;
//   }

//   static String? validatePassword(String? value) {
//     if (value == null || value.isEmpty) {
//       return LocaleKeys.validationPasswordRequired ?? 'Password required';
//     }

//     if (value.length < 8) {
//       return LocaleKeys.validationPasswordLength ?? 'Password too short';
//     }

//     return null;
//   }

//   static String? validateConfirmPassword(String? value, String password) {
//     if (value == null || value.isEmpty) {
//       return LocaleKeys.validationConfirmPasswordRequired ??
//           'Confirm password required';
//     }

//     if (value != password) {
//       return LocaleKeys.validationPasswordMismatch ?? 'Passwords do not match';
//     }

//     return null;
//   }

//   static String? validateName(String? value) {
//     if (value == null || value.trim().isEmpty) {
//       return LocaleKeys.validationNameRequired ?? 'Name required';
//     }

//     if (value.length < 2) {
//       return LocaleKeys.validationNameLength;
//     }

//     return null;
//   }

//   static String? validatePhone(String? value) {
//     if (value == null || value.trim().isEmpty) {
//       return LocaleKeys.validationPhoneRequired;
//     }

//     final pattern = r'^01[0-2,5]{1}[0-9]{8}$';
//     final regex = RegExp(pattern);

//     if (!regex.hasMatch(value.trim())) {
//       return LocaleKeys.validationInvalidPhone;
//     }

//     return null;
//   }

//   static String? validateNotEmpty(
//     String? value, {
//     String fieldName = "هذا الحقل",
//   }) {
//     if (value == null || value.trim().isEmpty) {
//       return '$fieldName ${LocaleKeys.validationRequired}';
//     }
//     return null;
//   }
// }
