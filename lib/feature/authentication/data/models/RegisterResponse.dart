class RegisterResponse {
  final String message;
  final Data data;

  const RegisterResponse({
    required this.message,
    required this.data,
  });

  factory RegisterResponse.fromJson(Map<String, dynamic> json) {
    return RegisterResponse(
      message: json['message'] as String,
      data: Data.fromJson(json['data'] as Map<String, dynamic>),
    );
  }

  Map<String, dynamic> toJson() {
    return data.toJson();
  }

  RegisterResponse copyWith({
    String? message,
    Data? data,
  }) {
    return RegisterResponse(
      message: message ?? this.message,
      data: data ?? this.data,
    );
  }
}
class Data {
  final String email;
  final String? token;
  final String password;
  final String name;
  final String phone;
  final num avaterId;
  final String id;
  final String createdAt;
  final String updatedAt;
  final num v;


  const Data({
    required this.email,
    this.token,
    required this.password,
    required this.name,
    required this.phone,
    required this.avaterId,
    required this.id,
    required this.createdAt,
    required this.updatedAt,
    required this.v,

  });

  factory Data.fromJson(Map<String, dynamic> json) {
    return Data(
      email: json['email'] as String,
      token: json['token'] as String?,
      password: json['password'] as String,
      name: json['name'] as String,
      phone: json['phone'] as String,
      avaterId: json['avaterId'] as num,
      id: json['_id'] as String,
      createdAt: json['createdAt'] as String,
      updatedAt: json['updatedAt'] as String,
      v: json['__v'] as num,

    );
  }

  Map<String, dynamic> toJson() {
    return {
      'email': email,
      'token': token,
      'password': password,
      'name': name,
      'phone': phone,
      'avaterId': avaterId,
      'id': id,
      'createdAt': createdAt,
      'updatedAt': updatedAt,
      '__v': v,
    };
  }

  Data copyWith({
    String? email,
    String? token,
    String? password,
    String? name,
    String? phone,
    num? avaterId,
    String? id,
    String? createdAt,
    String? updatedAt,
    num? v,

  }) {
    return Data(
      email: email ?? this.email,
      token: token ?? this.token,
      password: password ?? this.password,
      name: name ?? this.name,
      phone: phone ?? this.phone,
      avaterId: avaterId ?? this.avaterId,
      id: id ?? this.id,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      v: v ?? this.v,
    );
  }
}






/*
class RegisterResponse {
  final String message;
  final Data data;

  const RegisterResponse({
    required this.message,
    required this.data,
  });

  factory RegisterResponse.fromJson(Map<String, dynamic> json) {
    return RegisterResponse(
      message: json['message'] as String,
      data: Data.fromJson(json['data'] as Map<String, dynamic>),
    );
  }

  RegisterResponse copyWith({
    String? message,
    Data? data,
  }) {
    return RegisterResponse(
      message: message ?? this.message,
      data: data ?? this.data,
    );
  }
}

class Data {
  final String email;
  final String password;
  final String name;
  final String phone;
  final num avaterId;
  final String id;
  final String createdAt;
  final String updatedAt;
  final num v;


  const Data({
    required this.email,
    required this.password,
    required this.name,
    required this.phone,
    required this.avaterId,
    required this.id,
    required this.createdAt,
    required this.updatedAt,
    required this.v,

  });

  factory Data.fromJson(Map<String, dynamic> json) {
    return Data(
      email: json['email'] as String,
      password: json['password'] as String,
      name: json['name'] as String,
      phone: json['phone'] as String,
      avaterId: json['avaterId'] as num,
      id: json['_id'] as String,
      createdAt: json['createdAt'] as String,
      updatedAt: json['updatedAt'] as String,
      v: json['__v'] as num,

    );
  }

  Map<String, dynamic> toJson() {
    return {
      'email': email,
      'password': password,
      'name': name,
      'phone': phone,
      'avaterId': avaterId,
      '_id': id,
      'createdAt': createdAt,
      'updatedAt': updatedAt,
      '__v': v,

    };
  }

  Data copyWith({
    String? email,
    String? password,
    String? name,
    String? phone,
    num? avaterId,
    String? id,
    String? createdAt,
    String? updatedAt,
    num? v,

  }) {
    return Data(
      email: email ?? this.email,
      password: password ?? this.password,
      name: name ?? this.name,
      phone: phone ?? this.phone,
      avaterId: avaterId ?? this.avaterId,
      id: id ?? this.id,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      v: v ?? this.v,
    );
  }
}*/
