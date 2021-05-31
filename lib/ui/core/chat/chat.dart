import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LoginScreen extends StatefulWidget {
  LoginScreen({Key key, this.title}) : super(key: key);

  final String title;

  @override
  LoginScreenState createState() => LoginScreenState();
}

class LoginScreenState extends State<LoginScreen> {
  final FirebaseAuth firebaseAuth = FirebaseAuth.instance;
  SharedPreferences prefs;

  bool isLoading = false;
  bool isLoggedIn = false;
  User currentUser;

  @override
  void initState() {
    super.initState();
    isSignedIn();
  }

  void isSignedIn() async {
    this.setState(() {
      isLoading = true;
    });

    prefs = await SharedPreferences.getInstance();

    if (isLoggedIn) {
      print('loggedin');
      // Navigator.push(
      //   context,
      //   MaterialPageRoute(
      //       builder: (context) =>
      //           HomeScreen(currentUserId: prefs.getString('id'))),
      // );
    }

    this.setState(() {
      isLoading = false;
    });
  }

  Future<Null> handleSignIn() async {
    prefs = await SharedPreferences.getInstance();

    this.setState(() {
      isLoading = true;
    });

    // GoogleSignInAccount googleUser = await googleSignIn.signIn();
    // GoogleSignInAuthentication googleAuth = await googleUser.authentication;

    // final AuthCredential credential = GoogleAuthProvider.credential(
    //   accessToken: googleAuth.accessToken,
    //   idToken: googleAuth.idToken,
    // );

    User firebaseUser = (await firebaseAuth.signInWithCustomToken(
            "eyJhbGciOiJSUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1aWQiOiI3MzVFRmVZNVJHWTJvVUFkN3VRNUxyU2JocXYxIiwiaXNzIjoiY2hhdC0yNTVAbW9iaWxpdHlpbnRlbGNoYXRzLmlhbS5nc2VydmljZWFjY291bnQuY29tIiwic3ViIjoiY2hhdC0yNTVAbW9iaWxpdHlpbnRlbGNoYXRzLmlhbS5nc2VydmljZWFjY291bnQuY29tIiwiYXVkIjoiaHR0cHM6Ly9pZGVudGl0eXRvb2xraXQuZ29vZ2xlYXBpcy5jb20vZ29vZ2xlLmlkZW50aXR5LmlkZW50aXR5dG9vbGtpdC52MS5JZGVudGl0eVRvb2xraXQiLCJleHAiOjE2MjIzNzU5NDksImlhdCI6MTYyMjM3MjM0OX0.IDy1mcJgAzdakBF_5bXEOI65vLcaFmKB12fg7dUPViBQaWWElcpZFPC3KtGdgw-UvK-klF6atwssdRshr-uWS_tEp5V_4-LqVVzmoWiljJ-tVVdxzaeCZUQfGdMN2owZRBlTWoXQnEV8KE4B4LAbDzXKTnDvc_yoZx89Co03ozuiyPmJC7pIv8Rczyj7A1hAO3J1nVllsBcgF-6LV6e27ioGFYOkcti5wLuqFnhz-nDxoIdLlc2UW7YcPX7pkA7-0Lpq4VfN4kKTEL4CcGLTvJ908AtpwZWDJAyE_eNsqZWsr95IYU1-eV8_6WQ3hZ_daJEL9x8gnb_6cPw8eTiYDw"))
        .user;

    if (firebaseUser != null) {
      // Check is already sign up
      final QuerySnapshot result = await FirebaseFirestore.instance
          .collection('users')
          .where('id', isEqualTo: firebaseUser.uid)
          .get();
      final List<DocumentSnapshot> documents = result.docs;
      if (documents.length == 0) {
        // Update data to server if new user
        FirebaseFirestore.instance
            .collection('users')
            .doc(firebaseUser.uid)
            .set({
          'nickname': firebaseUser.displayName,
          'photoUrl': firebaseUser.photoURL,
          'id': firebaseUser.uid,
          'createdAt': DateTime.now().millisecondsSinceEpoch.toString(),
          'chattingWith': null
        });

        // Write data to local
        currentUser = firebaseUser;
        await prefs.setString('id', currentUser.uid);
        await prefs.setString('nickname', currentUser.displayName);
        await prefs.setString('photoUrl', currentUser.photoURL);
      } else {
        // Write data to local
        // await prefs.setString('id', documents[0].data()['id']);
        ///  await prefs.setString('nickname', documents[0].data()['nickname']);
        // await prefs.setString('photoUrl', documents[0].data()['photoUrl']);
        //  await prefs.setString('aboutMe', documents[0].data()['aboutMe']);
      }
      // Fluttertoast.showToast(msg: "Sign in success");
      this.setState(() {
        isLoading = false;
      });

      //   Navigator.push(
      //       context,
      //       MaterialPageRoute(
      //           builder: (context) =>
      //               HomeScreen(currentUserId: firebaseUser.uid)));
      // } else {
      //   Fluttertoast.showToast(msg: "Sign in fail");
      //   this.setState(() {
      //     isLoading = false;
      //   });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: Text(
            "widget.title",
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          centerTitle: true,
        ),
        body: Stack(
          children: <Widget>[
            Center(
              child: FlatButton(
                  onPressed: () => handleSignIn().catchError((err) {
                        // Fluttertoast.showToast(msg: "Sign in fail");
                        this.setState(() {
                          isLoading = false;
                        });
                      }),
                  child: Text(
                    'SIGN IN WITH GOOGLE',
                    style: TextStyle(fontSize: 16.0),
                  ),
                  color: Color(0xffdd4b39),
                  highlightColor: Color(0xffff7f7f),
                  splashColor: Colors.transparent,
                  textColor: Colors.white,
                  padding: EdgeInsets.fromLTRB(30.0, 15.0, 30.0, 15.0)),
            ),

            // Loading
          ],
        ));
  }
}
