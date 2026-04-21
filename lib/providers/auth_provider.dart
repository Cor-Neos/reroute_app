import 'package:get/get.dart';
import '../models/user_model.dart';
import '../models/user_type.dart';
import '../services/auth_service.dart';

class AuthProvider extends GetxController {
  final _authService = AuthService();

  final Rx<UserModel?> currentUser = Rx<UserModel?>(null);
  final RxBool isLoading = false.obs;
  final RxBool isAuthenticated = false.obs;
  final RxString errorMessage = ''.obs;

  @override
  void onInit() {
    super.onInit();
    _checkAuthStatus();
    _listenToAuthChanges();
  }

  // Check current auth status
  void _checkAuthStatus() {
    isAuthenticated.value = _authService.isAuthenticated();
    if (isAuthenticated.value) {
      _loadCurrentUser();
    }
  }

  // Listen to auth state changes
  void _listenToAuthChanges() {
    _authService.getAuthStateChanges().listen((state) {
      isAuthenticated.value = state.session != null;
      if (isAuthenticated.value) {
        _loadCurrentUser();
      } else {
        currentUser.value = null;
      }
    });
  }

  // Load current user profile
  Future<void> _loadCurrentUser() async {
    try {
      final user = await _authService.getCurrentUserProfile();
      currentUser.value = user;
    } catch (e) {
      errorMessage.value = 'Failed to load user profile';
      currentUser.value = null;
    }
  }

  // Sign Up
  Future<bool> signUp({
    required String email,
    required String password,
    required String firstName,
    required String lastName,
    String? middleName,
    String userType = 'user',
  }) async {
    try {
      isLoading.value = true;
      errorMessage.value = '';

      final user = await _authService.signUp(
        email: email,
        password: password,
        firstName: firstName,
        lastName: lastName,
        middleName: middleName,
        userType: userType,
      );

      if (user != null) {
        currentUser.value = user;
        isAuthenticated.value = true;
        return true;
      }
      return false;
    } catch (e) {
      errorMessage.value = e.toString().replaceFirst('Exception: ', '');
      return false;
    } finally {
      isLoading.value = false;
    }
  }

  // Sign In
  Future<bool> signIn({
    required String email,
    required String password,
  }) async {
    try {
      isLoading.value = true;
      errorMessage.value = '';

      final user = await _authService.signIn(
        email: email,
        password: password,
      );

      if (user != null) {
        currentUser.value = user;
        isAuthenticated.value = true;
        return true;
      }
      return false;
    } catch (e) {
      errorMessage.value = e.toString().replaceFirst('Exception: ', '');
      return false;
    } finally {
      isLoading.value = false;
    }
  }

  // Sign Out
  Future<void> signOut() async {
    try {
      isLoading.value = true;
      await _authService.signOut();
      currentUser.value = null;
      isAuthenticated.value = false;
      errorMessage.value = '';
    } catch (e) {
      errorMessage.value = e.toString().replaceFirst('Exception: ', '');
    } finally {
      isLoading.value = false;
    }
  }

  // Check if user is admin
  bool get isAdmin {
    return currentUser.value?.userType == UserType.admin;
  }

  // Check if user is regular user
  bool get isUser {
    return currentUser.value?.userType == UserType.user;
  }

  // Get user full name
  String get userFullName {
    return currentUser.value?.fullName ?? 'User';
  }

  // Get user email
  String get userEmail {
    return currentUser.value?.email ?? '';
  }
}
