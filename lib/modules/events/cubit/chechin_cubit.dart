import 'package:newflutter/core/const/api_consts.dart';
import 'package:newflutter/modules/events/model/event_details_model.dart';
import 'package:newflutter/shared/widgets/custom_snack_bar.dart';

import '../../../core/cubit/base_cubit_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../services/dio_helper/dio_helper.dart';
import '../../../services/shared_preferences/preferences_helper.dart';

class CheckinCubit extends Cubit<BaseCubitState> {
  CheckinCubit() : super(BaseCubitState.initial);

  EventDetailsModel? eventDetailsModel;

  Future<void> checkIn({required String id}) async {
    emit(BaseCubitState.loading);
    final response = await DioHelper.postData(
        url: "${CacheHelper.url}${EndPoints.checkIn}",
        data: {"visitorNationalId": id});
    if (response?.statusCode == 200) {
      eventDetailsModel = EventDetailsModel.fromJson(response?.data);
      emit(BaseCubitState.done);
      CustomSnackBars.showSuccessToast(title: 'تم تسجيل الدخول بنجاح');
    } else {
      eventDetailsModel = null;
      emit(BaseCubitState.error);
      if (response?.statusCode == 401 || response?.statusCode == 422) {
        CacheHelper.logOut();
      }
    }
  }

  void deleteEvent() {
    eventDetailsModel = null;
    emit(BaseCubitState.initial);
  }
}
