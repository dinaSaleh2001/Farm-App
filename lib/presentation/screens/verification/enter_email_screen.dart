// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import '../../cubits/verify_cubit.dart';
// import 'verify_screen.dart';

// class EnterEmailScreen extends StatefulWidget {
//   const EnterEmailScreen({super.key});

//   @override
//   State<EnterEmailScreen> createState() => _EnterEmailScreenState();
// }

// class _EnterEmailScreenState extends State<EnterEmailScreen> {
//   final TextEditingController _emailController = TextEditingController();
//   bool isNewUser = true;

//   @override
//   Widget build(BuildContext context) {
//     return BlocProvider(
//       create: (_) => VerifyCubit(),
//       child: Scaffold(
//         appBar: AppBar(title: Text('Enter your email')),
//         body: Padding(
//           padding: const EdgeInsets.all(16.0),
//           child: BlocConsumer<VerifyCubit, VerifyState>(
//             listener: (context, state) {
//               if (state is VerifySuccess) {
//                 ScaffoldMessenger.of(context).showSnackBar(
//                   SnackBar(
//                       content: Text(state.message),
//                       backgroundColor: Colors.green),
//                 );
//                 Navigator.push(
//                   context,
//                   MaterialPageRoute(
//                     builder: (_) =>
//                         VerifyScreen(email: _emailController.text.trim()),
//                   ),
//                 );
//               } else if (state is VerifyError) {
//                 ScaffoldMessenger.of(context).showSnackBar(
//                   SnackBar(
//                       content: Text(state.error), backgroundColor: Colors.red),
//                 );
//               }
//             },
//             builder: (context, state) {
//               return Column(
//                 children: [
//                   TextField(
//                     controller: _emailController,
//                     keyboardType: TextInputType.emailAddress,
//                     decoration: InputDecoration(labelText: "Email "),
//                   ),
//                   Row(
//                     children: [
//                       Checkbox(
//                         value: isNewUser,
//                         onChanged: (value) {
//                           setState(() => isNewUser = value ?? true);
//                         },
//                       ),
//                       Text("Are You new user"),
//                     ],
//                   ),
//                   ElevatedButton(
//                     onPressed: state is VerifyLoading
//                         ? null
//                         : () {
//                             final email = _emailController.text.trim();
//                             if (email.isNotEmpty) {
//                               context.read<VerifyCubit>().sendVerificationCode(
//                                     email: email,
//                                     isNewUser: isNewUser,
//                                   );
//                             } else {
//                               ScaffoldMessenger.of(context).showSnackBar(
//                                 SnackBar(
//                                     content:
//                                         Text("   Please enter your email ")),
//                               );
//                             }
//                           },
//                     child: state is VerifyLoading
//                         ? CircularProgressIndicator(color: Colors.white)
//                         : Text("Enter  "),
//                   ),
//                 ],
//               );
//             },
//           ),
//         ),
//       ),
//     );
//   }
// }
import 'package:farmapp/presentation/cubits/verify_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'verify_screen.dart';

class EnterEmailScreen extends StatefulWidget {
  const EnterEmailScreen({super.key});

  @override
  State<EnterEmailScreen> createState() => _EnterEmailScreenState();
}

class _EnterEmailScreenState extends State<EnterEmailScreen> {
  final TextEditingController _emailController = TextEditingController();
  bool isNewUser = true;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => VerifyCubit(),
      child: Scaffold(
        appBar: AppBar(title: Text('أدخل البريد الإلكتروني')),
        body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: BlocConsumer<VerifyCubit, VerifyState>(
            listener: (context, state) {
              if (state is VerifySuccess) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text(state.message), backgroundColor: Colors.green),
                );
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => VerifyScreen(email: _emailController.text.trim()),
                  ),
                );
              } else if (state is VerifyError) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text(state.error), backgroundColor: Colors.red),
                );
              }
            },
            builder: (context, state) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TextField(
                    controller: _emailController,
                    keyboardType: TextInputType.emailAddress,
                    decoration: InputDecoration(labelText: "البريد الإلكتروني"),
                  ),
                  Row(
                    children: [
                      Checkbox(
                        value: isNewUser,
                        onChanged: (value) {
                          setState(() => isNewUser = value ?? true);
                        },
                      ),
                      Text("هل أنت مستخدم جديد؟"),
                    ],
                  ),
                  ElevatedButton(
                    onPressed: state is VerifyLoading
                        ? null
                        : () {
                            final email = _emailController.text.trim();
                            if (email.isNotEmpty) {
                              context.read<VerifyCubit>().sendVerificationCode(
                                    email: email,
                                    isNewUser: isNewUser,
                                  );
                            } else {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(content: Text("من فضلك أدخل البريد الإلكتروني")),
                              );
                            }
                          },
                    child: state is VerifyLoading
                        ? CircularProgressIndicator(color: Colors.white)
                        : Text("إرسال كود التحقق"),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
