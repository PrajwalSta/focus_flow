import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:local_auth/local_auth.dart';

class BiometricAuthService {
  BiometricAuthService._();

  static final BiometricAuthService instance =
      BiometricAuthService._();

  final LocalAuthentication _localAuth =
      LocalAuthentication();

  /*
   * Indicates whether a biometric system dialog
   * is currently active.
   *
   * main.dart can use this value to prevent the
   * automatic lock screen from opening again while
   * Face ID, Touch ID or fingerprint authentication
   * is already running.
   */
  bool _isAuthenticating = false;

  bool get isAuthenticating =>
      _isAuthenticating;

  // ==========================================================
  // PLATFORM HELPERS
  // ==========================================================

  bool get _isIOS {
    return !kIsWeb &&
        defaultTargetPlatform ==
            TargetPlatform.iOS;
  }

  bool get _isAndroid {
    return !kIsWeb &&
        defaultTargetPlatform ==
            TargetPlatform.android;
  }

  bool get _isMacOS {
    return !kIsWeb &&
        defaultTargetPlatform ==
            TargetPlatform.macOS;
  }

  bool get _isWindows {
    return !kIsWeb &&
        defaultTargetPlatform ==
            TargetPlatform.windows;
  }

  // ==========================================================
  // CHECK PLATFORM SUPPORT
  // ==========================================================
  bool get isSupportedPlatform {
    if (kIsWeb) {
      return false;
    }

    return _isIOS ||
        _isAndroid ||
        _isMacOS ||
        _isWindows;
  }

  // ==========================================================
  // CHECK DEVICE BIOMETRIC SUPPORT
  // ==========================================================
  Future<bool> isBiometricAvailable() async {
    if (!isSupportedPlatform) {
      return false;
    }

    try {
      final bool isDeviceSupported =
          await _localAuth
              .isDeviceSupported();

      if (!isDeviceSupported) {
        debugPrint(
          'Biometric authentication is not '
          'supported by this device.',
        );

        return false;
      }

      final bool canCheckBiometrics =
          await _localAuth
              .canCheckBiometrics;

      if (!canCheckBiometrics) {
        debugPrint(
          'The device cannot currently check '
          'biometric authentication.',
        );

        return false;
      }

      final List<BiometricType> biometrics =
          await getAvailableBiometrics();

      return biometrics.isNotEmpty;
    } on PlatformException catch (error) {
      debugPrint(
        'Biometric availability error: '
        '${error.code} - ${error.message}',
      );

      return false;
    } catch (error, stackTrace) {
      debugPrint(
        'Unexpected biometric availability '
        'error: $error',
      );

      debugPrintStack(
        stackTrace: stackTrace,
      );

      return false;
    }
  }

  // ==========================================================
  // GET AVAILABLE BIOMETRICS
  // ==========================================================
  Future<List<BiometricType>>
      getAvailableBiometrics() async {
    if (!isSupportedPlatform) {
      return <BiometricType>[];
    }

    try {
      final List<BiometricType> biometrics =
          await _localAuth
              .getAvailableBiometrics();

      debugPrint(
        'Available biometrics: $biometrics',
      );

      return biometrics;
    } on PlatformException catch (error) {
      debugPrint(
        'Get biometric types error: '
        '${error.code} - ${error.message}',
      );

      return <BiometricType>[];
    } catch (error, stackTrace) {
      debugPrint(
        'Unexpected biometric types error: '
        '$error',
      );

      debugPrintStack(
        stackTrace: stackTrace,
      );

      return <BiometricType>[];
    }
  }

  // ==========================================================
  // CHECK FACE ID
  // ==========================================================
  Future<bool> hasFaceId() async {
    final List<BiometricType> biometrics =
        await getAvailableBiometrics();

    return biometrics.contains(
      BiometricType.face,
    );
  }

  // ==========================================================
  // CHECK FINGERPRINT / TOUCH ID
  // ==========================================================
  Future<bool> hasFingerprint() async {
    final List<BiometricType> biometrics =
        await getAvailableBiometrics();

    return biometrics.contains(
          BiometricType.fingerprint,
        ) ||
        biometrics.contains(
          BiometricType.strong,
        ) ||
        biometrics.contains(
          BiometricType.weak,
        );
  }

