import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';

Future<void> savestudent(
  String student,
  String course,
  String register,
  BuildContext context,
) async {
  try {
    await FirebaseFirestore.instance.collection("student datas").add({
      "name": student,
      "course": course,
      "register": register,
    });
    Navigator.pop(context);
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text("Submit Successfully")));
  } catch (e) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(e.toString())));
  }
}

Stream<QuerySnapshot> getstudent() {
  return FirebaseFirestore.instance.collection("student datas").snapshots();
}

Future<void> studelete(String id) async {
  await FirebaseFirestore.instance.collection("student datas").doc(id).delete();
}

Future<void> updateStudent(
  String id,
  String name,
  String course,
  String register,
  BuildContext context,
) async  {
  await FirebaseFirestore.instance.collection("student datas").doc(id).update({
    'name': name,
    'course': course,
    'register': register,
  });ScaffoldMessenger.of(
    context,
    ).showSnackBar(SnackBar(content: Text("student details updated")));
    Navigator.pop(context);
}
