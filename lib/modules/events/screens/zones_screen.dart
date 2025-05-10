import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:newflutter/core/cubit/base_cubit_state.dart';
import 'package:newflutter/core/resources/colors.dart';
import 'package:newflutter/modules/events/cubit/event_zone_cubit.dart';
import 'package:newflutter/modules/events/screens/event_details_screen.dart';
import 'package:newflutter/services/navigation/navigation.dart';
import 'package:newflutter/shared/widgets/custom_loading_widget.dart';

import '../widgets/logout_button.dart';

class ZonesSreen extends StatefulWidget {
  const ZonesSreen({super.key, required this.id});
  final int id;

  @override
  ZonesSreenState createState() => ZonesSreenState();
}

class ZonesSreenState extends State<ZonesSreen> {
  late EventZoneCubit eventZoneCubit;

  @override
  void initState() {
    super.initState();
    eventZoneCubit = context.read<EventZoneCubit>();
    eventZoneCubit.getZones(widget.id);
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
              LogoutButton(),
            ],
          ),
        ),
        appBar: AppBar(
          centerTitle: true,
          title: const Text('الاحداث'),
        ),
        body: BlocBuilder<EventZoneCubit, BaseCubitState>(
            builder: (context, state) {
          if (state == BaseCubitState.done) {
            return ListView.builder(
                padding: const EdgeInsets.symmetric(horizontal: 10),
                itemBuilder: (context, index) {
                  final zone = eventZoneCubit.zones[index];

                  return GestureDetector(
                    onTap: () {
                      AppNavigation.navigate(EventDetailsScreen(
                          eventId: widget.id.toString(), zoneId: zone.id!));
                    },
                    child: Container(
                      margin: const EdgeInsets.only(bottom: 20),
                      width: 200,
                      height: 100,
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(color: AppColors.primaryColor),
                      ),
                      child: Center(
                        child: Text('${zone.name}'),
                      ),
                    ),
                  );
                },
                shrinkWrap: true,
                itemCount: eventZoneCubit.zones.length);
          } else if (state == BaseCubitState.loading) {
            return const CustomLoadingWidget();
          } else if (state == BaseCubitState.error)
            return Center(
                child: Padding(
              padding: const EdgeInsets.only(bottom: 100),
              child: Text(
                'لا يوجد احداث لهذه الفعالية',
                style: TextStyle(fontSize: 20),
              ),
            ));
          return const SizedBox.shrink();
        }),
      ),
    );
  }
}
