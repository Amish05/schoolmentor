class ServerUser {
  final String baseUrl;
  String userToken;
  String userId;
  String idfrom_Member;
  String phoneNo;
  String school_id;

  static final ServerUser _instance = ServerUser._internal(
    baseUrl: const String.fromEnvironment(
      'API_BASE_URL',
      defaultValue: '',
    ),
    userToken: '',
    userId: '',
    phoneNo: '',
    school_id: '',
    idfrom_Member: '',
  );

  factory ServerUser() => _instance;

  ServerUser._internal({
    required this.idfrom_Member,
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

  void updateUseridfromMember({required String idfromMember}) {
    idfrom_Member = idfromMember;
  }
}
