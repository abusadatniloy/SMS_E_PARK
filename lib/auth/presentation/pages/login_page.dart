import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:sms_e_park/app_theme.dart';
import 'package:sms_e_park/auth/presentation/controller.dart';
import 'package:sms_e_park/core/widgets/loading_dialog.dart';
import 'package:sms_e_park/routes.dart';

import '../../application/auth_application.dart';

final userNameExistStateProvider = StateProvider<bool>((ref) {
  return true;
});

class LoginPage extends ConsumerStatefulWidget {
  const LoginPage({super.key});

  @override
  ConsumerState createState() => _LoginPageState();
}

class _LoginPageState extends ConsumerState<LoginPage> {
  final _formKey = GlobalKey<FormState>();
  var _pinNo = '';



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
    ref.listen(loginNotifierProvider, (_, state) {
      state.when(
        data: (data) {
          if (data != null && data) {
            context.pop();
            _pageNavigate();
          }
        },
        error: (err, stack) {
          context.pop();
          ScaffoldMessenger.of(context)
              .showSnackBar(SnackBar(content: Text(err.toString())));
        },
        loading: () => LoadingDialog.show(context),
      );
    });
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Center(
            child: Form(
              key: _formKey,
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Stack(
                  children: [
                    Positioned(top:0, bottom: 50, left: 0, right: 0, child: Image.asset('assets/images/login_background_image.png', fit: BoxFit.fill,)),
                    Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const SizedBox(
                          height: 80,
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 40.0),
                          child: Image.asset('assets/icons/app_logo_one.png', scale: 2.5,),
                        ),
                        const SizedBox(
                          height: 80,
                        ),
                        Text(
                          'Welcome back',
                          style: context.getTextTheme().headlineLarge?.copyWith(
                                color: context.getColorScheme().inverseSurface,
                              ),
                        ),
                        const SizedBox(
                          height: 24,
                        ),
                        Text('Please enter your pin.',
                            style: context.getTextTheme().bodyMedium?.copyWith(
                                color: context
                                    .getColorScheme()
                                    .inverseSurface
                                    .withOpacity(.6))),
                        const SizedBox(
                          height: 60,
                        ),
                        Row(
                          children: [
                            Text(
                              'Enter Pin No',
                              style: context.getTextTheme().labelSmall,
                            ),
                          ],
                        ),
                        const SizedBox(
                          height: 4,
                        ),
                        PasswordField(
                          savePinNo: (pinNo) {
                            _pinNo = pinNo;
                          },
                        ),
                        const SizedBox(
                          height: 16,
                        ),
                        Row(
                          children: [
                            GestureDetector(
                                onTap: () {},
                                child: Text(
                                  'Forgot Pin',
                                  style: context
                                      .getTextTheme()
                                      .labelMedium
                                      ?.copyWith(color: const Color(0xff1699F3)),
                                )),
                          ],
                        ),
                        const SizedBox(
                          height: 16,
                        ),
                        SizedBox(
                            width: double.infinity,
                            height: 50,
                            child: ElevatedButton(
                                onPressed: () {
                                  if (_formKey.currentState?.validate() ?? false) {
                                    _formKey.currentState?.save();
                                    ref.read(loginNotifierProvider.notifier).login(_pinNo);
                                  }
                                },
                                child: const Text(
                                  'Log in',
                                ))),
                        const SizedBox(
                          height: 40,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class PasswordField extends StatefulWidget {
  const PasswordField({super.key, required this.savePinNo});

  final Function(String) savePinNo;

  @override
  _PasswordFieldState createState() => _PasswordFieldState();
}

class _PasswordFieldState extends State<PasswordField> {
  bool _obscureText = true;

  void _togglePasswordVisibility() {
    setState(() {
      _obscureText = !_obscureText;
    });
  }

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      validator: (value) {
        if (value == null || value.isEmpty) {
          return 'Please enter your pin no';
        }
        return null;
      },
      onSaved: (pinNo) {
        widget.savePinNo(pinNo ?? '');
      },
      obscureText: _obscureText,
      textAlign: TextAlign.center,
      decoration: InputDecoration(
        contentPadding: const EdgeInsets.only(top: 15, left: 40),
        suffixIcon: IconButton(
          icon: Icon(
            _obscureText ? Icons.visibility : Icons.visibility_off,
          ),
          onPressed: _togglePasswordVisibility,
        ),
      ),
    );
  }
}
