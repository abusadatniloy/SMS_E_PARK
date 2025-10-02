import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:sms_e_park/app_theme.dart';
import 'package:sms_e_park/core/domain/name_id_model.dart';
import 'package:sms_e_park/core/utils/date_time_util.dart';
import 'package:sms_e_park/core/widgets/app_checkbox_form_field.dart';
import 'package:sms_e_park/core/widgets/app_dropdown.dart';
import 'package:sms_e_park/core/widgets/app_text_field.dart';
import 'package:sms_e_park/core/widgets/async_value_widget.dart';
import 'package:sms_e_park/core/widgets/error_container_widget.dart';
import 'package:sms_e_park/core/widgets/highlight_container.dart';
import 'package:sms_e_park/core/widgets/loading_dialog.dart';
import 'package:sms_e_park/parking/data/info_remote_repository.dart';
import 'package:sms_e_park/parking/data/make_remote_repository.dart';
import 'package:sms_e_park/parking/data/parking_for_remote_repository.dart';
import 'package:sms_e_park/parking/data/province_remote_repository.dart';
import 'package:sms_e_park/parking/domain/parking_for_model.dart';
import 'package:sms_e_park/parking/presetation/controller/add_visitor_parking_controller.dart';
import 'package:sms_e_park/routes.dart';

import '../../../core/widgets/user_info_widget.dart';
import '../../../core/widgets/user_parking_info_widget.dart';
import '../../../rules/presentation/rules_content_widget.dart';

class AddParkingPage extends ConsumerStatefulWidget {
  const AddParkingPage({super.key});

  @override
  ConsumerState createState() => _AddParkingPageState();
}

class _AddParkingPageState extends ConsumerState<AddParkingPage> {
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    final infoState = ref.watch(infoProvider);
    final state = ref.watch(addVisitorParkingProvider);

