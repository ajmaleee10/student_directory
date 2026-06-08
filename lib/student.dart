import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:student_directory/sevices.dart';

class Studentdirectory extends StatefulWidget {
  @override
  State<Studentdirectory> createState() => _StudentdirectoryState();
}

class _StudentdirectoryState extends State<Studentdirectory> {
  TextEditingController student = TextEditingController();

  TextEditingController course = TextEditingController();

  TextEditingController register = TextEditingController();

  final formkey = GlobalKey<FormState>();
  void showEditBottomSheet(DocumentSnapshot doc) {
  final data = doc.data() as Map<String, dynamic>;

  student.text = data['name'] ?? '';
  register.text = data['register'] ?? '';
  course.text = data['course'] ?? '';

  showModalBottomSheet(
    context: context,
    builder: (_) => SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              "Edit Student",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),

            TextField(
              controller: student,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 12),

            TextField(
              controller: course,
              decoration: const InputDecoration(
                hintText: 'Course',
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 12),

            TextField(
              controller: register,
              decoration: const InputDecoration(
                hintText: 'Register',
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 16),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  updateStudent(
                    doc.id,
                    student.text,
                    course.text,
                    register.text,
                    context,
                  );
                  Navigator.pop(context);
                },
                child: const Text("Update"),
              ),
            ),
          ],
        ),
      ),
    ),
  );
}
  // void showEditBottomSheet(DocumentSnapshot doc) {
  //   // Pre-fill form fields with existing student data
  //   student.text = doc['name'];
  //   register.text = doc['register'];
  //   course.text = doc['course'];

  //   showModalBottomSheet(
  //     context: context,
  //     builder:
  //         (_) => SingleChildScrollView(
  //           child: Padding(
  //             padding: EdgeInsets.all(16),
  //             child: Column(
  //               mainAxisSize: MainAxisSize.min,
  //               children: [
  //                 // Title
  //                 Text(
  //                   "Edit Student",
  //                   style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
  //                 ),
  //                 SizedBox(height: 16),
  //                 // Input fields for student information
  //                 TextField(
  //                   controller: student,
  //                   decoration: InputDecoration(
  //                     hintText: '',
  //                     border: OutlineInputBorder(),
  //                   ),
  //                 ),
  //                 SizedBox(height: 12),
  //                 TextField(
  //                   controller: course,
  //                   decoration: InputDecoration(
  //                     hintText: 'course',
  //                     border: OutlineInputBorder(),
  //                   ),
  //                 ),
  //                 SizedBox(height: 12),
  //                 TextField(
  //                   controller: register,
  //                   decoration: InputDecoration(
  //                     hintText: 'Register',
  //                     border: OutlineInputBorder(),
  //                   ),
  //                   keyboardType: TextInputType.number,
  //                 ),

  //                 SizedBox(height: 16),
  //                 // Update button
  //                 SizedBox(
  //                   width: double.infinity,
  //                   child: ElevatedButton(
  //                     onPressed:
  //                         () => updateStudent(
  //                           doc.id,
  //                           student.text,
  //                           course.text,
  //                           register.text,
  //                           context,
  //                         ),
  //                     child: Text("Update"),
  //                   ),
  //                 ),
  //               ],
  //             ),
  //           ),
  //         ),
  //   );
  // }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: Colors.lightBlue,
        title: Text(
          "STUDENT DIRECTORY",
          style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
        ),
      ),
      body: StreamBuilder(
        stream: getstudent(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return Center(child: Text("NO DATA ENTERED"));
          }
          final student = snapshot.data!.docs;
          return ListView.builder(
            itemCount: student.length,
            itemBuilder: (context, index) {
  final data =
      student[index].data() as Map<String, dynamic>;

  return ListTile(
    trailing: Row(  
      mainAxisSize: MainAxisSize.min,
      children: [
        IconButton(
          onPressed: () {
            showEditBottomSheet(student[index]);
          },
          icon: const Icon(Icons.edit, color: Colors.green),
        ),
        IconButton(
          onPressed: () {
            studelete(student[index].id);
          },
          icon: const Icon(Icons.delete, color: Colors.red),
        ),
      ],
    ),
    title: Text(data['name'] ?? ''),
    subtitle: Row(
      children: [
        Text(data['course'] ?? ''),
        const SizedBox(width: 5),
        Text(data['register'] ?? ''),
      ],
    ),
  );
},
            // itemBuilder: (context, index) {
            //   return ListTile(
            //     trailing: Row(
            //       mainAxisSize: MainAxisSize.min,
            //       children: [
            //         IconButton(
            //           onPressed: () {
            //             showEditBottomSheet(student[index]);
            //           },
            //           icon: Icon(Icons.edit, color: Colors.green),
            //         ),
            //         IconButton(
            //           onPressed: () {
            //             studelete(student[index].id);
            //           },
            //           icon: Icon(Icons.delete, color: Colors.red),
            //         ),
            //       ],
            //     ),
            //     title: Text(student[index]["name"]),
            //     subtitle: Row(
            //       children: [
            //         Text(student[index]["course"]),
            //         SizedBox(width: 5),
            //         Text(student[index]["register"]),
            //       ],
            //     ),
            //   );
            // },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          showDialog(
            context: context,
            builder: (context) {
              return AlertDialog(
                title: Center(
                  child: Text(
                    "ADD STUDENT DETAILS",
                    style: GoogleFonts.aDLaMDisplay(
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                content: Form(
                  key: formkey,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      TextFormField(
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return " Username is required";
                          }
                          return null;
                        },
                        controller: student,
                        decoration: InputDecoration(
                          fillColor: const Color.fromARGB(255, 225, 224, 224),
                          filled: true,
                          labelText: "STUDENT NAME",
                          labelStyle: GoogleFonts.akatab(
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                            color: Colors.black,
                          ),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                      ),
                      SizedBox(height: 15),
                      TextFormField(
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return " select the course";
                          }
                          return null;
                        },
                        controller: course,
                        decoration: InputDecoration(
                          fillColor: const Color.fromARGB(255, 225, 224, 224),
                          filled: true,
                          labelText: "COURSE SELECTED",
                          labelStyle: GoogleFonts.akatab(
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                            color: Colors.black,
                          ),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                      ),
                      SizedBox(height: 15),

                      TextFormField(
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return " Username is required";
                          }
                          return null;
                        },
                        controller: register,
                        decoration: InputDecoration(
                          fillColor: const Color.fromARGB(255, 225, 224, 224),
                          filled: true,
                          labelText: "REGISTER NUMBER",
                          labelStyle: GoogleFonts.akatab(
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                            color: Colors.black,
                          ),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                      ),
                      SizedBox(height: 17),
                      SizedBox(
                        height: 40,
                        width: 120,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.lightBlue,
                          ),
                          onPressed: () {
                            if (formkey.currentState!.validate()) {
                              savestudent(
                                student.text,
                                course.text,
                                register.text,
                                context,
                              );
                              student.clear();
                              course.clear();
                              register.clear();
                            }
                          },
                          child: Text(
                            "SUBMIT",
                            style: GoogleFonts.alice(
                              fontSize: 15,
                              fontWeight: FontWeight.bold,
                              color: Colors.black,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
        child: Icon(Icons.add, size: 30),
        tooltip: "Add ",
      ),
    );
  }
}
