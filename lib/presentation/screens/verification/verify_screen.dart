// import 'dart:ui';

// import 'package:farmapp/presentation/widgets/controllers.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';

// class verify_screen extends StatefulWidget {
//   const verify_screen({super.key});

//   @override
//   State<verify_screen> createState() => _verify_screenState();
// }

// class _verify_screenState extends State<verify_screen> {
//   bool Correctval = false;
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.white,
//       body: Padding(
//         padding: const EdgeInsets.symmetric(horizontal: 12,vertical: 70),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.end,
//           children: [
//             Container(
//               alignment: Alignment.centerRight,
//               decoration: BoxDecoration(),
//               child: IconButton(
//                 icon: Icon(Icons.arrow_forward_ios),
//                 onPressed: () {},
//               ),
//             ),
//             SizedBox(
//               height: 55,
//             ),
//             Text(
//               "التحقق",
//               style: TextStyle(
//                 fontFamily: "Cairo",
//                 fontWeight: FontWeight.w700,
//                 fontSize: 32,
//               ),
//             ),
//             SizedBox(
//               height: 34,
//             ),
//             Text(
//               "أدخل رمز التحقق الذي أرسلناه للتو على بريدك الالكتروني.",
//               style: TextStyle(
//                 fontFamily: "Cairo",
//                 fontWeight: FontWeight.w400,
//                 color: Color(0xff000000),
//                 fontSize: 16,
//               ),
//             ),
//             SizedBox(
//               height: 36,
//             ),
//             Row(
//               mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//               children: [
//                 TextFildOtp(
//                   correctval: Correctval,
//                   controller: c1,
//                   first: true,
//                   last: false,
//                 ),
//                 TextFildOtp(
//                   correctval: Correctval,
//                   controller: c2,
//                   first: false,
//                   last: false,
//                 ),
//                 TextFildOtp(
//                   correctval: Correctval,
//                   controller: c3,
//                   first: false,
//                   last: false,
//                 ),
//                 TextFildOtp(
//                   correctval: Correctval,
//                   controller: c4,
//                   first: false,
//                   last: true,
//                 ),
//               ],
//             ),
//             SizedBox(
//               height: 65,
//             ),
//             Center(
//               child: ElevatedButton(
//                   style: ElevatedButton.styleFrom(
//                       shape: LinearBorder(),
//                       fixedSize: Size(327, 50),
//                       backgroundColor: Color(0xff4CAD73)),
//                   onPressed: () {},
//                   child: Text(
//                     "تحقق",
//                     style: TextStyle(
//                       color: Colors.white,
//                       fontFamily: "Cairo",
//                       fontWeight: FontWeight.w700,
//                       fontSize: 22,
//                     ),
//                   )),
//             ),
//             Expanded(
//                 child: Row(
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: [
//                 TextButton(
//                   onPressed: () {},
//                   child: Text(
//                     " إرسال",
//                     style: TextStyle(
//                       color: Color(0xff4CAD73),
//                       fontSize: 16,
//                       fontWeight: FontWeight.w400,
//                       fontFamily: "Cairo",
//                     ),
//                   ),
//                 ),

//                 Text(
//                   " لم تتلق رمزا ؟ ",
//                   style: TextStyle(
//                     fontSize: 16,
//                     fontWeight: FontWeight.w400,
//                     fontFamily: "Cairo",
//                   ),
//                 ),
//               ],
//             )),
//           ],
//         ),
//       ),
//     );
//   }

//   @override
//   void dispose() {
//     c1.dispose();
//     c2.dispose();
//     c3.dispose();
//     c4.dispose();
//     super.dispose();
//   }
// }

// class TextFildOtp extends StatelessWidget {
//   bool first;
//   bool last;
//   bool correctval;
//   TextEditingController controller;

//   TextFildOtp({
//     required this.controller,
//     required this.correctval,
//     required this.first,
//     required this.last,
//     super.key,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       decoration: BoxDecoration(
//         borderRadius: BorderRadius.circular(10),
//         border: Border.all(
//             width: 1.5, color: correctval ? Color(0xff4CAD73) : Colors.red),
//       ),
//       child: TextField(
//         onChanged: (value) {
//           if (value.isNotEmpty && last == false) {
//             FocusScope.of(context).nextFocus();
//           } else if (value.isEmpty && first == false) {
//             FocusScope.of(context).previousFocus();
//           }
//         },
//         keyboardType: TextInputType.number,
//         inputFormatters: [LengthLimitingTextInputFormatter(1)],
//         textAlign: TextAlign.center,
//         style: TextStyle(
//             fontFamily: "Bahnschrift",
//             fontSize: 20,
//             fontWeight: FontWeight.w700),
//         decoration: InputDecoration(
//           border: InputBorder.none,
//           constraints: BoxConstraints(
//               maxWidth: MediaQuery.sizeOf(context).width / 5,
//               maxHeight: MediaQuery.sizeOf(context).height / 4),
//         ),
//       ),
//     );
//   }
// }
import 'package:farmapp/presentation/cubits/verify_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

final c1 = TextEditingController();
final c2 = TextEditingController();
final c3 = TextEditingController();
final c4 = TextEditingController();

class VerifyScreen extends StatefulWidget {
  final String email;
  const VerifyScreen({super.key, required this.email});

  @override
  State<VerifyScreen> createState() => _VerifyScreenState();
}

class _VerifyScreenState extends State<VerifyScreen> {
  bool correctVal = true;

  @override
  void dispose() {
    c1.dispose();
    c2.dispose();
    c3.dispose();
    c4.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => VerifyCubit(),
      child: BlocConsumer<VerifyCubit, VerifyState>(
        listener: (context, state) {
          if (state is VerifySuccess) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                  content: Text(state.message), backgroundColor: Colors.green),
            );
          } else if (state is VerifyError) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.error), backgroundColor: Colors.red),
            );
          }
        },
        builder: (context, state) {
          return Scaffold(
            backgroundColor: Colors.white,
            body: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 70),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Container(
                    alignment: Alignment.centerRight,
                    child: IconButton(
                      icon: Icon(Icons.arrow_forward_ios),
                      onPressed: () {},
                    ),
                  ),
                  SizedBox(height: 55),
                  Text(
                    "التحقق",
                    style: TextStyle(
                        fontFamily: "Cairo",
                        fontWeight: FontWeight.w700,
                        fontSize: 32),
                  ),
                  SizedBox(height: 34),
                  Text(
                    "أدخل رمز التحقق الذي أرسلناه للتو على بريدك الالكتروني.",
                    style: TextStyle(
                        fontFamily: "Cairo",
                        fontWeight: FontWeight.w400,
                        fontSize: 16),
                  ),
                  SizedBox(height: 36),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      TextFildOtp(
                          controller: c1,
                          correctval: correctVal,
                          first: true,
                          last: false),
                      TextFildOtp(
                          controller: c2,
                          correctval: correctVal,
                          first: false,
                          last: false),
                      TextFildOtp(
                          controller: c3,
                          correctval: correctVal,
                          first: false,
                          last: false),
                      TextFildOtp(
                          controller: c4,
                          correctval: correctVal,
                          first: false,
                          last: true),
                    ],
                  ),
                  SizedBox(height: 65),
                  Center(
                    child: ElevatedButton(
                      onPressed: () {
                        final otpCode = c1.text + c2.text + c3.text + c4.text;
                        print("الرمز المدخل: \$otpCode");
                        // يمكن التحقق لاحقًا من الكود
                      },
                      style: ElevatedButton.styleFrom(
                        shape: LinearBorder(),
                        fixedSize: Size(327, 50),
                        backgroundColor: Color(0xff4CAD73),
                      ),
                      child: Text(
                        "تحقق",
                        style: TextStyle(
                            color: Colors.white,
                            fontFamily: "Cairo",
                            fontWeight: FontWeight.w700,
                            fontSize: 22),
                      ),
                    ),
                  ),
                  Expanded(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        state is VerifyLoading
                            ? CircularProgressIndicator()
                            : TextButton(
                                onPressed: () {
                                  context
                                      .read<VerifyCubit>()
                                      .sendVerificationCode(
                                        email:
                                            "test@example.com", // ← غيّره لاحقًا حسب المستخدم
                                        isNewUser: true,
                                      );
                                },
                                child: Text(
                                  " إرسال",
                                  style: TextStyle(
                                    color: Color(0xff4CAD73),
                                    fontSize: 16,
                                    fontWeight: FontWeight.w400,
                                    fontFamily: "Cairo",
                                  ),
                                ),
                              ),
                        Text(
                          " لم تتلق رمزا ؟ ",
                          style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w400,
                              fontFamily: "Cairo"),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

class TextFildOtp extends StatelessWidget {
  final bool first;
  final bool last;
  final bool correctval;
  final TextEditingController controller;

  const TextFildOtp({
    required this.controller,
    required this.correctval,
    required this.first,
    required this.last,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        border: Border.all(
          width: 1.5,
          color: correctval ? Color(0xff4CAD73) : Colors.red,
        ),
      ),
      child: TextField(
        onChanged: (value) {
          if (value.isNotEmpty && last == false) {
            FocusScope.of(context).nextFocus();
          } else if (value.isEmpty && first == false) {
            FocusScope.of(context).previousFocus();
          }
        },
        keyboardType: TextInputType.number,
        inputFormatters: [LengthLimitingTextInputFormatter(1)],
        textAlign: TextAlign.center,
        style: TextStyle(
            fontFamily: "Bahnschrift",
            fontSize: 20,
            fontWeight: FontWeight.w700),
        decoration: InputDecoration(
          border: InputBorder.none,
          constraints: BoxConstraints(
            maxWidth: MediaQuery.sizeOf(context).width / 5,
            maxHeight: MediaQuery.sizeOf(context).height / 4,
          ),
        ),
      ),
    );
  }
}
