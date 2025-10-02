import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../app_theme.dart';
import '../../auth/application/auth_application.dart';
import '../../user_account/data/user_account_remote_repository.dart';
import '../../user_account/domain/models.dart';
import 'async_value_widget.dart';

class UserInfoWidget extends ConsumerWidget {
  final UserAccount? account;

  const UserInfoWidget({super.key, this.account});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(userProvider).value;
    if (account == null) {
      final accountInfoState = ref.watch(userAccountFetchProvider);
      return AsyncValueWidget(
          value: accountInfoState,
          child: (account) =>
              _buildUserInfoWidget(context, account, user?.corporateNumber));
    } else {
      return _buildUserInfoWidget(context, account!, user?.corporateNumber);
    }
  }

  Container _buildUserInfoWidget(
      BuildContext context, UserAccount account, String? corporateNumber) {
    return Container(
      padding: appContainerPadding,
      decoration: appContainerBoxDecoration,
      child: Row(
        // mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Container(
            height: 38,
            width: 38,
            decoration: BoxDecoration(
                color: context.getColorScheme().secondaryContainer,
                borderRadius: BorderRadius.circular(5)),
          ),
          const SizedBox(
            width: 32,
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                account.name,
                style: context.getTextTheme().bodyMedium,
              ),
              Text(
                account.email,
                style: context
                    .getTextTheme()
                    .labelSmall
                    ?.copyWith(color: Colors.black54),
              ),
            ],
          ),
          const SizedBox(
            width: 32,
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                corporateNumber ?? '',
                style: context.getTextTheme().bodyMedium,
              ),
              Text(
                account.phone,
                style: context
                    .getTextTheme()
                    .labelSmall
                    ?.copyWith(color: Colors.black54),
              ),
            ],
          ),
        ],
      ),
    );
  }
}