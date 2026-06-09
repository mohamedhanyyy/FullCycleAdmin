
extension StringExtenstions on String {

  idValidator(String? value) {
    if (value == null || value.isEmpty) {
      return 'رقم الهوية مطلوب' ;
    }
    if (value.length < 10) {
      return 'رقم الهوية غير صحيح' ;
    } else {
      return null;
    }
  }
}
