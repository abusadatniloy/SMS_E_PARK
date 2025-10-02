import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:sms_e_park/app_theme.dart';
import 'package:sms_e_park/auth/presentation/pages/login_page.dart';

import '../auth/application/auth_application.dart';
import '../routes.dart';

class HomePage extends ConsumerStatefulWidget {
  final Widget child;

  const HomePage({super.key, required this.child});

  @override
  ConsumerState createState() => _HomePageState();
}

class _HomePageState extends ConsumerState<HomePage> {
  late StreamSubscription<bool?> logoutSubscription;

  @override
  void initState() {
    super.initState();
    logoutSubscription = ref
        .read(authApplicationProvider)
        .logOutStream()
        .listen((isLogOutRequest) {
      if (isLogOutRequest == true) {
        context.go('/');
      }
    });
  }

  @override
  void dispose() {
    logoutSubscription.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final user = ref.watch(userProvider).value;
    final currentRoute = ref.watch(currentRouteStateProvider);
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title:

            Row(
              // crossAxisAlignment: CrossAxisAlignment.start,
              children: [
              Column(
                children: [
                  SvgPicture.asset('assets/icons/ePark_app_logo.svg'),
                  Builder(
                      builder: (context) {
                        return GestureDetector(
                            onTap: (){
                              Scaffold.of(context).openDrawer();
                            },
                            child: const Icon(Icons.menu_outlined));
                      }
                  ),
                ],
              ),
              const SizedBox(width:  12,),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    user?.buildingName ?? '',
                    style: context
                        .getTextTheme()
                        .headlineMedium
                        ?.copyWith(color: context.getColorScheme().onPrimary),
                  ),
                  Text(
                    _getAppBarTitle(currentRoute),
                    style: context
                        .getTextTheme()
                        .bodyMedium
                        ?.copyWith(color: context.getColorScheme().onPrimary),
                  ),

                 const SizedBox(height: 8,)

                ],
              ),
              const Spacer(),

              Column(
                children: [
                  TextButton(
                    onPressed: () {   ref.read(authApplicationProvider).logOut(); },
                    style: TextButton.styleFrom(padding: EdgeInsets.zero),
                    child: Text(
                      'Log out',
                      style: context
                          .getTextTheme()
                          .labelMedium
                          ?.copyWith(color: context.getColorScheme().onPrimary),
                    ),
                  ),
                 const SizedBox(height: 30,)
                ],
              ),

            ],)

      ,
        toolbarHeight: 100,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      drawer: Drawer(
        backgroundColor: context.getColorScheme().primaryContainer,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            DrawerHeader(
              decoration: const BoxDecoration(color: Color(0xffDFFFE8)),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Image.asset(
                    'assets/icons/app_logo_one.png',
                    scale: 3,
                  ),
                  const SizedBox(
                    height: 4,
                  ),
                  Row(
                    children: [
                      user?.buildingImage != null &&
                              user!.buildingImage.isNotEmpty
                          ? Image.network(
                              user.buildingImage,
                              scale: 3,
                            )
                          : Image.asset(
                              'assets/icons/default_building.png',
                              scale: 2,
                            ),
                      const SizedBox(
                        width: 6,
                      ),
                      Expanded(
                          child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            user?.buildingName ?? '',
                            style: context.getTextTheme().titleMedium,
                          ),
                          Text(
                            user?.corporateNumber ?? '',
                            style: context.getTextTheme().labelSmall,
                          ),
                          Text(
                            user?.buildingAddress ?? '',
                            style: context.getTextTheme().labelSmall,
                          ),
                        ],
                      ))
                    ],
                  )
                ],
              ),
            ),
            const SizedBox(
              height: 40,
            ),
            DrawerItem(
              itemName: 'Rules',
              onClick: () {
                ref.read(currentRouteStateProvider.notifier).state =
                    AppRoute.rules;
                context.goNamed(AppRoute.rules.name);
              },
            ),
            const SizedBox(
              height: 10,
            ),
            DrawerItem(
              itemName: 'Visitor\'s Parking',
              onClick: () {
                final userNameExist = ref.read(userNameExistStateProvider);
                if (!userNameExist) {
                  showDialog(
                      context: context,
                      builder: (context) => AlertDialog(
                            title: const Text('Alert!'),
                            content: const Text(
                                'THANK YOU FOR USING SMSEPARK - PLEASE GO TO MY ACCOUNT AND ENTER YOUR INFORMATION.'),
                            actions: [
                              TextButton(
                                  onPressed: () {
                                    context.pop();
                                  },
                                  child: const Text('Ok'))
                            ],
                          ));
                } else {
                  ref.read(currentRouteStateProvider.notifier).state =
                      AppRoute.addParking;
                  context.goNamed(AppRoute.addParking.name);
                }
              },
            ),
            const SizedBox(
              height: 10,
            ),
            DrawerItem(
              itemName: 'My Account',
              onClick: () {
                ref.read(currentRouteStateProvider.notifier).state =
                    AppRoute.userAccount;
                context.goNamed(AppRoute.userAccount.name);
              },
            ),
            const SizedBox(
              height: 10,
            ),
            DrawerItem(
              itemName: 'Previous Parking',
              onClick: () {
                ref.read(currentRouteStateProvider.notifier).state =
                    AppRoute.parkingReport;
                context.goNamed(AppRoute.parkingReport.name);
              },
            ),
            const Spacer(),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 40.0),
              child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10))),
                  onPressed: () {
                    ref.read(authApplicationProvider).logOut();
                  },
                  child: const Text('Log Out')),
            ),
            const SizedBox(
              height: 50,
            )
          ],
        ),
      ),
      body: widget.child,
    );
  }
}

String _getAppBarTitle(AppRoute? route) {
  if (route == AppRoute.addParking) {
    return 'Visitor\'s Parking';
  } else if (route == AppRoute.parkingReport) {
    return 'Previous Parking';
  } else if (route == AppRoute.userAccount) {
    return 'My Account';
  } else if (route == AppRoute.rules) {
    return 'Rules';
  } else {
    return '';
  }
}

class DrawerItem extends StatelessWidget {
  final String itemName;
  final Function() onClick;

  const DrawerItem({super.key, required this.itemName, required this.onClick});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 40),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15.0), // Rounded corners
        // Border color
      ),
      child: ListTile(
          title: Text(
            itemName,
            style: context
                .getTextTheme()
                .titleMedium
                ?.copyWith(color: context.getColorScheme().primary),
          ),
          dense: true,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
          contentPadding: const EdgeInsets.symmetric(horizontal: 20),
          trailing: Icon(
            Icons.arrow_forward_ios,
            color: context.getColorScheme().primary,
            size: 15,
          ),
          onTap: () {
            context.pop();
            onClick();
          }),
    );
  }
}

