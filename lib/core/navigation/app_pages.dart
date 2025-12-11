import '../../modules/auth/presentation/screens/login_screen.dart';
import '../../modules/auth/presentation/screens/profile_screen.dart';
import '../../modules/auth/presentation/screens/register_screen.dart';
import '../../modules/auth/presentation/screens/splash_screen.dart';
import '../../modules/doctors/presentation/screens/appointment_screen.dart';
import '../../modules/doctors/presentation/screens/appointments_screen.dart';
import '../../modules/doctors/presentation/screens/doctor_info_screen.dart';
import '../../modules/doctors/presentation/screens/doctors_screen.dart';
import '../../modules/doctors/presentation/screens/reports_screen.dart';
import 'middlewares.dart';
import 'package:get/get.dart';
import 'auth_middleware.dart';

class AppPages {
  static List<GetPage> get pages => [
    SplashScreen.page,
    LoginScreen.page,
    RegisterScreen.page,
    ...AuthMiddleware().apply([
      DoctorsScreen.page,
      DoctorInfoScreen.page,
      AppointmentScreen.page,
      ProfileScreen.page,
      AppointmentsScreen.page,
      ReportsScreen.page
    ]),
  ]
          .map((e) => e.copy(
              transitionDuration: const Duration(milliseconds: 600),
              transition: Transition.native))
          .toList();
}
