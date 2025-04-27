import 'package:newflutter/core/const/api_consts.dart';
import 'package:newflutter/modules/events/model/event_details_model.dart';
import 'package:newflutter/shared/widgets/custom_snack_bar.dart';

import '../../../core/cubit/base_cubit_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../services/dio_helper/dio_helper.dart';

class CheckinCubit extends Cubit<BaseCubitState> {
  CheckinCubit() : super(BaseCubitState.initial);

  EventDetailsModel ? eventDetailsModel;

  Future<void> checkIn({required String id,required String eventId,required int zoneId}) async {
    emit(BaseCubitState.loading);
    final response = await DioHelper.postData(url: EndPoints.checkIn,data: {
      'eventId':eventId,
      "id":id,
      'ZoneId':zoneId
    });
    if (response?.statusCode == 200) {
      eventDetailsModel=EventDetailsModel.fromJson(response?.data);
      emit(BaseCubitState.done);
      CustomSnackBars.showSuccessToast(title: 'تم الانضمام إلي الفعالية بنجاح');
    } else {

      eventDetailsModel=null;
      CustomSnackBars.showErrorToast(title: '${response?.data}');

      emit(BaseCubitState.error);
    }

  }
  void deleteEvent(){
    eventDetailsModel=null;
    emit(BaseCubitState.initial);
  }
}
