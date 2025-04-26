import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:newflutter/core/cubit/base_cubit_state.dart';
import 'package:newflutter/modules/events/cubit/chechin_cubit.dart';
import 'package:newflutter/shared/widgets/custom_button.dart';
import 'package:newflutter/shared/widgets/custom_loading_widget.dart';
import 'package:newflutter/shared/widgets/custom_text_field.dart';

class EventDetailsScreen extends StatelessWidget {
  EventDetailsScreen({super.key, required this.eventId});
  final String eventId;

  final idController = TextEditingController(text: kDebugMode?"2275661482":null);

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,

      child: Scaffold(
        appBar: AppBar(
          title: const Text('تفاصيل الفاعلية'),
        ),
        body: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 30),
              const Text("برجاء ادخال الرقم التعريفي"),
              const SizedBox(height: 10),
              CustomTextField(
                controller: idController,
                keyboardType: TextInputType.number,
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
                    return const CustomLoadingButtonWidget();
                  }
                  return CustomElevatedButton(
                    onTap: () {
                      context
                          .read<CheckinCubit>()
                          .checkIn(id: idController.text, eventId: eventId);
                    },
                    buttonText: 'انضمام',
                  );
                }),
              )
            ],
          ),
        ),
      ),
    );
  }
}
