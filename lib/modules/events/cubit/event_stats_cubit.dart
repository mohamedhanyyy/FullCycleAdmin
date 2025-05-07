import 'package:newflutter/core/const/api_consts.dart';
import 'package:newflutter/modules/events/model/event_stats_model.dart';

import '../../../core/cubit/base_cubit_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../services/dio_helper/dio_helper.dart';

class EventStatsCubit extends Cubit<BaseCubitState> {
  EventStatsCubit() : super(BaseCubitState.initial);

  EventStatsModel? eventStatsModel;
  Future<void> getEventStats(String eventId) async {
    eventStatsModel=null;
    emit(BaseCubitState.loading);
    final response = await DioHelper.getData(
      url: EndPoints.eventStatistics,
      query: {'eventId': eventId},
    );
    if (response?.statusCode == 200) {
      eventStatsModel = EventStatsModel.fromJson(response?.data);
      emit(BaseCubitState.done);
    } else {
      emit(BaseCubitState.error);
    }
  }
}
