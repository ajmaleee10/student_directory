import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:student_directory/sevices.dart';

class Studentdirectory extends StatelessWidget {
  TextEditingController student = TextEditingController();
  TextEditingController course = TextEditingController();
  TextEditingController register = TextEditingController();
  final formkey = GlobalKey<FormState>();
  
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
              return ListTile(
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(
                      onPressed: () {},
                      icon: Icon(Icons.edit, color: Colors.green),
                    ),
                    IconButton(
                      onPressed: () {
                        studelete(student[index].id);
                      },
                      icon: Icon(Icons.delete, color: Colors.red),
                    ),
                  ],
                ),
                title: Text(student[index]["name"]),
                subtitle: Row(
                  children: [
                    Text(student[index]["course"]),
                    SizedBox(width: 5),
                    Text(student[index]["register"]),
                  ],
                ),
              );
            },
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
