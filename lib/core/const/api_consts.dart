abstract class EndPoints {
  static const String baseUrl = 'https://api.mshware.com/api/';

  static const String login = 'User/login';
  static const String sendOTP = 'user';
  static const String getEventZone = 'Event/GetEventZone';
  static const String getEvents = 'Event/GetAllActiveEvents';
  static const String checkIn = 'CandidateAttendance/CheckIn';
  static const String checkOut = 'CandidateAttendance/CheckOut';
  static const String refreshToken = 'refreshToken';
  static const String eventStatistics = 'Event/GetEventStatistic';
}
