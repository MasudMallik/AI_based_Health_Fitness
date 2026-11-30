class UserProfile {
  const UserProfile({
    this.fullName,
    this.email,
    this.age,
    this.fitnessGoal,
    this.photoUrl,
    this.isLocalPreview = false,
  });

  final String? fullName;
  final String? email;
  final int? age;
  final String? fitnessGoal;
  final String? photoUrl;
  final bool isLocalPreview;
}
