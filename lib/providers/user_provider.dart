import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../services/user_session.dart';

final userIdProvider = FutureProvider<String?>((ref) async {
  return await UserSession.userId;
});
