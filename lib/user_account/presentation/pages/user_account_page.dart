import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:sms_e_park/app_theme.dart';
import 'package:sms_e_park/core/widgets/app_text_field.dart';
import 'package:sms_e_park/core/widgets/async_value_widget.dart';

import '../../../auth/application/auth_application.dart';
import '../../../core/widgets/error_container_widget.dart';
import '../../../core/widgets/loading_dialog.dart';
import '../../../core/widgets/user_info_widget.dart';
import '../../../core/widgets/user_parking_info_widget.dart';
import '../../data/user_account_remote_repository.dart';
import '../../domain/models.dart';

class UserAccountPage extends ConsumerStatefulWidget {
  const UserAccountPage({super.key});

  @override
  ConsumerState createState() => _UserAccountPageState();
}

class _UserAccountPageState extends ConsumerState<UserAccountPage> {
  final _formKey = GlobalKey<FormState>();
  UserAccount? _userAccount, _rawAccount;
  var _pinId = '';

  @override
  Widget build(BuildContext context) {
    final accountInfoState = ref.watch(userAccountFetchProvider);
    return Scaffold(
      body: AsyncValueWidget(
        value: accountInfoState,
        child: (account) {
          _userAccount = account;
          _rawAccount = account;
          return Form(
            key: _formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const ErrorContainerWidget(
                  errorText: '',
                ),
                Expanded(
                  child: SingleChildScrollView(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                          vertical: 12.0, horizontal: 24),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          UserInfoWidget(
                            account: account,
                          ),
                          const SizedBox(
                            height: 12,
                          ),
                          const UserParkingInfoWidget(),
                          const SizedBox(height: 12,),
                          Flexible(
                            child: Container(

                              padding: appContainerPadding,
                              decoration: appContainerBoxDecoration,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Text(
                                    'Your information',
                                    style: context.getTextTheme().titleSmall,
                                  ),
                                  const SizedBox(
                                    height: 2,
                                  ),
                                  Text(
                                    'Name*',
                                    style: context.getTextTheme().labelSmall,
                                  ),
                                  const SizedBox(
                                    height: 2,
                                  ),
                                  AppTextField(
                                    errorText: 'Please type name',
                                    value: _userAccount!.name,
                                    onSaved: (value) {
                                      _userAccount =
                                          _userAccount!.copyWith(name: value!);
                                    },
                                  ),
                                  const SizedBox(
                                    height: 8,
                                  ),
                                  Text(
                                    'Phone*',
                                    style: context.getTextTheme().labelSmall,
                                  ),
                                  const SizedBox(
                                    height: 2,
                                  ),
                                  AppTextField(
                                    inputType: TextInputType.phone,
                                    validator: (value) {
                                      if (value == null || value.isEmpty) {
                                        return 'Please type phone number';
                                      }
                                      if (value.length < 10) {
                                        return 'Invalid phone number';
                                      }

                                      return null;
                                    },
                                    maxLength: 10,
                                    value: _userAccount!.phone,
                                    onSaved: (value) {
                                      _userAccount =
                                          _userAccount!.copyWith(phone: value!);
                                    },
                                  ),
                                  const SizedBox(
                                    height: 8,
                                  ),
                                  Text(
                                    'Email*',
                                    style: context.getTextTheme().labelSmall,
                                  ),
                                  const SizedBox(
                                    height: 2,
                                  ),
                                  AppTextField(
                                    validator: (value) {
                                      if (value == null || value.isEmpty) {
                                        return 'Please type email address';
                                      }

                                      final emailRegex = RegExp(
                                          r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$');

                                      if (!emailRegex.hasMatch(value)) {
                                        return 'Invalid email address';
                                      }

                                      return null;
                                    },
                                    inputType: TextInputType.emailAddress,
                                    value: _userAccount!.email,
                                    onSaved: (value) {
                                      _userAccount =
                                          _userAccount!.copyWith(email: value!);
                                    },
                                  ),
                                  const SizedBox(
                                    height: 8,
                                  ),
                                  Text(
                                    'Pin No',
                                    style: context.getTextTheme().labelSmall,
                                  ),
                                  const SizedBox(
                                    height: 2,
                                  ),
                                  AppTextField(
                                    maxLength: 5,
                                    onSaved: (value) {
                                      _pinId = value ?? '';
                                    },
                                  ),
                                  const SizedBox(
                                    height: 4,
                                  ),

                                  const SizedBox(
                                    height: 20,
                                  ),
                                ],
                              ),
                            ),
                          ),
                          const SizedBox(height: 12,),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              TextButton(onPressed: (){}, child:  Text('Reset', style: context.getTextTheme().labelLarge?.copyWith(color: Colors.black54))),
                              SizedBox(
                                child: ElevatedButton(
                                    onPressed: () async {
                                      if (_formKey.currentState?.validate() ??
                                          false) {
                                        _formKey.currentState?.save();
                                        if (_userAccount == _rawAccount) {
                                          ScaffoldMessenger.of(context)
                                              .showSnackBar(const SnackBar(
                                                  content: Text(
                                                      'You did not make any change')));
                                          return;
                                        }
                                        LoadingDialog.show(context);

                                        final result = await ref
                                            .read(
                                                userAccountRemoteRepositoryProvider)
                                            .saveUserAccount(
                                                _userAccount!, _pinId);

                                        context.pop();

                                        if (result.hasError) {
                                          ScaffoldMessenger.of(context)
                                              .showSnackBar(SnackBar(
                                            content:
                                                Text(result.error.toString()),
                                            backgroundColor:
                                                context.getColorScheme().error,
                                          ));
                                        } else {
                                          ref
                                              .read(authApplicationProvider)
                                              .logOut();
                                        }
                                      }
                                    },
                                    child: const Text('Submit')),
                              ),
                            ],
                          )
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}