  // ==========================================================
  // GET DISPLAY NAME
  // ==========================================================
  Future<String> getBiometricName() async {
    if (!isSupportedPlatform) {
      return 'Biometric Login';
    }

    final List<BiometricType> biometrics =
        await getAvailableBiometrics();

    if (biometrics.contains(
      BiometricType.face,
    )) {
      return _isIOS
          ? 'Face ID'
          : 'Face Recognition';
    }

    final bool fingerprintAvailable =
        biometrics.contains(
          BiometricType.fingerprint,
        ) ||
        biometrics.contains(
          BiometricType.strong,
        ) ||
        biometrics.contains(
          BiometricType.weak,
        );

    if (fingerprintAvailable) {
      if (_isMacOS || _isIOS) {
        return 'Touch ID';
      }

      return 'Fingerprint';
    }

    return 'Biometric Login';
  }

  // ==========================================================
  // GET BIOMETRIC DESCRIPTION
  // ==========================================================
  Future<String>
      getBiometricDescription() async {
    final String name =
        await getBiometricName();

    switch (name) {
      case 'Face ID':
        return 'Use Face ID to access Focus Glow';

      case 'Touch ID':
        return 'Use Touch ID to access Focus Glow';

      case 'Fingerprint':
        return 'Use your fingerprint to access Focus Glow';

      case 'Face Recognition':
        return 'Use face recognition to access Focus Glow';

      default:
        return 'Use biometrics to access Focus Glow';
    }
  }

  // ==========================================================
  // AUTHENTICATE USER
  // ==========================================================
  Future<bool> authenticate({
    String? reason,
  }) async {
    if (!isSupportedPlatform) {
      throw Exception(
        'Biometric authentication is not '
        'supported on this platform.',
      );
    }

    /*
     * Prevent another authentication request while
     * a biometric system dialog is already open.
     */
    if (_isAuthenticating) {
      debugPrint(
        'Biometric authentication request ignored '
        'because authentication is already running.',
      );

      return false;
    }

    _isAuthenticating = true;

    try {
      final bool supported =
          await _localAuth
              .isDeviceSupported();

      if (!supported) {
        throw Exception(
          'This device does not support '
          'biometric authentication.',
        );
      }

      final bool canCheckBiometrics =
          await _localAuth
              .canCheckBiometrics;

      if (!canCheckBiometrics) {
        throw Exception(
          'Biometric authentication is not '
          'available on this device.',
        );
      }

      final List<BiometricType> biometrics =
          await getAvailableBiometrics();

      if (biometrics.isEmpty) {
        throw Exception(
          _isIOS
              ? 'Face ID or Touch ID is not enrolled. '
                  'Configure it in iPhone Settings.'
              : 'No biometric authentication is enrolled. '
                  'Configure biometrics in device settings.',
        );
      }

      final String authenticationReason =
          reason ??
              await getBiometricDescription();

      final bool authenticated =
          await _localAuth.authenticate(
        localizedReason:
            authenticationReason,
        options:
            const AuthenticationOptions(
          /*
           * Allow only biometric authentication.
           * Device PIN or password fallback is not
           * accepted by this application.
           */
          biometricOnly: true,

          /*
           * Keep the request active when the app
           * briefly becomes inactive while the
           * system biometric dialog is displayed.
           */
          stickyAuth: true,

          /*
           * Allow the operating system to show
           * biometric error dialogs.
           */
          useErrorDialogs: true,

          /*
           * Useful for authentication actions that
           * protect sensitive application access.
           */
          sensitiveTransaction: true,
        ),
      );

      debugPrint(
        'Biometric authentication result: '
        '$authenticated',
      );

      return authenticated;
    } on PlatformException catch (error) {
      debugPrint(
        'Local authentication error: '
        '${error.code} - ${error.message}',
      );

      throw Exception(
        _getAuthenticationErrorMessage(
          error.code,
        ),
      );
    } catch (error, stackTrace) {
      debugPrint(
        'Biometric authentication failed: '
        '$error',
      );

      debugPrintStack(
        stackTrace: stackTrace,
      );

      if (error is Exception) {
        rethrow;
      }

      throw Exception(
        'Biometric authentication failed.',
      );
    } finally {
      /*
       * Always release the authentication flag,
       * whether authentication succeeds, fails,
       * or is cancelled.
       */
      _isAuthenticating = false;

      debugPrint(
        'Biometric authentication process ended.',
      );
    }
  }

