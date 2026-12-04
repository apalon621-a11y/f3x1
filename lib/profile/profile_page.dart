import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:lessons3month/profile/profile_header.dart';
import 'package:lessons3month/route/auto_router.dart';

/// Страница профиля: показывает данные через Text.
@RoutePage()
class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  // TODO(profile-model): временные данные.
  // Здесь подключите свою модель профиля: берите значения из модели
  // вместо этих строк, а в _openEditPage() сохраняйте новые значения в модель.
  String username = 'username';
  String email = 'user@example.com';
  String phone = '+996 555 123 456';
  String password = 'password123';

  /// Открывает страницу редактирования и ждёт, что она вернёт после Save.
  Future<void> _openEditPage() async {
    final result = await context.pushRoute<Map<String, String>>(
      EditProfileRoute(
        username: username,
        email: email,
        phone: phone,
        password: password,
      ),
    );

    // Если пользователь ушёл без сохранения, ничего не меняем.
    if (!mounted || result == null) return;

    setState(() {
      // TODO(profile-model): здесь сохраните изменения в свою модель.
      username = result['username']!;
      email = result['email']!;
      phone = result['phone']!;
      password = result['password']!;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          children: [
            const ProfileHeader(title: 'Profile'),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 32),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildField('Username', username),
                  _buildField('Email Id', email),
                  _buildField('Phone Number', phone),
                  // Пароль не показываем, только точки.
                  _buildField('Password', '••••••••'),
                  const SizedBox(height: 20),
                  Center(
                    child: ProfileButton(
                      text: 'Update',
                      onPressed: _openEditPage,
                    ),
                  ),
                  const SizedBox(height: 32),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Подпись + значение в рамке (только для чтения).
  Widget _buildField(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ProfileLabel(label),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              border: Border.all(color: Colors.grey),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(value),
          ),
        ],
      ),
    );
  }
}
