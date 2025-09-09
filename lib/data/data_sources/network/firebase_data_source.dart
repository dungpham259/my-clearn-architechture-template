import 'dart:io';

import 'package:firebase_auth/firebase_auth.dart' as firebase_auth;
import 'package:firebase_storage/firebase_storage.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:injectable/injectable.dart';
import 'package:voice_memory/data/data_sources/network/models/responses/user_response.dart';

abstract class FirebaseDataSource {
  // Authentication
  Future<UserResponse> signInWithEmail(String email, String password);
  Future<UserResponse> signInWithGoogle();
  Future<UserResponse> signUpWithEmail(String email, String password, String displayName);
  Future<void> signOut();
  Future<void> resetPassword(String email);
  Future<UserResponse?> getCurrentUser();
  Stream<UserResponse?> get authStateChanges;
  Future<void> updateProfile({String? displayName, String? photoUrl});
  Future<void> deleteAccount();

  // Storage
  Future<String> uploadRecording(String recordingId, File file);
  Future<void> downloadRecording(String cloudUrl, String localPath);
  Future<void> deleteFromStorage(String cloudUrl);

  // Upload/Download Progress
  Stream<double> getUploadProgress(String recordingId);
  Stream<double> getDownloadProgress(String recordingId);
}

@LazySingleton(as: FirebaseDataSource)
class FirebaseDataSourceImpl implements FirebaseDataSource {
  final firebase_auth.FirebaseAuth _firebaseAuth;
  final FirebaseStorage _firebaseStorage;
  final GoogleSignIn _googleSignIn;

  FirebaseDataSourceImpl({
    firebase_auth.FirebaseAuth? firebaseAuth,
    FirebaseStorage? firebaseStorage,
    GoogleSignIn? googleSignIn,
  })  : _firebaseAuth = firebaseAuth ?? firebase_auth.FirebaseAuth.instance,
        _firebaseStorage = firebaseStorage ?? FirebaseStorage.instance,
        _googleSignIn = googleSignIn ?? GoogleSignIn.instance;

  @override
  Future<UserResponse> signInWithEmail(String email, String password) async {
    final credential = await _firebaseAuth.signInWithEmailAndPassword(
      email: email,
      password: password,
    );

    return _mapFirebaseUserToUserResponse(credential.user!);
  }

  @override
  Future<UserResponse> signInWithGoogle() async {
    try {
      final googleUser = await _googleSignIn.authenticate();
      final googleAuth = googleUser.authentication;

      final credential = firebase_auth.GoogleAuthProvider.credential(
        idToken: googleAuth.idToken,
      );

      final userCredential = await _firebaseAuth.signInWithCredential(credential);
      return _mapFirebaseUserToUserResponse(userCredential.user!);
    } catch (e) {
      throw Exception('Google sign in failed: $e');
    }
  }

  @override
  Future<UserResponse> signUpWithEmail(String email, String password, String displayName) async {
    final credential = await _firebaseAuth.createUserWithEmailAndPassword(
      email: email,
      password: password,
    );

    await credential.user!.updateDisplayName(displayName);

    return _mapFirebaseUserToUserResponse(credential.user!);
  }

  @override
  Future<void> signOut() async {
    await Future.wait([
      _firebaseAuth.signOut(),
      _googleSignIn.signOut(),
    ]);
  }

  @override
  Future<void> resetPassword(String email) async {
    await _firebaseAuth.sendPasswordResetEmail(email: email);
  }

  @override
  Future<UserResponse?> getCurrentUser() async {
    final firebaseUser = _firebaseAuth.currentUser;
    return firebaseUser != null ? _mapFirebaseUserToUserResponse(firebaseUser) : null;
  }

  @override
  Stream<UserResponse?> get authStateChanges {
    return _firebaseAuth.authStateChanges().map((firebaseUser) =>
        firebaseUser != null ? _mapFirebaseUserToUserResponse(firebaseUser) : null);
  }

  @override
  Future<void> updateProfile({String? displayName, String? photoUrl}) async {
    final user = _firebaseAuth.currentUser;
    if (user != null) {
      await user.updateDisplayName(displayName);
      if (photoUrl != null) {
        await user.updatePhotoURL(photoUrl);
      }
    }
  }

  @override
  Future<void> deleteAccount() async {
    final user = _firebaseAuth.currentUser;
    if (user != null) {
      await user.delete();
    }
  }

  @override
  Future<String> uploadRecording(String recordingId, File file) async {
    final user = _firebaseAuth.currentUser;
    if (user == null) throw Exception('User not authenticated');

    // Check if file exists before uploading
    if (!await file.exists()) {
      throw Exception('File does not exist at path: ${file.path}');
    }

    // Check file size
    final fileSize = await file.length();
    print("File exists: ${file.path}, size: $fileSize bytes");

    try {
      final ref = _firebaseStorage
          .ref()
          .child('users')
          .child(user.uid)
          .child('recordings')
          .child('$recordingId.m4a');
      print("Uploading to Firebase path: users/${user.uid}/recordings/$recordingId.m4a");

      final taskSnapshot = await ref.putFile(file);
      final downloadUrl = await taskSnapshot.ref.getDownloadURL();
      print("Upload completed. Download URL: $downloadUrl");
      return downloadUrl;
    } on FirebaseException catch (e) {
      print("Firebase Storage error: ${e.code} - ${e.message}");
      throw Exception('Firebase Storage upload failed: ${e.message}');
    } catch (e) {
      print("Upload error: $e");
      rethrow;
    }
  }

  @override
  Future<void> downloadRecording(String cloudUrl, String localPath) async {
    final ref = _firebaseStorage.refFromURL(cloudUrl);
    final file = File(localPath);
    await ref.writeToFile(file);
  }

  @override
  Future<void> deleteFromStorage(String cloudUrl) async {
    final ref = _firebaseStorage.refFromURL(cloudUrl);
    await ref.delete();
  }

  @override
  Stream<double> getUploadProgress(String recordingId) {
    // Implementation would require tracking upload tasks
    // This is a simplified version
    return Stream.value(1.0);
  }

  @override
  Stream<double> getDownloadProgress(String recordingId) {
    // Implementation would require tracking download tasks
    // This is a simplified version
    return Stream.value(1.0);
  }

  UserResponse _mapFirebaseUserToUserResponse(firebase_auth.User firebaseUser) {
    return UserResponse(
      id: firebaseUser.uid,
      email: firebaseUser.email!,
      displayName: firebaseUser.displayName,
      photoUrl: firebaseUser.photoURL,
      createdAt: (firebaseUser.metadata.creationTime ?? DateTime.now()).toIso8601String(),
      lastLoginAt: firebaseUser.metadata.lastSignInTime?.toIso8601String(),
    );
  }
}
