import 'package:newflutter/core/const/api_consts.dart';

import '../../../core/cubit/base_cubit_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../services/dio_helper/dio_helper.dart';
import '../model/event_model.dart';

class EventsCubit extends Cubit<BaseCubitState> {
  EventsCubit() : super(BaseCubitState.initial);

  List<EventModel> events = [];

  Future<void> getEvents() async {
    emit(BaseCubitState.loading);
    final response = await DioHelper.getData(url: EndPoints.getEvents);
    if (response?.statusCode == 200) {
      events =
          (response!.data as List).map((e) => EventModel.fromJson(e)).toList();
      emit(BaseCubitState.done);
    } else {
      emit(BaseCubitState.error);
    }
  }
}
