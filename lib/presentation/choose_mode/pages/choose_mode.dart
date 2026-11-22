import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_spotify_clone/common/widgets/button/basic_app_button.dart';
import 'package:flutter_spotify_clone/core/configs/assets/app_images.dart';
import 'package:flutter_spotify_clone/core/configs/assets/app_vectors.dart';
import 'package:flutter_spotify_clone/presentation/auth/pages/signup_or_siginin.dart';
import 'package:flutter_spotify_clone/presentation/choose_mode/bloc/theme_cubit.dart';
import 'package:flutter_spotify_clone/presentation/choose_mode/widgets/select_mode_button.dart';
import 'package:flutter_svg/svg.dart';

class ChooseModePage extends StatelessWidget {
  const ChooseModePage({super.key});

  void _navigateToSignUpOrSignInPage(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (BuildContext context) => const SignupOrSigininPage(),
      ),
    );
  }

  void _handleClickDarkMode(BuildContext context) {
    context.read<ThemeCubit>().updateTheme(ThemeMode.dark); // storage
  }

  void _handleClickLightMode(BuildContext context) {
    context.read<ThemeCubit>().updateTheme(ThemeMode.light); // storage
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // backgroundColor: AppColors.background,
      body: Stack(
        children: [
          // Layer 1: Background Image
          Container(
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage(AppImages.chooseModeBG),
                fit: BoxFit.cover,
              ),
            ),
          ),
          Container(color: Colors.black.withValues(alpha: 0.7)),

          // Layer 2: Content
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 60, horizontal: 40),
            child: Column(
              children: [
                // 2.1 Logo
                Align(
                  alignment: Alignment.topCenter,
                  child: SvgPicture.asset(AppVectors.logo),
                ),
                const Spacer(),

                // 2.2 Title
                const Text(
                  "Choose Mode",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                    fontSize: 18,
                  ),
                ),
                const SizedBox(height: 40),

                // 2.3 Select Mode
                BlocBuilder<ThemeCubit, ThemeMode>(
                  builder: (context, state) => Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      SelectModeButton(
                        iconPath: AppVectors.moon,
                        title: "Dark Mode",
                        onTap: () => _handleClickDarkMode(context),
                        isSelected: state == ThemeMode.dark,
                      ),
                      const SizedBox(width: 60),
                      SelectModeButton(
                        iconPath: AppVectors.sun,
                        title: "Light Mode",
                        onTap: () => _handleClickLightMode(context),
                        isSelected: state == ThemeMode.light,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 50),

                // 2.4 Button
                BasicAppButton(
                  onPressed: () => _navigateToSignUpOrSignInPage(context),
                  title: "Continue",
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
