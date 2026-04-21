# ReRoute App - Flutter Setup Guide

This is a complete Flutter app with Supabase authentication, featuring Login/Signup screens and role-based navigation (Admin & User).

## 🎯 Features Implemented

✅ **Authentication**
- Login screen with email/password validation
- Signup screen with password strength indicator
- Email validation with regex
- Password strength requirements (uppercase, lowercase, numbers, special characters)

✅ **User Management**
- User model with role-based access (Admin/User)
- User profile management
- Session persistence

✅ **Navigation & Routing**
- GetX-based state management
- Role-based routing (Admin Dashboard vs User Home)
- Auth wrapper for automatic redirects
- Clean page transitions

✅ **UI Components**
- Reusable custom widgets (TextField, Button, PasswordStrength, etc.)
- Error and success message displays
- Professional Material Design UI
- Responsive layouts

✅ **Post-Login Screens**
- **User Home Screen**: Dashboard with user info and quick actions
- **Admin Dashboard**: Overview stats and admin controls

## 📋 Project Structure

```
lib/
├── main.dart                           # App entry point
├── config/
│   └── supabase_config.dart           # Supabase initialization
├── models/
│   ├── user_model.dart                # User data structure
│   └── user_type.dart                 # User role enum
├── providers/
│   └── auth_provider.dart             # GetX state management
├── screens/
│   ├── auth/
│   │   ├── login_screen.dart          # ✅ Login page
│   │   ├── signup_screen.dart         # ✅ Signup page
│   │   └── auth_wrapper.dart          # Role-based routing
│   ├── user/
│   │   └── user_home_screen.dart      # ✅ User dashboard
│   └── admin/
│       └── admin_dashboard_screen.dart # ✅ Admin dashboard
├── services/
│   └── auth_service.dart              # Supabase auth methods
├── utils/
│   ├── constants.dart                 # App constants & routes
│   └── validators.dart                # Form validation logic
└── widgets/
    └── custom_widgets.dart            # Reusable UI components
```

## 🚀 Getting Started

### 1. Install Dependencies

First, update your Flutter packages:

```bash
flutter pub get
```

### 2. Setup Supabase

1. Create a Supabase project at [supabase.com](https://supabase.com)
2. Get your **Project URL** and **Anon Key** from Project Settings
3. Update `lib/utils/constants.dart`:

```dart
const String SUPABASE_URL = 'YOUR_SUPABASE_URL';
const String SUPABASE_ANON_KEY = 'YOUR_SUPABASE_ANON_KEY';
```

### 3. Create Database Tables

In Supabase SQL Editor, run:

```sql
-- Create users table
CREATE TABLE users (
  id UUID PRIMARY KEY REFERENCES auth.users(id) ON DELETE CASCADE,
  email TEXT NOT NULL UNIQUE,
  first_name TEXT NOT NULL,
  last_name TEXT NOT NULL,
  middle_name TEXT,
  profile_pic_url TEXT,
  user_type TEXT NOT NULL CHECK (user_type IN ('admin', 'user')) DEFAULT 'user',
  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- Enable Row Level Security
ALTER TABLE users ENABLE ROW LEVEL SECURITY;

-- Allow users to view their own data
CREATE POLICY "Users can view their own data" 
  ON users 
  FOR SELECT 
  USING (auth.uid() = id);

-- Allow users to update their own data
CREATE POLICY "Users can update their own data" 
  ON users 
  FOR UPDATE 
  USING (auth.uid() = id);

-- Allow authenticated users to insert their profile
CREATE POLICY "Users can insert their own data" 
  ON users 
  FOR INSERT 
  WITH CHECK (auth.uid() = id);
```

### 4. Run the App

```bash
flutter run
```

## 🔐 Authentication Flow

```
1. User enters credentials (email + password)
2. Frontend validates input
3. Send to Supabase Auth
4. On success:
   - User record created in database
   - Session stored locally
   - Fetch user role
   - Navigate based on role:
     - Admin → Admin Dashboard
     - User → User Home Screen
5. On error: Display error message
```

## 📝 Form Validation

**Login**
- ✓ Valid email format
- ✓ Password required

**Signup**
- ✓ Full name (2+ chars, letters only)
- ✓ Valid email format
- ✓ Password strength (8+ chars, uppercase, lowercase, number)
- ✓ Password confirmation match
- ✓ Terms & conditions checkbox

## 🎨 UI/UX Features

- Clean, professional Material Design
- Responsive layouts
- Loading indicators during auth
- Real-time password strength indicator
- Error messages with icons
- Smooth page transitions
- Dark borders on input fields
- Toggle password visibility

## 🔧 Available Routes

- `/` - Auth Wrapper (routes based on auth status)
- `/login` - Login Screen
- `/signup` - Signup Screen
- `/user/home` - User Home (after login for regular users)
- `/admin/dashboard` - Admin Dashboard (after login for admins)

## 📚 Key Classes & Methods

### AuthProvider (State Management)
- `signUp()` - Create new account
- `signIn()` - Login with credentials
- `signOut()` - Logout user
- `isAdmin` - Check if user is admin
- `isUser` - Check if user is regular user

### AuthService
- `signUp()` - Supabase signup
- `signIn()` - Supabase signin
- `signOut()` - Supabase signout
- `getCurrentUserProfile()` - Fetch current user data

### Validators
- `validateEmail()` - Email format validation
- `validatePassword()` - Password strength validation
- `validatePasswordConfirm()` - Password match validation
- `validateFullName()` - Name validation
- `getPasswordStrength()` - Return strength level (0-5)

## 🎯 Next Steps

1. **Test Authentication**: Try signup and login flows
2. **Customize UI**: Update colors and styling in theme
3. **Add More Admin Features**: User management, analytics, etc.
4. **Add More User Features**: Profile, settings, data display, etc.
5. **Email Verification**: Implement email confirmation flow
6. **Password Reset**: Build forgot password screen

## ⚙️ Environment Variables (Optional)

Create `.env` file in project root:

```
SUPABASE_URL=your_supabase_url
SUPABASE_ANON_KEY=your_anon_key
```

Then update `constants.dart` to read from `.env` using `flutter_dotenv`.

## 🐛 Troubleshooting

**Error: "Supabase initialization failed"**
- Check your Supabase URL and Anon Key
- Ensure internet connection

**Error: "User creation failed"**
- Check if email already exists
- Verify Supabase users table RLS policies

**Error: "Role-based routing not working"**
- Check if `user_type` is correctly stored in database
- Verify auth provider is initialized

## 📞 Support

For issues with:
- **Supabase**: Check [Supabase Docs](https://supabase.com/docs)
- **Flutter**: Check [Flutter Docs](https://flutter.dev/docs)
- **GetX**: Check [GetX Docs](https://github.com/jonataslaw/getx)

---

**Happy coding! 🚀**
