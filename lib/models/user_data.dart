import 'package:cloud_firestore/cloud_firestore.dart';

class UserData {
  final String uid;
  final String name;
  final String email;
  final DateTime? createdAt; 
  final DateTime? updatedAt; 

  UserData({
    required this.uid,
    required this.name,
    required this.email,
    this.createdAt,
    this.updatedAt,
  });

  factory UserData.fromMap(Map<String, dynamic> map) {
    try {
      return UserData(
        uid: map['uid'] as String,
        name: map['name'] as String,
        email: map['email'] as String,
        createdAt: (map['createdAt'] as Timestamp?)?.toDate(), 
        updatedAt: (map['updatedAt'] as Timestamp?)?.toDate(), 
      );
    } catch (e) {
 
      rethrow; 
    }
  }

  Map<String, dynamic> toMap() {
    return {
      'uid': uid,
      'name': name,
      'email': email,
      'createdAt': createdAt != null ? Timestamp.fromDate(createdAt!) : null, 
      'updatedAt': updatedAt != null ? Timestamp.fromDate(updatedAt!) : null,
    };
  }
}