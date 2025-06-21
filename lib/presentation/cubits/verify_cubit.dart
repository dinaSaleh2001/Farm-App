import 'package:bloc/bloc.dart';
import 'package:http/http.dart' as http;
import 'package:meta/meta.dart';

part 'verify_state.dart';

class VerifyCubit extends Cubit<VerifyState> {
  VerifyCubit() : super(VerifyInitial());

  Future<void> sendVerificationCode({
    required String email,
    required bool isNewUser,
  }) async {
    emit(VerifyLoading());
    try {
      final uri = Uri.parse(
        'http://farmsmanagement.runasp.net/api/Users/SendAverificationCode',
      ).replace(queryParameters: {
        'email': email,
        'IsNewUser': isNewUser.toString(),
      });

      final response = await http.get(uri);

      if (response.statusCode == 200) {
        emit(VerifySuccess("تم إرسال كود التحقق بنجاح"));
      } else {
        emit(VerifyError("فشل في الإرسال. كود الحالة: \${response.statusCode}"));
      }
    } catch (e) {
emit(VerifyError("حدث خطأ: $e"));    }
  }
}
