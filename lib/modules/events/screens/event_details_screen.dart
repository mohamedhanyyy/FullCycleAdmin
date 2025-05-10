import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:newflutter/core/cubit/base_cubit_state.dart';
import 'package:newflutter/core/resources/colors.dart';
import 'package:newflutter/modules/events/cubit/chechin_cubit.dart';
import 'package:newflutter/modules/events/cubit/event_stats_cubit.dart';
import 'package:newflutter/shared/widgets/custom_loading_widget.dart';
import 'package:newflutter/shared/widgets/custom_text_field.dart';

import '../widgets/check_out_widget.dart';
import '../widgets/logout_button.dart';

class EventDetailsScreen extends StatefulWidget {
  const EventDetailsScreen(
      {super.key, required this.eventId, required this.zoneId});
  final String eventId;
  final int zoneId;

  @override
  State<EventDetailsScreen> createState() => _EventDetailsScreenState();
}

class _EventDetailsScreenState extends State<EventDetailsScreen> {
  final idController =
      TextEditingController(text: kDebugMode ? "2275661482" : null);
  final zoneController = TextEditingController(text: kDebugMode ? "7" : null);

  final formKey = GlobalKey<FormState>();
  late CheckinCubit checkinCubit;
  late EventStatsCubit eventStatsCubit;
  @override
  void initState() {
    super.initState();
    checkinCubit = context.read<CheckinCubit>();
    eventStatsCubit = context.read<EventStatsCubit>();
    eventStatsCubit.getEventStats(widget.eventId);
    checkinCubit.deleteEvent();
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        endDrawer: Drawer(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              SizedBox(height: 130),
              CheckOutWidget(
                zoneId: widget.zoneId,
                eventId: widget.eventId,
                id: idController.text,
              ),
              SizedBox(height: 20),
              LogoutButton(),
            ],
          ),
        ),
        appBar: AppBar(
          title: const Text('تفاصيل الفاعلية'),
          actions: [],
        ),
        body: Form(
          key: formKey,
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 30),
                BlocBuilder<EventStatsCubit, BaseCubitState>(
                    builder: (context, state) {
                  if (state == BaseCubitState.loading) {
                    return CustomLoadingWidget();
                  }
                  return Card(
                    elevation: 6,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                        side: BorderSide(
                            color:
                                AppColors.primaryColor.withValues(alpha: .2))),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 30),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          Column(
                            children: [
                              Text('عدد المشتركين'),
                              Text(
                                  '${eventStatsCubit.eventStatsModel?.inNumber}'),
                            ],
                          ),
                          Column(
                            children: [
                              Text('عدد الخارجين'),
                              Text(
                                  '${eventStatsCubit.eventStatsModel?.outNumber}'),
                            ],
                          ),
                        ],
                      ),
                    ),
                  );
                }),
                const SizedBox(height: 20),
                const Text("برجاء ادخال الرقم التعريفي"),
                const SizedBox(height: 10),
                CustomTextField(
                  onSubmit: (val) {
                    if (formKey.currentState!.validate()) {
                      context.read<CheckinCubit>().checkIn(
                          zoneId: widget.zoneId,
                          id: idController.text,
                          eventId: widget.eventId);
                      idController.clear();
                    }
                  },
                  controller: idController,
                  keyboardType: TextInputType.number,
                  hintText: 'ادخل الرقم التعريفي',
                  validator: (val) {
                    if (val!.isEmpty) {
                      return 'برجاء ادخال الرقم التعريفي';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 20),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: BlocBuilder<CheckinCubit, BaseCubitState>(
                      builder: (context, state) {
                    if (state == BaseCubitState.loading) {
                      return const CustomLoadingWidget();
                    }
                    return SizedBox.shrink();
                  }),
                ),
                BlocBuilder<CheckinCubit, BaseCubitState>(
                    builder: (context, state) {
                  final event = context.read<CheckinCubit>().eventDetailsModel;
                  if (state == BaseCubitState.done) {
                    return Container(
                      margin: const EdgeInsets.only(top: 50),
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        border: Border.all(color: AppColors.primaryColor),
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              const Text('الاسم:'),
                              Text('${event?.name}')
                            ],
                          ),
                          Padding(
                            padding: const EdgeInsets.symmetric(vertical: 30),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                const Text('المنطقة:'),
                                Text('${event?.zone}')
                              ],
                            ),
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              const Text('الموقع:'),
                              Text('${event?.postion}')
                            ],
                          ),
                        ],
                      ),
                    );
                  }
                  return const SizedBox.shrink();
                }),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
