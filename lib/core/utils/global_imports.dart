// ==============================
// Global Imports (Barrel File)
// ==============================

// Dart
export 'dart:io';
export 'dart:math';

// Flutter
export 'package:flutter/material.dart';
export 'package:flutter/services.dart';

// Responsive
export 'package:flutter_screenutil/flutter_screenutil.dart'
    hide RadiusExtension;

// State / DI / Services
export '../../../../injection/service_locator.dart';
export '../../../../core/services/secure_storage_service.dart';

// Navigation
export '../../../../core/utils/helpers/app_navigtion.dart';
export '../../../../core/constants/app_routes.dart';

// Helpers
export '../../../../core/utils/helpers/toast_helper.dart';

// Theme & Resources
export '../../../../core/theme/app_colors.dart';
export '../../../../core/resources/styles_manager.dart';
export '../../../../core/resources/assets_manager.dart';

// Widgets
export '../../../../core/widgets/custom_text.dart';
export '../../../../core/widgets/primary_button.dart';
export '../../../../core/widgets/custom_text_field.dart';
export '../../../../core/widgets/custom_gridview.dart';
export '../../../../core/widgets/custom_text_button.dart';

// Extensions
export '../../../../core/utils/extensions/extensions.dart';

// Validation
export '../../../../core/utils/validators.dart';

// Icons
export 'package:font_awesome_flutter/font_awesome_flutter.dart';

// Network
export 'package:dio/dio.dart';
