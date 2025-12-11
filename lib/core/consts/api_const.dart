
class ApiConst {

  // static const String _baseUrl = 'http://10.0.2.2:8000';
  static const String _baseUrl = 'http://192.168.137.1:8001';
  static const String _baseApiUrl = '$_baseUrl/api';

  static const register = '$_baseApiUrl/create';
  static const login = '$_baseApiUrl/login';

  static const doctors = '$_baseApiUrl/doctors';

  static const profile = '$_baseApiUrl/profile';

  static const addAppointment = '$_baseApiUrl/addapoiment';

  static String searchName(String v) => '$_baseApiUrl/dsearch/name/$v';
  static String searchLocation(String v) => '$_baseApiUrl/search/location/$v';
  static String searchSpecialization(String v) => '$_baseApiUrl/search/specialty/$v';

  static String rate(int docId,num rate) => '$_baseApiUrl/rate/$docId/$rate';

  static String deleteAppointment(int id) => '$_baseApiUrl/delete/apoiment/$id';

  static String availableTimes({
    required int id,
    required String day,
    required String date
}) => '$_baseApiUrl/get/avaliable/$id/$day/$date';



  // static String image(String url) => url.contains('://') ? url : '$_baseUrl/$url';
  static String image(String url) =>
      "assets/pictuer.jpg";}
