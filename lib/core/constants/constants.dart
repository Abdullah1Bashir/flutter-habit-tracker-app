import 'dart:io';
import 'package:flutter/cupertino.dart';
import 'package:ftoast/ftoast.dart';
import 'package:panara_dialogs/panara_dialogs.dart';

void _showAdaptiveConfirm({
  required BuildContext context,
  required String title,
  required String message,
  required String confirmText,
  required VoidCallback onConfirm,
  bool isDestructive = false,
}) {
  PanaraConfirmDialog.show(
    context,
    title: title,
    message: message,
    confirmButtonText: confirmText,
    cancelButtonText: "Cancel",
    onTapConfirm: () {
      onConfirm();
      Navigator.pop(context);
    },
    onTapCancel: () => Navigator.pop(context),
    panaraDialogType: isDestructive
        ? PanaraDialogType.error
        : PanaraDialogType.success,
  );
}

dynamic deleteSingleTask(
  BuildContext context, {
  required VoidCallback onConfirm,
}) {
  _showAdaptiveConfirm(
    context: context,
    title: "Permanently Delete?",
    message: "This habit will be gone forever. This action cannot be undone.",
    confirmText: "Delete",
    isDestructive: true,
    onConfirm: onConfirm,
  );
}

dynamic restoreSingleTask(
  BuildContext context, {
  required VoidCallback onConfirm,
}) {
  _showAdaptiveConfirm(
    context: context,
    title: "Restore Habit?",
    message: "Do you want to move this habit back to your active list?",
    confirmText: "Restore",
    isDestructive: false,
    onConfirm: onConfirm,
  );
}

dynamic emptyWarning(BuildContext context) {
  FToast.toast(
    context,
    msg: "Wait!",
    subMsg: "You must fill all the fields",
    corner: 10.0,
    duration: 1000,
    padding: EdgeInsets.symmetric(horizontal: 24, vertical: 12),
  );
}
