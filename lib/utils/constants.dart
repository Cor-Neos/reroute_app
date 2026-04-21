import 'package:flutter_dotenv/flutter_dotenv.dart';

// Supabase Configuration
String supabaseUrl = dotenv.env['SUPABASE_URL'] ?? 'YOUR_SUPABASE_URL';
String supabaseAnonKey = dotenv.env['SUPABASE_ANON_KEY'] ?? 'YOUR_SUPABASE_ANON_KEY';

// App Constants
const String appName = 'ReRoute App';

// Route Names
class Routes {
  static const String login = '/login';
  static const String signup = '/signup';
  static const String forgotPassword = '/forgot-password';
  static const String userHome = '/user/home';
  static const String userProfile = '/user/profile';
  static const String userSettings = '/user/settings';
  static const String adminDashboard = '/admin/dashboard';
  static const String adminUsers = '/admin/users';
  static const String adminSettings = '/admin/settings';
}

// Validation Constants
const int minPasswordLength = 8;
const int minNameLength = 2;

// Error Messages
const String errorEmailInvalid = 'Please enter a valid email address';
const String errorPasswordTooShort = 'Password must be at least $minPasswordLength characters';
const String errorPasswordMismatch = 'Passwords do not match';
const String errorNameTooShort = 'Name must be at least $minNameLength characters';
const String errorEmailInUse = 'Email already in use';
const String errorInvalidCredentials = 'Invalid email or password';
const String errorUnknown = 'An unknown error occurred. Please try again.';
const String errorNetwork = 'Network error. Please check your connection.';

// Success Messages
const String successSignup = 'Account created successfully! Please log in.';
const String successSignin = 'Login successful!';
const String successSignout = 'Logged out successfully';
