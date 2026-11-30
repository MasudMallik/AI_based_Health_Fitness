import 'package:flutter/material.dart';

const Color _teal = Color(0xFF00A896);
const Color _emerald = Color(0xFF02C39A);

class UserProfileAvatar extends StatelessWidget {
  const UserProfileAvatar({
    this.fullName,
    this.photoUrl,
    this.onTap,
    this.size = 42,
    super.key,
  });

  final String? fullName;
  final String? photoUrl;
  final VoidCallback? onTap;
  final double size;

  String? get _initial {
    final trimmedName = fullName?.trim();
    if (trimmedName == null || trimmedName.isEmpty) return null;

    final firstName = trimmedName.split(RegExp(r'\s+')).first;
    final runes = firstName.runes;
    if (runes.isEmpty) return null;
    return String.fromCharCode(runes.first).toUpperCase();
  }

  @override
  Widget build(BuildContext context) {
    final initial = _initial;
    final imageUrl = photoUrl?.trim();
    final hasPhoto = imageUrl != null && imageUrl.isNotEmpty;

    return Semantics(
      button: onTap != null,
      label: 'প্রোফাইল',
      child: SizedBox(
        width: size,
        height: size,
        child: Material(
          color: Colors.transparent,
          shape: const CircleBorder(),
          child: InkWell(
            onTap: onTap,
            customBorder: const CircleBorder(),
            child: Container(
              padding: const EdgeInsets.all(2),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: const LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [_teal, _emerald],
                ),
                border: Border.all(color: Colors.white, width: 1.5),
                boxShadow: const [
                  BoxShadow(
                    color: Color(0x260F172A),
                    blurRadius: 9,
                    offset: Offset(0, 3),
                  ),
                ],
              ),
              child: ClipOval(
                child: hasPhoto
                    ? Image.network(
                        imageUrl,
                        fit: BoxFit.cover,
                        loadingBuilder: (context, child, progress) =>
                            progress == null ? child : _fallback(initial),
                        errorBuilder: (context, error, stackTrace) {
                          debugPrint('প্রোফাইল ছবি লোড করা যায়নি।');
                          return _fallback(initial);
                        },
                      )
                    : _fallback(initial),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _fallback(String? initial) {
    return Container(
      alignment: Alignment.center,
      decoration: const BoxDecoration(
        shape: BoxShape.circle,
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [_teal, _emerald],
        ),
      ),
      child: initial == null
          ? Icon(Icons.person_rounded, color: Colors.white, size: size * 0.62)
          : Text(
              initial,
              style: TextStyle(
                color: Colors.white,
                fontSize: size * 0.46,
                fontWeight: FontWeight.w800,
                height: 1,
              ),
            ),
    );
  }
}