    return Scaffold(
      body: AsyncValueWidget(
        value: infoState,
        child: (info) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            ref.watch(addVisitorParkingProvider.notifier).onGetInfo(info);
          });
          return Form(
            key: _formKey,
            child: ListView(
              keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
              children: [
                const ErrorContainerWidget(errorText: ''),
                Padding(
                  padding: const EdgeInsets.symmetric(
                      vertical: 12.0, horizontal: 24),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const UserInfoWidget(),
                      const SizedBox(
                        height: 12,
                      ),
                      const UserParkingInfoWidget(),
                      const SizedBox(
                        height: 12,
                      ),
                      /*Container(
                        padding: appContainerPadding,
                        decoration: appContainerBoxDecoration,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Text(
                              'Guest vehicle information',
                              style: context.getTextTheme().titleSmall,
                            ),

                            const SizedBox(
                              height: 8,
                            ),

                            Text(
                              'Plate No.',
                              style: context.getTextTheme().labelMedium,
                            ),
                            const SizedBox(
                              height: 2,
                            ),
                            AppTextField(
                              errorText: 'Please type plate number',
                              onSaved: (value) {
                                ref
                                    .read(addVisitorParkingProvider.notifier)
                                    .onSavePlateNumber(value ?? '');
                              },
                            ),
                            const SizedBox(
                              height: 8,
                            ),
                            Text(
                              'Province',
                              style: context.getTextTheme().labelMedium,
                            ),
                            const SizedBox(
                              height: 2,
                            ),
                            Consumer(
                              builder: (BuildContext context, WidgetRef ref,
                                  Widget? child) {
                                final provincesState = ref.watch(provincesProvider);
                                return AsyncValueWidget(
                                    value: provincesState,
                                    child: (provinces) => AppDropdown<NameIdModel>(
                                        onText: (e) => e.name,
                                        onSelectValue: (value) {},
                                        errorText: 'Please select a province',
                                        onSaved: (value) {
                                          ref
                                              .read(
                                              addVisitorParkingProvider.notifier)
                                              .onSaveProvinceId(value!.id);
                                        },
                                        items: provinces));
                              },
                            ),

                            const SizedBox(
                              height: 8,
                            ),
                            Row(
                              children: [
                                Text(
                                  'Make :',
                                  style: context.getTextTheme().labelMedium,
                                ),
                                const Spacer(),
                                const AddMakeWidget()
                              ],
                            ),
                            const SizedBox(
                              height: 2,
                            ),
                            Consumer(
                              builder: (BuildContext context, WidgetRef ref,
                                  Widget? child) {
                                final carMakesState = ref.watch(carMakesProvider);
                                return AsyncValueWidget(
                                    value: carMakesState,
                                    child: (carMakes) => AppDropdown<NameIdModel>(
                                        onText: (e) => e.name,
                                        onSelectValue: (value) {},
                                        errorText: 'Please select a car make',
                                        onSaved: (value) {
                                          ref
                                              .read(
                                              addVisitorParkingProvider.notifier)
                                              .onSaveCarMakeId(value!.id);
                                        },
                                        items: carMakes));
                              },
                            ),
                            const SizedBox(
                              height: 8,
                            ),
                            Text(
                              'Model :',
                              style: context.getTextTheme().labelMedium,
                            ),
                            const SizedBox(
                              height: 2,
                            ),
                            AppTextField(
                              onSaved: (text) {
                                ref
                                    .read(addVisitorParkingProvider.notifier)
                                    .onSaveModelName(text!);
                              },
                            ),
                            const SizedBox(height: 20,)
                          ],
                        ),
                      ),*/
                      Container(
                        padding: appContainerPadding,
                        decoration: appContainerBoxDecoration,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Parking For',
                              style: context.getTextTheme().labelMedium,
                            ),
                            const SizedBox(
                              width: 2,
                            ),
                            Consumer(
                              builder: (BuildContext context, WidgetRef ref,
                                  Widget? child) {
                                final parkingForState =
                                    ref.watch(parkingForProvider);
                                return AsyncValueWidget(
                                    value: parkingForState,
                                    child: (list) => AppDropdown<ParkingFor>(
                                          onText: (model) {
                                            return model.name;
                                          },
                                          errorText:
                                              'Please select parking for',
                                          onSelectValue: (model) {
                                            ref
                                                .read(addVisitorParkingProvider
                                                    .notifier)
                                                .onChangeParkingFor(model);
                                            final endDayLimit = ref
                                                .read(addVisitorParkingProvider
                                                    .notifier)
                                                .calculateEndDateLimit();
                                            if (endDayLimit == null) {
                                              ScaffoldMessenger.of(context)
                                                  .showSnackBar(SnackBar(
                                                      content: Text(
                                                          'Sorry, no parking available for ${model.name}')));
                                            }
                                          },
                                          items: list,
                                        ));
                              },
                            ),
                            const SizedBox(
                              height: 12,
                            ),
                            HighlightContainer(
                                child: Text(
                              'Start',
                              style: context.getTextTheme().labelMedium,
                            )),
                            const SizedBox(
                              height: 8,
                            ),
                            Row(
                              children: [
                                Expanded(
                                    child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'Date',
                                      style: context.getTextTheme().labelMedium,
                                    ),
                                    const SizedBox(
                                      height: 2,
                                    ),
                                    GestureDetector(
                                        onTap: () async {
                                          final dateTime =
                                              await DateTimeUtil.openDatePicker(
                                                  context: context,
                                                  firstDate: DateTime.now(),
                                                  selectedDate: state
                                                      .visitorParking
                                                      .startDate);
                                          if (dateTime != null) {
                                            ref
                                                .read(addVisitorParkingProvider
                                                    .notifier)
                                                .onChangeStartDate(dateTime);
                                          }
                                        },
                                        child: AbsorbPointer(
                                          child: AppTextField(
                                            value: state
                                                    .visitorParking.startDate
                                                    ?.toDisplayText() ??
                                                '',
                                            errorText:
                                                'Please select start date',
                                            readOnly: true,
                                          ),
                                        )),
                                  ],
                                )),
                                const SizedBox(
                                  width: 30,
                                ),
                                Expanded(
                                    child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'Time',
                                      style: context.getTextTheme().labelMedium,
                                    ),
                                    const SizedBox(
                                      height: 4,
                                    ),
                                    LabelText(
                                        text: state.visitorParking.startTime),
                                  ],
                                )),
                              ],
                            ),
                            const SizedBox(
                              height: 12,
                            ),
                            HighlightContainer(
                                child: Text(
                              'End',
                              style: context.getTextTheme().labelMedium,
                            )),
                            const SizedBox(
                              height: 8,
                            ),
                            Row(
                              children: [
                                Expanded(
                                    child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'Date',
                                      style: context.getTextTheme().labelMedium,
                                    ),
                                    const SizedBox(
                                      height: 4,
                                    ),
                                    GestureDetector(
                                      onTap: state
                                              .visitorParking.parkingFor.isEmpty
                                          ? null
                                          : () async {
                                              bool isNight = state
                                                      .visitorParking.parkingFor
                                                      .toLowerCase() ==
                                                  'night';
                                              final endDayLimit = ref
                                                  .read(
                                                      addVisitorParkingProvider
                                                          .notifier)
                                                  .calculateEndDateLimit();
                                              if (endDayLimit == null) {
                                                ScaffoldMessenger.of(context)
                                                    .showSnackBar(SnackBar(
                                                        content: Text(
                                                            'Sorry, no parking available for ${state.visitorParking.parkingFor}')));
                                              } else {
                                                final dateTime =
                                                    await DateTimeUtil.openDatePicker(
                                                        context: context,
                                                        firstDate: state
                                                            .visitorParking
                                                            .startDate!
                                                            .add(Duration(
                                                                days: isNight
                                                                    ? 1
                                                                    : 0)),
                                                        selectedDate: state
                                                                .visitorParking
                                                                .endDate ??
                                                            state.visitorParking
                                                                .startDate!
                                                                .add(Duration(
                                                                    days: isNight
                                                                        ? 1
                                                                        : 0)),
                                                        endDate: endDayLimit);
                                                if (dateTime != null) {
                                                  ref
                                                      .read(
                                                          addVisitorParkingProvider
                                                              .notifier)
                                                      .onChangeEndDate(
                                                          dateTime);
                                                }
                                              }
                                            },
                                      child: AbsorbPointer(
                                        child: AppTextField(
                                          value: state.visitorParking.endDate
                                                  ?.toDisplayText() ??
                                              '',
                                          readOnly: true,
                                          errorText: 'Please select end date',
                                        ),
                                      ),
                                    )
                                  ],
                                )),
                                const SizedBox(
                                  width: 30,
                                ),
                                Expanded(
                                    child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'Time',
                                      style: context.getTextTheme().labelMedium,
                                    ),
                                    const SizedBox(
                                      height: 4,
                                    ),
                                    LabelText(
                                        text: state.visitorParking.endTime),
                                  ],
                                )),
                              ],
                            ),
                            const SizedBox(
                              height: 12,
                            ),
                            Text(
                              'No of Qty :',
                              style: context.getTextTheme().labelMedium,
                            ),
                            const SizedBox(
                              width: 2,
                            ),
                            LabelText(
                              text: state.visitorParking.noQty < 0
                                  ? ''
                                  : state.visitorParking.noQty.toString(),
                            ),
                            const SizedBox(
                              height: 12,
                            ),
                            Row(
                              children: [
                                Flexible(
                                  child: AppCheckboxFormField(
                                    initialValue:
                                        state.visitorParking.isReadRules,
                                    title: Text(
                                      'I Agree to',
                                      style: context.getTextTheme().labelMedium,
                                    ),
                                    validator: (value) {
                                      if (!value!) {
                                        return 'You must read rules and regulation';
                                      }
                                      return null;
                                    },
                                    onSaved: (value) {
                                      ref
                                          .read(addVisitorParkingProvider
                                              .notifier)
                                          .onSaveReadRules(value!);
                                    },
                                  ),
                                ),
                                TextButton(
                                    onPressed: () {
                                      showDialog(
                                          context: context,
                                          builder: (context) => AlertDialog(
                                            title: const Text('Rules & regulation'),
                                            content: const RulesContentWidget(),
                                            actions: [
                                              TextButton(
                                                  onPressed: () {
                                                    Navigator.of(context).pop();
                                                  },
                                                  child: const Text('ok'))
                                            ],
                                          ));
                                    },
                                    style: TextButton.styleFrom(padding: EdgeInsets.zero),
                                    child: Text(
                                      ' terms & condition',
                                      style: context
                                          .getTextTheme()
                                          .labelMedium
                                          ?.copyWith(color: const Color(0xff1699f3)),
                                    ))
                              ],
                            )
                          ],
                        ),
                      ),
                      Text(
                        'Suite No :',
                        style: context.getTextTheme().titleSmall,
                      ),
                      const SizedBox(
                        height: 4,
                      ),
                      LabelText(
                        text: info.suiteNo,
                      ),
                      const SizedBox(
                        height: 10,
                      ),
                      Text(
                        'Plate No :',
                        style: context.getTextTheme().titleSmall,
                      ),
                      const SizedBox(
                        height: 4,
                      ),
                      AppTextField(
                        errorText: 'Please type plate number',
                        onSaved: (value) {
                          ref
                              .read(addVisitorParkingProvider.notifier)
                              .onSavePlateNumber(value ?? '');
                        },
                      ),
                      const SizedBox(
                        height: 10,
                      ),
                      Text(
                        'Province :',
                        style: context.getTextTheme().titleSmall,
                      ),
                      const SizedBox(
                        height: 4,
                      ),
                      Consumer(
                        builder: (BuildContext context, WidgetRef ref,
                            Widget? child) {
                          final provincesState = ref.watch(provincesProvider);
                          return AsyncValueWidget(
                              value: provincesState,
                              child: (provinces) => AppDropdown<NameIdModel>(
                                  onText: (e) => e.name,
                                  onSelectValue: (value) {},
                                  errorText: 'Please select a province',
                                  onSaved: (value) {
                                    ref
                                        .read(
                                            addVisitorParkingProvider.notifier)
                                        .onSaveProvinceId(value!.id);
                                  },
                                  items: provinces));
                        },
                      ),
                      const SizedBox(
                        height: 10,
                      ),
                      Row(
                        children: [
                          Text(
                            'Make :',
                            style: context.getTextTheme().titleSmall,
                          ),
                          const Spacer(),
                          const AddMakeWidget()
                        ],
                      ),
                      const SizedBox(
                        height: 4,
                      ),
                      Consumer(
                        builder: (BuildContext context, WidgetRef ref,
                            Widget? child) {
                          final carMakesState = ref.watch(carMakesProvider);
                          return AsyncValueWidget(
                              value: carMakesState,
                              child: (carMakes) => AppDropdown<NameIdModel>(
                                  onText: (e) => e.name,
                                  onSelectValue: (value) {},
                                  errorText: 'Please select a car make',
                                  onSaved: (value) {
                                    ref
                                        .read(
                                            addVisitorParkingProvider.notifier)
                                        .onSaveCarMakeId(value!.id);
                                  },
                                  items: carMakes));
                        },
                      ),
                      const SizedBox(
                        height: 10,
                      ),
                      Text(
                        'Model :',
                        style: context.getTextTheme().titleSmall,
                      ),
                      const SizedBox(
                        height: 4,
                      ),
                      AppTextField(
                        onSaved: (text) {
                          ref
                              .read(addVisitorParkingProvider.notifier)
                              .onSaveModelName(text!);
                        },
                      ),
                      const SizedBox(
                        height: 15,
                      ),
                      Row(
                        children: [
                          Text(
                            'Parking For :',
                            style: context.getTextTheme().titleSmall,
                          ),
                          const SizedBox(
                            width: 4,
                          ),
                          Flexible(child: Consumer(
                            builder: (BuildContext context, WidgetRef ref,
                                Widget? child) {
                              final parkingForState =
                                  ref.watch(parkingForProvider);
                              return AsyncValueWidget(
                                  value: parkingForState,
                                  child: (list) => AppDropdown<ParkingFor>(
                                        onText: (model) {
                                          return model.name;
                                        },
                                        errorText: 'Please select parking for',
                                        onSelectValue: (model) {
                                          ref
                                              .read(addVisitorParkingProvider
                                                  .notifier)
                                              .onChangeParkingFor(model);
                                          final endDayLimit = ref
                                              .read(addVisitorParkingProvider
                                                  .notifier)
                                              .calculateEndDateLimit();
                                          if (endDayLimit == null) {
                                            ScaffoldMessenger.of(context)
                                                .showSnackBar(SnackBar(
                                                    content: Text(
                                                        'Sorry, no parking available for ${model.name}')));
                                          }
                                        },
                                        items: list,
                                      ));
                            },
                          )),
                          const SizedBox(
                            width: 10,
                          ),
                          Text(
                            'No QTY :',
                            style: context.getTextTheme().titleSmall,
                          ),
                          const SizedBox(
                            width: 4,
                          ),
                          Flexible(
                            child: LabelText(
                              text: state.visitorParking.noQty < 0
                                  ? ''
                                  : state.visitorParking.noQty.toString(),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(
                        height: 10,
                      ),
                      Flexible(
                        child: Row(
                          children: [
                            Expanded(
                                child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Parking Start Date* :',
                                  style: context.getTextTheme().titleSmall,
                                ),
                                const SizedBox(
                                  height: 4,
                                ),
                                GestureDetector(
                                    onTap: () async {
                                      final dateTime =
                                          await DateTimeUtil.openDatePicker(
                                              context: context,
                                              firstDate: DateTime.now(),
                                              selectedDate: state
                                                  .visitorParking.startDate);
                                      if (dateTime != null) {
                                        ref
                                            .read(addVisitorParkingProvider
                                                .notifier)
                                            .onChangeStartDate(dateTime);
                                      }
                                    },
                                    child: AbsorbPointer(
                                      child: AppTextField(
                                        value: state.visitorParking.startDate
                                                ?.toDisplayText() ??
                                            '',
                                        errorText: 'Please select start date',
                                        readOnly: true,
                                      ),
                                    )),
                              ],
                            )),
                            const SizedBox(
                              width: 30,
                            ),
                            Expanded(
                                child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Parking Start Time* :',
                                  style: context.getTextTheme().titleSmall,
                                ),
                                const SizedBox(
                                  height: 4,
                                ),
                                LabelText(text: state.visitorParking.startTime),
                              ],
                            )),
                          ],
                        ),
                      ),
                      const SizedBox(
                        height: 10,
                      ),
                      Flexible(
                        child: Row(
                          children: [
                            Expanded(
                                child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Parking End Date* :',
                                  style: context.getTextTheme().titleSmall,
                                ),
                                const SizedBox(
                                  height: 4,
                                ),
                                GestureDetector(
                                  onTap: state.visitorParking.parkingFor.isEmpty
                                      ? null
                                      : () async {
                                          bool isNight = state
                                                  .visitorParking.parkingFor
                                                  .toLowerCase() ==
                                              'night';
                                          final endDayLimit = ref
                                              .read(addVisitorParkingProvider
                                                  .notifier)
                                              .calculateEndDateLimit();
                                          if (endDayLimit == null) {
                                            ScaffoldMessenger.of(context)
                                                .showSnackBar(SnackBar(
                                                    content: Text(
                                                        'Sorry, no parking available for ${state.visitorParking.parkingFor}')));
                                          } else {
                                            final dateTime = await DateTimeUtil
                                                .openDatePicker(
                                                    context: context,
                                                    firstDate: state
                                                        .visitorParking
                                                        .startDate!
                                                        .add(Duration(
                                                            days: isNight
                                                                ? 1
                                                                : 0)),
                                                    selectedDate: state
                                                            .visitorParking
                                                            .endDate ??
                                                        state.visitorParking
                                                            .startDate!
                                                            .add(Duration(
                                                                days: isNight
                                                                    ? 1
                                                                    : 0)),
                                                    endDate: endDayLimit);
                                            if (dateTime != null) {
                                              ref
                                                  .read(
                                                      addVisitorParkingProvider
                                                          .notifier)
                                                  .onChangeEndDate(dateTime);
                                            }
                                          }
                                        },
                                  child: AbsorbPointer(
                                    child: AppTextField(
                                      value: state.visitorParking.endDate
                                              ?.toDisplayText() ??
                                          '',
                                      readOnly: true,
                                      errorText: 'Please select end date',
                                    ),
                                  ),
                                )
                              ],
                            )),
                            const SizedBox(
                              width: 30,
                            ),
                            Expanded(
                                child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Parking End Time* :',
                                  style: context.getTextTheme().titleSmall,
                                ),
                                const SizedBox(
                                  height: 4,
                                ),
                                LabelText(text: state.visitorParking.endTime),
                              ],
                            )),
                          ],
                        ),
                      ),
                      const SizedBox(
                        height: 10,
                      ),
                      Text(
                        'Email :',
                        style: context.getTextTheme().titleSmall,
                      ),
                      const SizedBox(
                        height: 4,
                      ),
                      LabelText(text: info.email),
                      const SizedBox(
                        height: 10,
                      ),
                      Text(
                        'Phone :',
                        style: context.getTextTheme().titleSmall,
                      ),
                      const SizedBox(
                        height: 4,
                      ),
                      LabelText(text: info.phone)
                    ],
                  ),
                ),
                Container(
                  color: kPageBackgroundColor,
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Column(
                    children: [
                      const SizedBox(
                        height: 16,
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          ElevatedButton(
                            onPressed: () {
                              showDialog(
                                  context: context,
                                  builder: (context) => AlertDialog(
                                        title: const Text('Rules & regulation'),
                                        content: const RulesContentWidget(),
                                        actions: [
                                          TextButton(
                                              onPressed: () {
                                                Navigator.of(context).pop();
                                              },
                                              child: const Text('ok'))
                                        ],
                                      ));
                            },
                            style: ElevatedButton.styleFrom(
                                backgroundColor:
                                    context.getColorScheme().error),
                            child: Text(
                              'Read Rules',
                              style: context.getTextTheme().bodySmall?.copyWith(
                                  color: context.getColorScheme().onError),
                            ),
                          ),
                          Flexible(
                              child: AppCheckboxFormField(
                            initialValue: state.visitorParking.isReadRules,
                            title: const Text('I read Rules and Regulation'),
                            validator: (value) {
                              if (!value!) {
                                return 'You must read rules and regulation';
                              }
                              return null;
                            },
                            onSaved: (value) {
                              ref
                                  .read(addVisitorParkingProvider.notifier)
                                  .onSaveReadRules(value!);
                            },
                          ))
                        ],
                      ),
                      const SizedBox(
                        height: 32,
                      ),
                      SizedBox(
                        width: double.infinity,
                        height: 50,
                        child: ElevatedButton(
                          onPressed: () async {
                            if (_formKey.currentState?.validate() ?? false) {
                              _formKey.currentState?.save();
                              final isAccepted = await _showConfirmationDialog(
                                  context,
                                  parkingStartTime:
                                      '${state.visitorParking.startDate!.toDisplayText()} ${state.visitorParking.startTime}',
                                  parkingEndTime:
                                      '${state.visitorParking.endDate!.toDisplayText()} ${state.visitorParking.endTime}');

                              if (isAccepted ?? false) {
                                LoadingDialog.show(context);
                                final result = await ref
                                    .read(addVisitorParkingProvider.notifier)
                                    .onSubmit();
                                result.when(
                                  data: (data) {
                                    context.pop();
                                    ScaffoldMessenger.of(context)
                                        .showSnackBar(SnackBar(
                                      content: Text(
                                        data,
                                      ),
                                    ));

                                    context.pushReplacementNamed(
                                        AppRoute.addParking.name);
                                    ref.invalidate(infoProvider);
                                    ref.invalidate(addVisitorParkingProvider);
                                  },
                                  error: (err, stack) {
                                    context.pop();
                                    ScaffoldMessenger.of(context)
                                        .showSnackBar(const SnackBar(
                                      content: Text(
                                        'something went wrong, please try again later ',
                                      ),
                                      backgroundColor: Colors.red,
                                    ));
                                  },
                                  loading: () => Container(),
                                );
                              }
                            } else {
                              ScaffoldMessenger.of(context)
                                  .showSnackBar(const SnackBar(
                                content: Text(
                                  'Required field missing',
                                ),
                                backgroundColor: Colors.red,
                              ));
                            }
                          },
                          child: const Text('Submit'),
                        ),
                      )
                    ],
                  ),
                ),
                const SizedBox(
                  height: 32,
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Future<bool?> _showConfirmationDialog(BuildContext context,
      {required String parkingStartTime,
      required String parkingEndTime}) async {
    return showDialog<bool>(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Confirmation'),
          content: Text(
              'Your parking start: $parkingStartTime \nYour parking end: $parkingEndTime \nAre you sure to apply?'),
          actions: <Widget>[
            TextButton(
              child: const Text('Cancel'),
              onPressed: () {
                context.pop(false); // Dismiss the dialog
              },
            ),
            TextButton(
              child: const Text('Yes'),
              onPressed: () {
                context.pop(true); // Dismiss the dialog
                // Perform the action here
              },
            ),
          ],
        );
      },
    ).then((value) => value ?? false);
  }
}

