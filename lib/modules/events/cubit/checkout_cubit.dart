import 'package:newflutter/core/const/api_consts.dart';
import 'package:newflutter/shared/widgets/custom_snack_bar.dart';

import '../../../core/cubit/base_cubit_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../services/dio_helper/dio_helper.dart';

class CheckOutCubit extends Cubit<BaseCubitState> {
  CheckOutCubit() : super(BaseCubitState.initial);

  Future<void> checkOut(
      {required String id,
      required String eventId,
      required int zoneId}) async {
    emit(BaseCubitState.loading);
    final response = await DioHelper.postData(url: EndPoints.checkOut, data: {
      'eventId': int.parse(eventId),
      "id": id,
      'ZoneId': zoneId,
    });
    if (response?.statusCode == 200) {
      emit(BaseCubitState.done);
      CustomSnackBars.showSuccessToast(title: 'تم مغادرة إلي الفعالية بنجاح');
    } else {

      CustomSnackBars.showErrorToast(title: '${response?.data}');

      emit(BaseCubitState.error);
    }
  }
}
