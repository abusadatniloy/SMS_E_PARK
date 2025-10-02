import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sms_e_park/app_theme.dart';
import 'package:sms_e_park/core/widgets/async_value_widget.dart';
import 'package:sms_e_park/parking/domain/visitor_parking_report_model.dart';

import '../../../core/utils/date_time_util.dart';
import '../../../core/widgets/app_text_field.dart';
import '../controller/visitor_parking_report_controller.dart';

class VisitorParkingReportPage extends ConsumerWidget {
  const VisitorParkingReportPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(visitorParkingReportProvider);
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 10),
        child: Column(
          children: [
            AppDateRangeWidget(onDateRangeSubmit: (startDate, endDate) {
              ref
                  .read(visitorParkingReportProvider.notifier)
                  .getReport(startDate, endDate);
            }),
            const SizedBox(
              height: 30,
            ),
            Expanded(
              child: AsyncValueWidget(
                  value: state,
                  child: (list) {
                    return ListView.builder(
                        itemCount: list.length,
                        itemBuilder: (context, index) {
                          final item = list[index];
                          return Card(
                            child: ListTile(
                              title: Text(
                                '${item.startDate} - ${item.endDate}',
                                style: context.getTextTheme().titleMedium,
                              ),
                              subtitle: Text(
                                  'Parking for: ${_getParkingForText(item)}\nmake: ${item.make}\nmodel: ${item.model}\nplate no: ${item.plateNo}'),
                            ),
                          );
                        });
                  }),
            ),
          ],
        ),
      ),
    );
  }

  String _getParkingForText(VisitorParkingReportModel model) {
    if (model.tDay == 1) {
      return 'Day';
    } else if (model.tNight == 1) {
      return 'Night';
    } else {
      return '24 hours';
    }
  }
}

class AppDateRangeWidget extends StatefulWidget {
  final void Function(DateTime, DateTime) onDateRangeSubmit;

  const AppDateRangeWidget({super.key, required this.onDateRangeSubmit});

  @override
  State<AppDateRangeWidget> createState() => _AppDateRangeWidgetState();
}

class _AppDateRangeWidgetState extends State<AppDateRangeWidget> {
  DateTime? _startDate, _endDate;
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                  child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Start Date:',
                    style: context.getTextTheme().titleSmall,
                  ),
                  const SizedBox(
                    height: 4,
                  ),
                  GestureDetector(
                      onTap: () async {
                        final dateTime = await DateTimeUtil.openDatePicker(
                            context: context,
                            firstDate: DateTime(2000),
                            selectedDate: _startDate,
                            endDate: _endDate);
                        if (dateTime != null) {
                          setState(() {
                            _startDate = dateTime;
                          });
                        }
                      },
                      child: AbsorbPointer(
                        child: AppTextField(
                          value: _startDate?.toDisplayText() ?? '',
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
                    'End Date:',
                    style: context.getTextTheme().titleSmall,
                  ),
                  const SizedBox(
                    height: 4,
                  ),
                  GestureDetector(
                      onTap: () async {
                        final dateTime = await DateTimeUtil.openDatePicker(
                            context: context,
                            firstDate: _startDate,
                            selectedDate: _endDate,
                            endDate: DateTime(2050));
                        if (dateTime != null) {
                          setState(() {
                            _endDate = dateTime;
                          });
                        }
                      },
                      child: AbsorbPointer(
                        child: AppTextField(
                          value: _endDate?.toDisplayText() ?? '',
                          errorText: 'Please select end date',
                          readOnly: true,
                        ),
                      )),
                ],
              )),
            ],
          ),
          const SizedBox(
            height: 20,
          ),
          SizedBox(
            width: double.infinity,
            height: 50,
            child: ElevatedButton(
              onPressed: () {
                if (_formKey.currentState?.validate() ?? false) {
                  widget.onDateRangeSubmit(_startDate!, _endDate!);
                }
              },
              child: const Text('Show Report'),
            ),
          )
        ],
      ),
    );
  }
}
