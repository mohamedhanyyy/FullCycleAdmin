import 'package:newflutter/core/const/api_consts.dart';
import 'package:newflutter/modules/events/model/zone_model.dart';

import '../../../core/cubit/base_cubit_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../services/dio_helper/dio_helper.dart';

class EventZoneCubit extends Cubit<BaseCubitState> {
  EventZoneCubit() : super(BaseCubitState.initial);

  List<ZoneModel> zones = [];

  Future<void> getEvents(String eventId) async {
    emit(BaseCubitState.loading);
    final response =
        await DioHelper.getData(url: EndPoints.getEventZone, data: {
      'eventId': eventId,
    });
    if (response?.statusCode == 200) {
      zones =
          (response!.data as List).map((e) => ZoneModel.fromJson(e)).toList();
      emit(BaseCubitState.done);
    } else {
      emit(BaseCubitState.error);
    }
  }
}
