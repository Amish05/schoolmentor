class ServerUser {
  final String baseUrl;
  String userToken;
  String userId;
  String phoneNo;
  String school_id;

  static final ServerUser _instance = ServerUser._internal(
    baseUrl: 'http://142.93.216.46',
    userToken:
        'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ0b2tlbl90eXBlIjoiYWNjZXNzIiwiZXhwIjoxNzQwOTE0MTEzLCJpYXQiOjE3NDAzMDkzMTMsImp0aSI6ImY1YWY3MGU3OWE0MTQ4YjI4MmFlZjkwYTg2NTc1Y2EwIiwidXNlcl9pZCI6NX0.BuAWo0riPpENI6t4WLbpysUxLpZSjRn_noaeEwNNuZ8',
    userId: '7',
    phoneNo: '',
    school_id: '3',
  );

  factory ServerUser() => _instance; 

  ServerUser._internal({
    required this.baseUrl,
    required this.userToken,
    required this.userId,
    required this.phoneNo,
    required this.school_id,
  });

  void updateUsertoken({required String token}) {
    userToken = token;
  }

  void updateUserId({required String id}) {
    userId = id;
  }

  void updateUserPhone({required String phoneno}) {
    phoneNo = phoneno;
  }

  void updateUserSchoolId({required String Schoolid}) {
    school_id = Schoolid;
  }
}
