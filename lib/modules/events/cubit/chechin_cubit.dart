import 'package:newflutter/core/const/api_consts.dart';
import 'package:newflutter/shared/widgets/custom_snack_bar.dart';

import '../../../core/cubit/base_cubit_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../services/dio_helper/dio_helper.dart';

class CheckinCubit extends Cubit<BaseCubitState> {
  CheckinCubit() : super(BaseCubitState.initial);


  Future<void> checkIn({required String id,required String eventId}) async {
    emit(BaseCubitState.loading);
    final response = await DioHelper.postData(url: EndPoints.checkIn,data: {
      'eventId':eventId,
      "id":id,
    });
    if (response?.statusCode == 200) {
      emit(BaseCubitState.done);
      CustomSnackBars.showSuccessToast(title: 'تم الانضمام إلي الفعالية بنجاح');
    } else {
      CustomSnackBars.showErrorToast(title: '${response?.data}');

      emit(BaseCubitState.error);
    }
  }
}
