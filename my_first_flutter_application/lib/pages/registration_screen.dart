import 'package:flutter/material.dart';
import '../widgets/my_textfield.dart';

class MySecondPage extends StatefulWidget {
  const MySecondPage({super.key});

  @override
  State<MySecondPage> createState() => _MySecondPageState();
}

class _MySecondPageState extends State<MySecondPage> {
  //Declaration of Controller/variables
  final TextEditingController _fullname = TextEditingController();
  final TextEditingController _email = TextEditingController();
  final TextEditingController _number = TextEditingController();
  final TextEditingController _password = TextEditingController();



  //Define Method for Clear or Dispose values on memory when exit
  @override
  void dispose() {
    _fullname.dispose();
    _email.dispose();
    _number.dispose();
    _password.dispose();
    super.dispose();
  }

 //Define Method for Submit
void _submit() {
  FocusScope.of(context).unfocus(); // close keyboard

  // if the fields are empty
  if (_fullname.text.isEmpty ||
      _email.text.isEmpty ||
      _number.text.isEmpty ||
      _password.text.isEmpty) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("All Fields are Required!")),
    );
  } else {
    // if the fields are not empty
    showDialog(
      context: context,
      useRootNavigator: true,
      barrierDismissible: false,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Success'),
          content: Text(
            'Name: ${_fullname.text}\n'
            'Email: ${_email.text}\n'
            'Number: ${_number.text}\n'
            'Password: ${_password.text}',
          ),
          actions: [
            ElevatedButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text('OK'),
            ),
          ],
        );
      },
    );
  }
}

  //Define Method for Clear
  void _clearData() {
    _fullname.clear();
    _email.clear();
    _number.clear();
    _password.clear();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.primary,
        title: const Text(
          "Borrower's Registration",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        foregroundColor: Colors.white,
      ),

      //scroll view
      body: SingleChildScrollView(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            CircleAvatar(
              radius: 60,
              backgroundImage: AssetImage('assets/images/my_avatar.png'),
            ),

            SizedBox(height: 15),

            Text(
              'Register Your Account',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Color.fromARGB(255, 48, 48, 49),
              ),
            ),

            Divider(color: Colors.grey, thickness: 1),

            SizedBox(height: 15),

            MyTextfield(
              label: 'Enter Fullname',
              icon: Icons.person,
              controller: _fullname,
            ),

            SizedBox(height: 15),

            MyTextfield(
              label: 'Enter Email Address',
              icon: Icons.mail,
              controller: _email,
            ),

            SizedBox(height: 15),

            MyTextfield(
              label: 'Enter Phone Number',
              icon: Icons.phone,
              controller: _number,
            ),

            SizedBox(height: 15),

            TextField(
              controller: _password,
              obscureText: true, //hide characters
              decoration: InputDecoration(
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                labelText: 'Enter Password',
                prefixIcon: Icon(Icons.lock),
                prefixIconColor: Color.fromARGB(255, 90, 90, 90),
              ),
            ),

            SizedBox(height: 20),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: _clearData,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color.fromARGB(255, 187, 187, 187),
                      foregroundColor: Color.fromARGB(255, 44, 44, 44),
                      elevation: 10,
                      shadowColor: Colors.black.withOpacity(0.2),
                      surfaceTintColor: Colors.transparent,
                      padding: EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 20,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(24),
                      ),
                    ),
                    child: Text('Clear'),
                  ),
                ),

                const SizedBox(width: 20),

                Expanded(
                  child: ElevatedButton(
                    onPressed: _submit,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color.fromARGB(255, 4, 70, 124),
                      foregroundColor: Color.fromARGB(255, 255, 255, 255),
                      elevation: 10,
                      shadowColor: Colors.black.withOpacity(0.2),
                      surfaceTintColor: Colors.transparent,
                      padding: EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 20,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(24),
                      ),
                    ),
                    child: Text('Register'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
