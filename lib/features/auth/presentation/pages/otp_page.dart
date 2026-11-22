import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';


class OTPView extends StatefulWidget {
  final String? otp;
  final String? accessToken;
  final String? refreshToken;
  final String? expires;

  const OTPView(
      {super.key,
      required this.otp,
      required this.accessToken,
      this.refreshToken,
      this.expires});

  @override
  // ignore: library_private_types_in_public_api
  _OTPViewState createState() => _OTPViewState();
}

class _OTPViewState extends State<OTPView> {
  TextEditingController one = TextEditingController();
  TextEditingController two = TextEditingController();
  TextEditingController three = TextEditingController();
  TextEditingController four = TextEditingController();
  TextEditingController five = TextEditingController();
  TextEditingController six = TextEditingController();
  // OtpFieldController otpController = OtpFieldController();
  String? message;

  @override
  void dispose() {
    one.dispose();
    two.dispose();
    three.dispose();
    four.dispose();
    five.dispose();
    six.dispose();
    super.dispose();

    SystemChrome.restoreSystemUIOverlays();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        // backgroundColor: AppColor.backgroundColor,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(30),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SizedBox(height: 30),
              const Text(
                "OTP Verification",
                style: TextStyle(
                  fontSize: 36,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 4),
              const Text(
                "Enter the six digit verfication code sent to your number",
                style: TextStyle(fontSize: 12),
              ),
              SizedBox(height: 30),
              // OTPTextField(
              //     otpFieldStyle: OtpFieldStyle(backgroundColor: Colors.white),
              //     controller: otpController,
              //     length: 6,
              //     keyboardType: TextInputType.number,
              //     width: MediaQuery.of(context).size.width,
              //     textFieldAlignment: MainAxisAlignment.spaceAround,
              //     fieldWidth: 45,
              //     fieldStyle: FieldStyle.box,
              //     outlineBorderRadius: 4,
              //     style: const TextStyle(
              //       fontSize: 20,
              //       fontWeight: FontWeight.bold,
              //     ),
              //     onChanged: (pin) {
              //       one.text = pin;
              //     },
              //     onCompleted: (pin) {
              //       one.text = pin;
              //     }),
              SizedBox(height: 30),
              ElevatedButton(
                onPressed: () {
                  // if (one.text == widget.otp) {
                  //   Get.find<AuthController>().saveToken(
                  //     widget.accessToken.toString(),
                  //     // widget.refreshToken.toString(),
                  //     // widget.expires.toString()
                  //   );

                  //   Get.find<UserController>().getUserInfo();
                  //   Get.find<CompanyController>().getCompanyInfo();
                  //   Get.find<DirtCollectionController>()
                  //       .getDirtCollectionInfo();
                  //   Get.find<NoticeController>()
                  //       .getNotice(0, "", "", "", "", 0, 0);
                  //   Get.find<FeedbackController>()
                  //       .filterFeedback(fullName: "", submitNumber: "");
                  //   Get.find<WasteCollectionController>()
                  //       .filterWasteCollectionRequests("");

                  //   Navigator.pushReplacement(
                  //       context,
                  //       MaterialPageRoute(
                  //           builder: (context) => const HomePage()));
                  // } else {
                    showAboutDialog(
                        context: context, applicationName: "Invalid OTP");
                  // }
                },
                // style: ElevatedButton.styleFrom(
                //   backgroundColor: AppColor.primaryColor,
                // ),
                child: const Text("Next"),
              ),
              SizedBox(height: 30),
              RichText(
                textAlign: TextAlign.center,
                text: TextSpan(
                  style: const TextStyle(color: Colors.black, fontSize: 14),
                  text: "Didn't receive the code?",
                  children: [
                    TextSpan(
                        text: " Go to Login Page",
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                        ),
                        recognizer: TapGestureRecognizer()
                          ..onTap = () {
                            one.clear();
                            // otpController.clear();
                            // Navigator.push(
                            //   context,
                            //   MaterialPageRoute(
                            //     builder: (context) => const SignInPage(),
                            //   ),
                            // );
                            // auth.logout();
                          })
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
