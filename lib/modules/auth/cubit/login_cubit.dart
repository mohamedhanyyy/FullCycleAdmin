import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:newflutter/modules/events/screens/events_screen.dart';
import '../../../core/cubit/base_cubit_state.dart';
import '../../../services/navigation/navigation.dart';
import '../../../services/shared_preferences/preferences_helper.dart';
import '../../../shared/model/user_model.dart';
import '../../../shared/widgets/custom_snack_bar.dart';
import '../repo/auth_repo.dart';

class LoginCubit extends Cubit<BaseCubitState> {
  LoginCubit() : super(BaseCubitState.initial);

  Future<void> login(String number, String otp) async {
    emit(BaseCubitState.loading);
    final response = await AuthRepo.login(number, otp);
    if (response.runtimeType == UserModel) {
       CacheHelper.saveToken(token: '${response?.user?.apiToken}');
      CacheHelper.saveRefreshToken(refreshToken: '${response?.user?.apiToken}');
      emit(BaseCubitState.done);

      AppNavigation.navigateOffAll(const EventsScreen());

    } else {
      emit(BaseCubitState.error);
      CustomSnackBars.showErrorToast(title: "رمز خاطئ");
    }
  }
}
