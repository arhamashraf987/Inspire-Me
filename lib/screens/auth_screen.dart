import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:google_sign_in/google_sign_in.dart';
class authsc extends StatefulWidget {
  const authsc({super.key});

  @override
  State<authsc> createState() => _authscState();
}

class _authscState extends State<authsc> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  bool isLogin = false;
  bool isLoading = false;
  Future<void> _submit() async{
    String email = _emailController.text.trim();
    String password = _passwordController.text.trim();
if (email.isEmpty || password.isEmpty) {
  ScaffoldMessenger.of(context).showSnackBar(
    const SnackBar(
      content: Text('Please enter email and password'),
      backgroundColor: Colors.red,
    ),
  );
  return;
}
    if (!isLogin && password.length < 6) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Password must be at least 6 characters'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }
    setState(() => isLoading = true);
    try {


        if (isLogin) {
await FirebaseAuth.instance.signInWithEmailAndPassword(
email: email,
password: password,
);
} else {
await FirebaseAuth.instance.createUserWithEmailAndPassword(
email: email,
password: password,
);

}
    } catch(e) {
ScaffoldMessenger.of(context).showSnackBar(
  SnackBar(content: Text(e.toString()))
);

    }
    setState(()=> isLoading =false);
  }
  Future<void> _googlesign()async {
    setState(()=>isLoading = true);
    try {
      final GoogleSignInAccount? googleUser = await GoogleSignIn().signIn();
      if (googleUser == null) return;
      final GoogleSignInAuthentication googleauth = await googleUser
          .authentication;
      final credentials = GoogleAuthProvider.credential(
        idToken: googleauth.idToken,
        accessToken: googleauth.accessToken,
      );
      await FirebaseAuth.instance.signInWithCredential(credentials);
    } catch(e) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Sign in Failed $e")));
    }
    setState(()=> isLoading= false);
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      body:
          Container(
            margin: EdgeInsets.only(left: 18, top: 30, right: 18),
            child: Column(
              children: [
                Image.asset("assets/authp.jpeg", height: 250,),
                Column(
                  children: [
                    Card(
                      elevation: 8,
                      child: Column(
                        children: [
                          Text(isLogin? "Welcome Back" : "Create Account",style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold, color: Colors.purple),),
                          Container(
                            margin: EdgeInsets.only( top: 20, left: 18, right: 18),
                            decoration: BoxDecoration(
                              border: Border.all(),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Row(
                              children: [
                                Container(
                                    margin: EdgeInsets.only(left: 5, right: 10),
                                    child: Icon(Icons.email)), Expanded(
                                  child: TextField(
                                    controller: _emailController,
                                    decoration: InputDecoration(
                                      hintText: "Enter Email",
                                      border: InputBorder.none

                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Container(
                            margin: EdgeInsets.only( top: 20, left: 18, right: 18),
                            decoration: BoxDecoration(
                              border: Border.all(),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Row(
                              children: [
                                Container(
                                    margin: EdgeInsets.only(left: 5, right: 10),
                                    child: Icon(Icons.lock)), Expanded(
                                  child: TextField(
                                    controller: _passwordController,
                                    decoration: InputDecoration(
                                        hintText: "Enter Password",
                                        border: InputBorder.none
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Container(
                            margin: EdgeInsets.only(top: 18),
                            child: isLoading? CircularProgressIndicator() :
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                ElevatedButton(onPressed: _submit,
                                    child: Text(isLogin? "Sign In": "Sign Up" , style: TextStyle(fontSize: 20, color: Colors.white),), style:
                                  ElevatedButton.styleFrom(
                                    backgroundColor: Colors.blueAccent
                                  ),
                                )
                              ],
                            ),
                          ),
                          Container(
                            margin: EdgeInsets.only(top: 10),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [

                                ElevatedButton.icon(onPressed: _googlesign, style: ElevatedButton.styleFrom(
                                  elevation: 8
                                ),
                                    icon: Icon(Icons.g_mobiledata, size: 40,),
                                    label: Text("Continue with Google",
                                      style: TextStyle(color: Colors.black),))
                              ],
                            ),
                          ),
                          Container(
                            margin: EdgeInsets.only(top: 10),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                TextButton(onPressed: ()=>setState(()=> isLogin =!isLogin), child: Text(isLogin? "Don't have an Account? Sign Up": "Already have an Account? Sign In"))
                              ],
                            ),
                          )
                        ],
                      ),
                    ),
                  ],
                )
              ],
            ),
          ),

    );
  }
}
