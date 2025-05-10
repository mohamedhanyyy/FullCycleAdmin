import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:newflutter/core/cubit/base_cubit_state.dart';
import 'package:newflutter/core/resources/colors.dart';
import 'package:newflutter/modules/events/cubit/events_cubit.dart';
import 'package:newflutter/modules/events/screens/zones_screen.dart';
import 'package:newflutter/services/navigation/navigation.dart';
import 'package:newflutter/shared/widgets/custom_loading_widget.dart';

import '../widgets/logout_button.dart';

class EventsScreen extends StatefulWidget {
  const EventsScreen({super.key});

  @override
  EventsScreenState createState() => EventsScreenState();
}

class EventsScreenState extends State<EventsScreen> {
  late EventsCubit eventsCubit;

  @override
  void initState() {
    super.initState();
    eventsCubit = context.read<EventsCubit>();
    eventsCubit.getEvents();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: Drawer(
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
        title: const Text('الفعاليات'),

      ),
      body: BlocBuilder<EventsCubit, BaseCubitState>(builder: (context, state) {
        if (state == BaseCubitState.done) {
          return ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              itemBuilder: (context, index) {
                final event = eventsCubit.events[index];
                return GestureDetector(
                  onTap: () {
                    AppNavigation.navigate(ZonesSreen(id: int.parse(event.id!)));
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
                      child: Text('${event.name}'),
                    ),
                  ),
                );
              },
              shrinkWrap: true,
              itemCount: eventsCubit.events.length);
        } else if (state == BaseCubitState.loading) {
          return const CustomLoadingWidget();
        }
        return const SizedBox.shrink();
      }),
    );
  }
}
