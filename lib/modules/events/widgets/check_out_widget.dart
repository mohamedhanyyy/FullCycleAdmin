import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:newflutter/core/cubit/base_cubit_state.dart';
import 'package:newflutter/modules/events/cubit/checkout_cubit.dart';
import 'package:newflutter/services/navigation/navigation.dart';
import 'package:newflutter/shared/widgets/custom_button.dart';
import 'package:newflutter/shared/widgets/custom_loading_widget.dart';

import '../../checkout/screens/events_screen.dart';

class CheckOutWidget extends StatelessWidget {
  const CheckOutWidget(
      {super.key,
      required this.id,
      required this.zoneId,
      required this.eventId});
  final String id;
  final int zoneId;
  final String eventId;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CheckOutCubit, BaseCubitState>(
        builder: (context, state) {
      if (state == BaseCubitState.loading) {
        return CustomLoadingWidget();
      }
      return CustomElevatedButton(
        padding: 20,
        buttonText: 'مغادرة',
        onTap: () {
          AppNavigation.navigateReplacement(CheckoutEventsScreen());
        },
      );
    });
  }
}
