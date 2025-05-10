import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:newflutter/core/cubit/base_cubit_state.dart';
import 'package:newflutter/core/resources/colors.dart';
import 'package:newflutter/modules/events/cubit/chechin_cubit.dart';
import 'package:newflutter/modules/events/cubit/checkout_cubit.dart';
import 'package:newflutter/modules/events/cubit/event_stats_cubit.dart';
import 'package:newflutter/shared/widgets/custom_loading_widget.dart';
import 'package:newflutter/shared/widgets/custom_text_field.dart';

class CheckoutEventDetailsScreen extends StatefulWidget {
  const CheckoutEventDetailsScreen(
      {super.key, required this.eventId, required this.zoneId});
  final String eventId;
  final int zoneId;

  @override
  State<CheckoutEventDetailsScreen> createState() =>
      _CheckoutEventDetailsScreenState();
}

class _CheckoutEventDetailsScreenState
    extends State<CheckoutEventDetailsScreen> {
  final idController =
      TextEditingController(text: kDebugMode ? "2275661482" : null);
  final zoneController = TextEditingController(text: kDebugMode ? "7" : null);

  final formKey = GlobalKey<FormState>();
  late EventStatsCubit eventStatsCubit;
  @override
  void initState() {
    super.initState();
    eventStatsCubit = context.read<EventStatsCubit>();
    eventStatsCubit.getEventStats(widget.eventId);
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('تفاصيل مغادرة الفاعلية'),
          centerTitle: true,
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
                      context.read<CheckOutCubit>().checkOut(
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
              ],
            ),
          ),
        ),
      ),
    );
  }
}
