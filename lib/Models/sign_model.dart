class SignModel {
  final bool statusCode;
  final String message;

  SignModel({required this.statusCode, required this.message});

  factory SignModel.Fromjson(Map<String, dynamic> json) {
    return SignModel(statusCode: json["statusCode"], message: json["message"]);
  }
}
