import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sms_e_park/core/widgets/highlight_container.dart';

import '../../app_theme.dart';
import '../../parking/data/info_remote_repository.dart';
import 'async_value_widget.dart';

class UserParkingInfoWidget extends ConsumerWidget {
  const UserParkingInfoWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final infoState = ref.watch(infoProvider);
    return Container(
      height: 90,
      padding: appContainerPadding,
      decoration: appContainerBoxDecoration,
      child: AsyncValueWidget(
          value: infoState,
          child: (info) {
            return Stack(
              children: [
                const HighlightContainer(child: SizedBox()),
                Positioned(
                  top: 0,
                  left: 0,
                  right: 0,
                  bottom: 0,
                  child: Row(
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const SizedBox(
                            width: 72,
                            height: 20,
                          ),
                          Text(
                            'Allocated',
                            style: context.getTextTheme().labelSmall,
                          ),
                          Text(
                            'Used',
                            style: context.getTextTheme().labelSmall,
                          ),
                        ],
                      ),
                      Expanded(
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Day',
                                    style: context.getTextTheme().labelSmall,
                                  ),
                                  const SizedBox(
                                    height: 4,
                                  ),
                                  Text(
                                    info.allocateDay.toString(),
                                    style: context
                                        .getTextTheme()
                                        .labelSmall
                                        ?.copyWith(color: const Color(0xff8181A5)),
                                  ),
                                  Text(
                                    info.takenDay.toString(),
                                    style: context
                                        .getTextTheme()
                                        .labelSmall
                                        ?.copyWith(color: const Color(0xff8181A5)),
                                  ),
                                ],
                              ),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Night',
                                    style: context.getTextTheme().labelSmall,
                                  ),
                                  const SizedBox(
                                    height: 4,
                                  ),
                                  Text(
                                    info.allocateNight.toString(),
                                    style: context
                                        .getTextTheme()
                                        .labelSmall
                                        ?.copyWith(color: const Color(0xff8181A5)),
                                  ),
                                  Text(
                                    info.takenNight.toString(),
                                    style: context
                                        .getTextTheme()
                                        .labelSmall
                                        ?.copyWith(color: const Color(0xff8181A5)),
                                  ),
                                ],
                              ),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    '24 Hour',
                                    style: context.getTextTheme().labelSmall,
                                  ),
                                  const SizedBox(
                                    height: 4,
                                  ),
                                  Text(
                                    info.allocateAllDay.toString(),
                                    style: context
                                        .getTextTheme()
                                        .labelSmall
                                        ?.copyWith(color: const Color(0xff8181A5)),
                                  ),
                                  Text(
                                    info.takenAllDay.toString(),
                                    style: context
                                        .getTextTheme()
                                        .labelSmall
                                        ?.copyWith(color: const Color(0xff8181A5)),
                                  ),
                                ],
                              ),
                            ],
                          )),
                      const SizedBox(
                        width: 40,
                      )
                    ],
                  ),
                )
              ],
            );
          }),
    );
  }
}