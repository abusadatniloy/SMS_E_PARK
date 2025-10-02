import 'package:flutter/material.dart';
import 'package:flutter_onboarding_slider/flutter_onboarding_slider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:sms_e_park/app_theme.dart';
import 'package:sms_e_park/routes.dart';

import '../auth/application/auth_application.dart';
import '../auth/presentation/controller.dart';
import '../auth/presentation/pages/login_page.dart';

class OnboardingPage extends ConsumerStatefulWidget {
  const OnboardingPage({super.key});

  @override
  ConsumerState createState() => _OnboardingPageState();
}

class _OnboardingPageState extends ConsumerState<OnboardingPage> {

  @override
  void initState() {
    super.initState();
    _pageNavigate();
  }

  Future<void> _pageNavigate() async {
    final isUserLoggedIn =
    await ref.read(authApplicationProvider).isUserLoggedIn();

    if (isUserLoggedIn && mounted) {
      final user = await ref.read(authApplicationProvider).getUser();
      if (user != null) {
        if (user.name.isEmpty) {
          ref.read(userNameExistStateProvider.notifier).state = false;
          ref.read(currentRouteStateProvider.notifier).state =
              AppRoute.userAccount;
          ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
              content: Text(
                  'THANK YOU FOR USING SMSEPARK - PLEASE ENTER YOUR INFORMATION')));
          context.pushReplacementNamed(AppRoute.userAccount.name);
        } else {
          ref.read(userNameExistStateProvider.notifier).state = true;
          ref.read(currentRouteStateProvider.notifier).state =
              AppRoute.addParking;
          context.pushReplacementNamed(AppRoute.addParking.name);
        }
      }
    }
  }

  @override
  Widget build(BuildContext context) {

    return  Scaffold(
      body: OnBoardingSlider(
        finishButtonText: 'Enter Pin',
        onFinish: () {
          context.goNamed(AppRoute.login.name);
        },
        finishButtonStyle: FinishButtonStyle(
          backgroundColor: context.getColorScheme().primary,
        ),
        skipTextButton: Text(
          'Skip',
          style: TextStyle(
            fontSize: 16,
            color: context.getColorScheme().inverseSurface,
            fontWeight: FontWeight.w600,
          ),
        ),

        trailingFunction: () {
          context.goNamed(AppRoute.login.name);
        },
        controllerColor: context.getColorScheme().primary,
        totalPage: 3,
        headerBackgroundColor: Colors.white,
        pageBackgroundColor: Colors.white,
        background: [
          Image.asset(
            'assets/images/onboarding_1.png',
            height: 400,
          ),
          Image.asset(
            'assets/images/onboarding_2.png',
            height: 400,
          ),
          Image.asset(
            'assets/images/onboarding_3.png',
            height: 400,
          ),
        ],
        speed: 1.8,
        pageBodies: [
          Container(
            alignment: Alignment.center,
            width: MediaQuery.of(context).size.width,
            padding: const EdgeInsets.symmetric(horizontal: 40),
            child: const Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: <Widget>[
                SizedBox(
                  height: 480,
                ),
                Text(
                  'Convenience',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 24.0,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                SizedBox(
                  height: 20,
                ),
                Text(
                  'Residents can easily obtain permits for their guests, making the process quick and hassle-free.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.black26,
                    fontSize: 18.0,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
          Container(
            alignment: Alignment.center,
            width: MediaQuery.of(context).size.width,
            padding: const EdgeInsets.symmetric(horizontal: 40),
            child: const Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: <Widget>[
                SizedBox(
                  height: 480,
                ),
                Text(
                  'Security',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 24.0,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                SizedBox(
                  height: 20,
                ),
                Text(
                  'Our 24/7 monitoring and parking control services ensure that only authorized vehicles occupy your valuable parking spaces.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.black26,
                    fontSize: 18.0,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
          Container(
            alignment: Alignment.center,
            width: MediaQuery.of(context).size.width,
            padding: const EdgeInsets.symmetric(horizontal: 40),
            child: const Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: <Widget>[
                SizedBox(
                  height: 480,
                ),
                Text(
                  'Enter Pin',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 24.0,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                SizedBox(
                  height: 20,
                ),
                Text(
                  'Keep your residents happy and reduce complaints by offering a reliable, organized parking solution.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.black26,
                    fontSize: 18.0,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}


