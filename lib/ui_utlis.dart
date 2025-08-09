import 'package:event/app_theme.dart';
import 'package:fluttertoast/fluttertoast.dart';

class UiUtlis {
  static void showSuccessMessage(String message) => Fluttertoast.showToast(
    msg: message,
    toastLength: Toast.LENGTH_LONG,
    gravity: ToastGravity.BOTTOM,
    timeInSecForIosWeb: 4,
    backgroundColor: AppTheme.green,
    textColor: AppTheme.white,
  );
  static void showErrorMessage([String? message]) => Fluttertoast.showToast(
    msg: message ?? "Something went wrong",
    toastLength: Toast.LENGTH_LONG,
    gravity: ToastGravity.BOTTOM,
    timeInSecForIosWeb: 4,
    backgroundColor: AppTheme.green,
    textColor: AppTheme.white,
  );
}
