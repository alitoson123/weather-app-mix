# Splash Screen Implementation

## Overview
The app now includes a splash screen that checks shared preferences to determine whether the user should be directed to the sign-in page or the home page.

## How It Works

### 1. Splash Screen (`lib/Features/Splash/Views/splash_view.dart`)
- Displays a beautiful animated logo, app name, and tagline
- Shows for 3 seconds with smooth animations
- Checks authentication state using shared preferences
- Automatically navigates to appropriate screen based on user state

### 2. Authentication Service (`lib/Core/Services/auth_service.dart`)
- Manages user authentication state in shared preferences
- Provides methods to check login status and onboarding completion
- Handles user session initialization and cleanup

### 3. Navigation Flow
- **Initial Route**: `/splash` (splash screen)
- **Authenticated Users**: `/home` (home page)
- **Unauthenticated Users**: `/signin` (sign-in page)

## Key Features

### Splash Screen
- **Animated Logo**: Sun icon with scale and fade animations
- **App Branding**: "Weather App" with tagline "Your daily weather companion"
- **Loading Indicator**: Circular progress indicator
- **Smooth Transitions**: 2-second animation duration with 3-second total display time

### Authentication Logic
- Checks `isLoggedIn` flag in shared preferences
- Checks `hasCompletedOnboarding` flag in shared preferences
- Both flags must be `true` to access home page
- Defaults to sign-in page if either flag is `false`

### Integration Points
- **Sign-In Success**: Automatically sets authentication flags and navigates to home
- **Logout**: Clears authentication data and returns to splash screen
- **Error Handling**: Gracefully falls back to sign-in page on errors

## Testing

### First Launch
1. App starts with splash screen
2. After 3 seconds, automatically navigates to sign-in page
3. Console shows: `Splash: Navigating to sign in page`

### After Successful Sign-In
1. User signs in successfully
2. Authentication flags are set in shared preferences
3. User is navigated to home page
4. Console shows: `AuthService: User session initialized successfully`

### Subsequent Launches (Authenticated)
1. App starts with splash screen
2. After 3 seconds, checks shared preferences
3. Finds user is authenticated, navigates to home page
4. Console shows: `Splash: Navigating to home page`

### Logout
1. User taps logout button in home page
2. Authentication data is cleared from shared preferences
3. User is returned to splash screen
4. Next launch will go to sign-in page

## Console Debug Output
The implementation includes debug logging to help with testing:
- `Splash: isLoggedIn: [true/false], hasCompletedOnboarding: [true/false]`
- `Splash: Navigating to [home/sign in] page`
- `AuthService: isLoggedIn() returned: [true/false]`
- `AuthService: hasCompletedOnboarding() returned: [true/false]`
- `AuthService: Initializing user session for userId: [id]`

## Files Modified
1. **New**: `lib/Features/Splash/Views/splash_view.dart`
2. **New**: `lib/Core/Services/auth_service.dart`
3. **Modified**: `lib/Core/Navigate/navigate.dart` - Added splash route
4. **Modified**: `lib/main.dart` - Simplified authentication wrapper
5. **Modified**: `lib/Features/Auth/Sign_in/Presentation/Views/sign_in_view.dart` - Added auth state persistence
6. **Modified**: `lib/Features/Home/Views/home_page.dart` - Added logout functionality

## Dependencies
- `shared_preferences: ^2.5.3` (already included in pubspec.yaml)
- `go_router: ^16.0.0` (already included in pubspec.yaml)
- `flutter_bloc: ^9.1.1` (already included in pubspec.yaml)
