import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movie_app/feature/models/user_model.dart';
import 'package:movie_app/core/resourses/widget/custom_elevated_buttom.dart';
import 'package:movie_app/core/routers.dart';
import '../authentication/presentation/cubit/auth_cubit.dart';
class ProfileTab extends StatefulWidget {
  const ProfileTab({super.key});

  @override
  State<ProfileTab> createState() => _ProfileTabState();
}

class _ProfileTabState extends State<ProfileTab> {

  void _listener(BuildContext context, AuthState state) {
    if (state is AuthLoggedOut) {
      Navigator.pushReplacementNamed(context, AppRoutes.login);
    }
  }

  void _logout() async {
    BlocProvider.of<AuthCubit>(context).logout();
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<AuthCubit, AuthState>(
      listener: _listener,
      child: Scaffold(
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                UserModel.currentUser?.name ?? "Guest User",
                style: const TextStyle(fontSize: 20, color: Colors.white),
              ),
              const SizedBox(height: 8),
              Text(
                UserModel.currentUser?.email ?? "No Email",
                style: const TextStyle(fontSize: 16, color: Colors.grey),
              ),
              const SizedBox(height: 40),

              CustomElevatedButton(
                text: "Logout",
                onPress: _logout,
              ),
            ],
          ),
        ),
      ),
    );
  }
}