  // ==========================================================
  // AUTHENTICATE SPECIFICALLY WITH FACE ID
  // ==========================================================
  Future<bool>
      authenticateWithFaceId() async {
    if (!_isIOS) {
      return authenticate();
    }

    final bool faceIdAvailable =
        await hasFaceId();

    if (!faceIdAvailable) {
      throw Exception(
        'Face ID is not available or has not '
        'been enrolled.',
      );
    }

    return authenticate(
      reason:
          'Use Face ID to securely access Focus Glow',
    );
  }

  // ==========================================================
  // AUTHENTICATE FOR LOGIN
  // ==========================================================
  Future<bool>
      authenticateForLogin() async {
    final String biometricName =
        await getBiometricName();

    return authenticate(
      reason:
          'Use $biometricName to unlock Focus Glow',
    );
  }

  // ==========================================================
  // AUTHENTICATE WHEN ENABLING BIOMETRICS
  // ==========================================================
  Future<bool>
      authenticateForBiometricSetup() async {
    final String biometricName =
        await getBiometricName();

    return authenticate(
      reason:
          'Use $biometricName to enable biometric login',
    );
  }

  // ==========================================================
  // CANCEL AUTHENTICATION
  // ==========================================================
  Future<void> cancelAuthentication() async {
    try {
      await _localAuth
          .stopAuthentication();

      debugPrint(
        'Biometric authentication cancelled.',
      );
    } on PlatformException catch (error) {
      debugPrint(
        'Cancel authentication error: '
        '${error.code} - ${error.message}',
      );
    } catch (error, stackTrace) {
      debugPrint(
        'Unexpected cancel authentication '
        'error: $error',
      );

      debugPrintStack(
        stackTrace: stackTrace,
      );
    } finally {
      /*
       * Reset the flag even if the native
       * cancellation request fails.
       */
      _isAuthenticating = false;
    }
  }

  // ==========================================================
  // USER-FRIENDLY ERROR MESSAGE
  // ==========================================================
  String _getAuthenticationErrorMessage(
    String code,
  ) {
    switch (code.toLowerCase()) {
      case 'notavailable':
      case 'not_available':
      case 'notsupported':
      case 'not_supported':
      case 'no_hardware':
        return 'This device does not support '
            'biometric authentication.';

      case 'notenrolled':
      case 'not_enrolled':
      case 'no_biometrics':
        if (_isIOS) {
          return 'Face ID or Touch ID is not enrolled. '
              'Configure it in iPhone Settings.';
        }

        return 'No biometric authentication is enrolled. '
            'Configure it in device settings.';

      case 'lockedout':
      case 'locked_out':
      case 'temporarylockout':
      case 'temporary_lockout':
        return 'Biometric authentication is temporarily '
            'locked. Unlock your device with its '
            'passcode and try again.';

      case 'permanentlylockedout':
      case 'permanently_locked_out':
      case 'biometriclockout':
      case 'biometric_lockout':
        return 'Biometric authentication is locked. '
            'Use your device passcode to unlock it first.';

      case 'usercanceled':
      case 'user_canceled':
      case 'usercancel':
      case 'user_cancel':
        return 'Biometric authentication was cancelled.';

      case 'auth_in_progress':
      case 'authinprogress':
        return 'Biometric authentication is already running.';

      case 'userfallback':
      case 'user_fallback':
        return 'Please log in using your email and password.';

      case 'systemcanceled':
      case 'system_canceled':
      case 'systemcancel':
      case 'system_cancel':
        return 'Biometric authentication was interrupted.';

      case 'authfailed':
      case 'auth_failed':
      case 'notrecognized':
      case 'not_recognized':
        return 'Biometric authentication was not '
            'recognised. Please try again.';

      case 'passcodenotset':
      case 'passcode_not_set':
        return 'Set a device passcode before enabling '
            'biometric login.';

      default:
        return 'Biometric authentication was unsuccessful.';
    }
  }
}