class AddMakeWidget extends ConsumerWidget {
  const AddMakeWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return SizedBox(
        height: 30,
        width: 80,
        child: ElevatedButton(
            onPressed: () {
              showDialog(
                  context: context,
                  builder: (context) {
                    final _formKey = GlobalKey<FormState>();
                    var _name = '';
                    return AlertDialog(
                      title: const Text('Create new make '),
                      content: Form(
                        key: _formKey,
                        child: AppTextField(
                          errorText: 'Please enter new vehicle name',
                          inputFormatters: [UpperCaseTextFormatter()],
                          onSaved: (value) {
                            _name = value ?? '';
                          },
                        ),
                      ),
                      actions: [
                        TextButton(
                            onPressed: () async {
                              if (_formKey.currentState?.validate() ?? false) {
                                _formKey.currentState?.save();

                                LoadingDialog.show(context);
                                final result = await ref
                                    .read(carMakesRepositoryProvider)
                                    .addCarMake(_name);
                                Navigator.of(context).pop();

                                if (result.hasError) {
                                  ScaffoldMessenger.of(context)
                                      .showSnackBar(SnackBar(
                                    content: Text(result.error!.toString()),
                                    backgroundColor:
                                        context.getColorScheme().error,
                                  ));
                                } else {
                                  ScaffoldMessenger.of(context)
                                      .showSnackBar(SnackBar(
                                    content: Text(result.value!),
                                  ));
                                  ref.invalidate(carMakesProvider);
                                  Navigator.of(context).pop();
                                }
                              }
                            },
                            child: const Text('Create')),
                        TextButton(
                            onPressed: () {
                              Navigator.of(context).pop();
                            },
                            child: const Text('Close')),
                      ],
                    );
                  });
            },
            child: Text(
              'Add',
              style: context
                  .getTextTheme()
                  .bodyMedium
                  ?.copyWith(color: context.getColorScheme().onPrimary),
            )));
  }
}

class LabelText extends StatelessWidget {
  final String text;

  const LabelText({super.key, required this.text});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: ShapeDecoration(
        color: Colors.white,
        shape: RoundedRectangleBorder(
          side: const BorderSide(width: 1, color: kBorderColor),
          borderRadius: BorderRadius.circular(10),
        ),
      ),
      padding: const EdgeInsets.all(8),
      child: Text(
        text,
        style: context.getTextTheme().labelMedium,
      ),
    );
  }
}

class AllocateItemParkingWidget extends StatelessWidget {
  const AllocateItemParkingWidget(
      {super.key, required this.label, required this.value});

  final String label, value;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(
          label,
          style: context.getTextTheme().labelSmall,
        ),
        const SizedBox(
          width: 4,
        ),
        Container(
          decoration: ShapeDecoration(
            color: Colors.white,
            shape: RoundedRectangleBorder(
              side: const BorderSide(width: 1, color: kBorderColor),
              borderRadius: BorderRadius.circular(5),
            ),
          ),
          padding: const EdgeInsets.all(2),
          child: Text(
            value,
            style: context.getTextTheme().bodySmall,
          ),
        )
      ],
    );
  }
}
