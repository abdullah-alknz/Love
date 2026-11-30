import 'package:flutter/material.dart';
import 'package:love/heart.dart';
import 'package:love/home.dart';

class Welcome extends StatefulWidget {
  const Welcome({super.key});

  @override
  State<Welcome> createState() => _WelcomeState();
}

class _WelcomeState extends State<Welcome> {
  GlobalKey<FormState> textFormField = GlobalKey<FormState>();
  TextEditingController password = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: HeartRainBackground(
        child: Container(
          width: double.infinity,
          height: double.infinity,
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xff1A1018), Color(0xff301020)],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
          ),

          child: SafeArea(
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.symmetric(
                vertical: 100,
                horizontal: 10,
              ),

              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // const Text(
                  //  // "عبدو ❤️ حبيبه",
                  //   style: TextStyle(fontSize: 25, color: Colors.white),
                  // ),

                  const SizedBox(height: 25),

                  Container(
                    height: 350,
                    width: MediaQuery.of(context).size.width * 0.9,

                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [
                          Color.fromARGB(185, 179, 9, 108),
                          Color.fromARGB(125, 0, 0, 0),
                        ],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.circular(50),
                      boxShadow: const [
                        BoxShadow(
                          spreadRadius: 1,
                          color: Color.fromARGB(19, 255, 255, 255),
                          blurRadius: 100,
                          offset: Offset(10, 40),
                        ),
                      ],
                    ),

                    child: Column(
                      children: [
                        const Padding(
                          padding: EdgeInsets.all(8),
                          child: Text(
                            "اكتب كلمه السر",
                            style: TextStyle(fontSize: 16, color: Colors.white),
                          ),
                        ),

                        Padding(
                          padding: const EdgeInsets.symmetric(
                            vertical: 60,
                            horizontal: 10,
                          ),

                          child: Form(
                            key: textFormField,
                            child: TextFormField(
                              textAlign: TextAlign.center,
                              controller: password,

                              validator: (value) {
                                if (value == null || value.trim().isEmpty) {
                                  return "من فضلك لا تترك الحقل فارغ";
                                }
                                if (value.trim() != "بحبك") {
                                  return "كلمه السر خطا";
                                }
                                return null;
                              },

                              style: const TextStyle(color: Colors.white),

                              decoration: InputDecoration(
                                label: const Text(
                                  "كلمه السر",
                                  style: TextStyle(
                                    color: Color.fromARGB(151, 255, 255, 255),
                                  ),
                                ),
                                suffixIcon: const Icon(
                                  Icons.password,
                                  color: Colors.white,
                                ),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(30),
                                ),
                              ),
                            ),
                          ),
                        ),

                        Padding(
                          padding: const EdgeInsets.symmetric(
                            vertical: 8,
                            horizontal: 50,
                          ),

                          child: InkWell(
                            onTap: () {
                              if (textFormField.currentState!.validate()) {
                                Navigator.of(context).pushAndRemoveUntil(
                                  MaterialPageRoute(
                                    builder: (context) => Home(),
                                  ),
                                  ((route) => false),
                                );
                              }
                            },

                            child: Container(
                              alignment: Alignment.center,
                              height: 50,

                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(40),
                                gradient: const LinearGradient(
                                  colors: [
                                    Color.fromARGB(164, 0, 0, 0),
                                    Color.fromARGB(209, 218, 10, 79),
                                  ],
                                  begin: Alignment.topLeft,
                                  end: Alignment.bottomRight,
                                ),
                                boxShadow: const [
                                  BoxShadow(
                                    blurStyle: BlurStyle.inner,
                                    spreadRadius: 1,
                                    color: Color.fromARGB(148, 255, 255, 255),
                                    blurRadius: 60,
                                  ),
                                ],
                              ),

                              child: const Text(
                                "دخول",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 18,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
