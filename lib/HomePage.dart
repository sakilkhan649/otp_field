import 'package:flutter/material.dart';
import 'package:pinput/pinput.dart';

class Homepage extends StatelessWidget {
  Homepage({super.key});

  final pinController = TextEditingController();

  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    final defaultPinTheme = PinTheme(
      width: 56,
      height: 60,
      textStyle: TextStyle(fontSize: 22, color: Colors.black),
      decoration: BoxDecoration(
        color: Colors.green.shade100,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.transparent),
      ),
    );

    return Scaffold(
      appBar: AppBar(
        title: Text("OTP TextField"),
        centerTitle: true,
        backgroundColor: Colors.green,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Container(
            margin: EdgeInsets.only(top: 40),
            width: double.infinity,
            child: Column(
              children: [
                Text(
                  "Verification",
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Container(
                  margin: EdgeInsets.symmetric(vertical: 40),
                  child: Text(
                    "Enter the code sent to your number",
                    style: TextStyle(color: Colors.grey, fontSize: 18),
                  ),
                ),
                Container(
                  margin: EdgeInsets.only(bottom: 40),
                  child: Text(
                    "+93 744 795 640",
                    style: TextStyle(color: Colors.black, fontSize: 18),
                  ),
                ),
                Pinput(
                  length: 6,
                  controller: pinController,
                  defaultPinTheme: defaultPinTheme,
                  focusedPinTheme: defaultPinTheme.copyWith(
                    decoration: defaultPinTheme.decoration!.copyWith(
                      border: Border.all(color: Colors.green, width: 2),
                    ),
                  ),
                  submittedPinTheme: defaultPinTheme.copyWith(
                    decoration: defaultPinTheme.decoration!.copyWith(
                      color: Colors.green.shade200,
                      border: Border.all(color: Colors.green),
                    ),
                  ),
                  onCompleted: (pin) => debugPrint(pin),
                  validator: (value) {
                    // Null check
                    if (value == null || value.isEmpty) {
                      return 'Enter OTP';
                    }
                    // 6 digit check
                    if (value.length < 6) {
                      return 'Enter 6 digit OTP';
                    }
                    // Only number check
                    if (!RegExp(r'^[0-9]+$').hasMatch(value)) {
                      return 'Enter Only number';
                    }
                    return null;
                  },
                  // all field validation
                  forceErrorState: true,
                  errorTextStyle: TextStyle(
                    color: Colors.red,
                    fontSize: 14,
                  ),
                ),

                SizedBox(height: 30),

                ElevatedButton(
                  onPressed: () {
                    // Form validate
                    if (_formKey.currentState!.validate()) {
                      // OTP Right
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text('OTP is Right! ✓'),
                          backgroundColor: Colors.green,
                          duration: Duration(seconds: 2),
                        ),
                      );
                      // Navigator.push(context, MaterialPageRoute(builder: (_) => NextPage()));
                    } else {
                      // OTP error message
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text('Please field all Text Fielded'),
                          backgroundColor: Colors.red,
                          duration: Duration(seconds: 2),
                        ),
                      );
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                    padding: EdgeInsets.symmetric(horizontal: 50, vertical: 15),
                  ),
                  child: Text(
                    "Verify",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                      fontSize: 18,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}