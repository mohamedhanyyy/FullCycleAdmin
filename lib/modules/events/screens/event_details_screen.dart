import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:newflutter/core/cubit/base_cubit_state.dart';
import 'package:newflutter/core/resources/colors.dart';
import 'package:newflutter/modules/events/cubit/chechin_cubit.dart';
import 'package:newflutter/modules/events/screens/qr_code.dart';
import 'package:newflutter/services/navigation/navigation.dart';
import 'package:newflutter/services/shared_preferences/preferences_helper.dart';
import 'package:newflutter/shared/widgets/custom_button.dart';
import 'package:newflutter/shared/widgets/custom_loading_widget.dart';
import 'package:newflutter/shared/widgets/custom_text_field.dart';

import '../widgets/logout_button.dart';

class EventDetailsScreen extends StatefulWidget {
  const EventDetailsScreen({super.key});

  @override
  State<EventDetailsScreen> createState() => _EventDetailsScreenState();
}

class _EventDetailsScreenState extends State<EventDetailsScreen> {
  final idController =
      TextEditingController(text: kDebugMode ? "1017206242" : null);

  final formKey = GlobalKey<FormState>();
  late CheckinCubit checkinCubit;
  final focusNode = FocusNode();
  late ValueNotifier<bool> switchNotifier;

  @override
  void initState() {
    super.initState();
    checkinCubit = context.read<CheckinCubit>();
    checkinCubit.deleteEvent();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    switchNotifier = ValueNotifier<bool>(
        CacheHelper.getSwitch); // assuming getSwitch returns a bool
  }

  bool val = CacheHelper.getSwitch;

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        endDrawer: Drawer(
            child: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            SizedBox(height: 100),
            SwitchListTile.adaptive(
                activeColor: AppColors.primaryColor,
                title: Text('URL'),
                subtitle: Text("قم بتغيير العنوان"),
                value: val,
                onChanged: (val) async {
                  setState(() {
                    this.val = val;
                  });
                  await CacheHelper.saveSwitch(val: val);
                  switchNotifier.value = val; // Notify the listener
                }),
            SizedBox(height: 10),
            LogoutButton(),
          ],
        )),
        appBar: AppBar(
          title: const Text('حفل التخرج'),
          centerTitle: true,
        ),
        body: Form(
          key: formKey,
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 20),
                const Text("برجاء ادخال الرقم التعريفي"),
                const SizedBox(height: 10),
                Row(
                  children: [
                    Flexible(
                      child: CustomTextField(
                        focusNode: focusNode,
                        onSubmit: (val) {
                          if (formKey.currentState!.validate()) {
                            context
                                .read<CheckinCubit>()
                                .checkIn(id: idController.text);
                            idController.clear();
                            focusNode.requestFocus();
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
                    ),
                    SizedBox(width: 10),
                    CustomElevatedButton(
                      width: 100,
                      onTap: () {
                        AppNavigation.navigate(QRScreen());
                      },
                      buttonText: 'QR',
                    ),
                  ],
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
                    final color = event?.data?.batchColor;
                    return Column(
                      children: [
                        Icon(
                          Icons.check,
                          color: color == 'Y'
                              ? Colors.yellow
                              : color == 'R'
                                  ? Colors.red
                                  : Colors.blue,
                          size: 200,
                        ),
                        Container(
                          margin: const EdgeInsets.only(top: 20),
                          padding: const EdgeInsets.all(20),
                          decoration: BoxDecoration(
                            border: Border.all(color: AppColors.primaryColor),
                            borderRadius: BorderRadius.circular(15),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  const Text(
                                    'الاسم:',
                                    style: TextStyle(
                                        fontSize: 20,
                                        fontWeight: FontWeight.bold),
                                  ),
                                  Text(
                                    '${event?.data?.name}',
                                    style: TextStyle(
                                        fontSize: 20,
                                        fontWeight: FontWeight.bold),
                                  )
                                ],
                              ),
                              Padding(
                                padding: const EdgeInsets.only(top: 30),
                                child: Center(
                                  child: Text(
                                    '${event?.data?.checkInCount}',
                                    style: TextStyle(
                                        fontSize: 150,
                                        fontWeight: FontWeight.bold),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    );
                  } else if (state == BaseCubitState.error) {
                    return Padding(
                      padding: const EdgeInsets.only(top: 100),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.error, color: Colors.red, size: 100),
                          SizedBox(width: 10),
                          Text(
                            'لا يوجد تفاصيل',
                            style: TextStyle(
                                color: Colors.red,
                                fontWeight: FontWeight.w500,
                                fontSize: 40),
                          )
                        ],
                      ),
                    );
                  }
                  return const SizedBox.shrink();
                }),
                const SizedBox(height: 10),
                ValueListenableBuilder<bool>(
                  valueListenable: switchNotifier,
                  builder: (context, value, _) {
                    return Center(child: Text('${CacheHelper.url}'));
                  },
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
