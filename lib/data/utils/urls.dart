class Urls {
  static const String _baseURL = "https://task.teamrabbil.com/api/v1";

  static const String registrationUrl = "$_baseURL/registration";
  static const String loginUrl = "$_baseURL/login";
  static const String createTaskUrl = "$_baseURL/createTask";
  static const String taskStatusCountUrl = "$_baseURL/taskStatusCount";
  static const String profileUpdateUrl = "$_baseURL/ProfileUpdate";
//
  static String taskStatusUrl(String status) => "$_baseURL/listTaskByStatus/$status";

  static String statusUpdateUrl(String id, String status) => "$_baseURL/updateTaskStatus/$id/$status";
  static String deleteTaskUrl(String id) => "$_baseURL/deleteTask/$id";

  static String recoveryEmailUrl(String email) => "$_baseURL/RecoverVerifyEmail/${email.trim()}";
  static String recoveryOTPUrl(String email, String otp) => "$_baseURL/RecoverVerifyOTP/${email.trim()}/$otp";

  static const String recoveryResetPasswordUrl = "$_baseURL/RecoverResetPass"; // Note: ResetPass (Password নয়)
}
