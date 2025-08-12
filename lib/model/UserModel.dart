class UserModel {
  final String id;
  final String firstName;
  final String lastName;
  final String email;
  final String password;
  final String phonenumber;
  final double balance;
  final String role;
  final String status;
  final String createdAt;
  final String accountNumber;
  final String bankName;
  final String token;
  final String customerCode; // <-- Added field

  UserModel({
    required this.id,
    required this.firstName,
    required this.lastName,
    required this.email,
    required this.password,
    required this.phonenumber,
    required this.balance,
    required this.role,
    required this.status,
    required this.createdAt,
    required this.accountNumber,
    required this.bankName,
    required this.token,
    required this.customerCode, // <-- Added field
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'].toString(),
      firstName: json['first_name'] ?? '',
      lastName: json['last_name'] ?? '',
      email: json['email'] ?? '',
      password: json['password'] ?? '',
      phonenumber: json['phonenumber'] ?? '',
      balance: double.tryParse(json['balance'].toString()) ?? 0.0,
      role: json['role'] ?? '',
      status: json['status'] ?? '',
      createdAt: json['created_at'] ?? '',
      accountNumber: json['account_number'] ?? '',
      bankName: json['bank_name'] ?? '',
      token: json['token'] ?? '',
      customerCode: json['customer_code'] ?? '', // <-- Added field
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'first_name': firstName,
      'last_name': lastName,
      'email': email,
      'password': password,
      'phonenumber': phonenumber,
      'balance': balance,
      'role': role,
      'status': status,
      'created_at': createdAt,
      'account_number': accountNumber,
      'bank_name': bankName,
      'token': token,
      'customer_code': customerCode, // <-- Added field
    };
  }
}
