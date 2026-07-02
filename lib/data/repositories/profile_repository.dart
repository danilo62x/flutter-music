import '../../domain/models/user_profile.dart';
import '../seed/seed_data.dart';

/// Provides the signed-in listener's profile (seeded synchronously).
class ProfileRepository {
  const ProfileRepository();

  UserProfile seedProfile() => SeedData.profile;
}
