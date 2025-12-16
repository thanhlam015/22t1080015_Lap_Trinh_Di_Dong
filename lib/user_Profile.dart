class Token {
  String accessToken;
  String refreshToken;
  Token({required this.accessToken, required this.refreshToken});
  factory Token.fromJson(Map<String, dynamic> json) {
    return Token(
      accessToken: json['accessToken'] ?? '',
      refreshToken: json['refreshToken'] ?? '',
    );
  }
}

class Profile {
  int id;
  String firstName;
  String lastName;
  String maidenName;
  int age;
  String gender;
  String username;
  String password;
  String image;
  Profile({
    required this.id,
    required this.firstName,
    required this.lastName,
    required this.maidenName,
    required this.age,
    required this.gender,
    required this.username,
    required this.password,
    required this.image,
  });
  factory Profile.fromJson(Map<String, dynamic> json) {
    return Profile(
      id: json['id'] ?? 0,
      firstName: json['firstName'] ?? '',
      lastName: json['lastName'] ?? '',
      maidenName: json['maidenName'] ?? '',
      age: json['age'] ?? 0,
      gender: json['gender'] ?? '',
      username: json['username'] ?? '',
      password: json['password'] ?? '',
      image: json['image'] ?? '',
    );
  }
}

class LoginResponse {
  Token token;
  Profile profile;

  LoginResponse({required this.token, required this.profile});

  factory LoginResponse.fromJson(Map<String, dynamic> json) {
    return LoginResponse(
      token: Token.fromJson(json),
      profile: Profile.fromJson(json),
    );
  }
}
