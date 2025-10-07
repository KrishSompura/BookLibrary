import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:untitled/registration_page.dart';
import 'package:untitled/view/widgets/bottom_nav_bar.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Login_page extends StatefulWidget {
  const Login_page({super.key});

  @override
  State<Login_page> createState() => _Login_pageState();
}

class _Login_pageState extends State<Login_page> with SingleTickerProviderStateMixin {
  late TextEditingController emailController;
  late TextEditingController passwordController;

  final _formKey = GlobalKey<FormState>();
  bool _isLoading = false;

  // --- Animation and Focus ---
  late AnimationController _animationController;
  late Animation<Offset> _slideAnimationTitle;
  late Animation<Offset> _slideAnimationForm;
  late Animation<double> _fadeAnimationTitle;


  final FocusNode _emailFocusNode = FocusNode();
  final FocusNode _passwordFocusNode = FocusNode();
  bool _isFormFocused = false;

  final double _titleOffsetY = -160.0; // Move title up by 150 pixels
  final double _formAndImageOffsetY = -200.0; // Move form and background image up

  @override
  void initState() {
    super.initState();
    emailController = TextEditingController();
    passwordController = TextEditingController();

     _checkLoginStatus();

    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 400), // Animation duration
    );

    // Title slides up and fades
    _slideAnimationTitle = Tween<Offset>(
      begin: Offset.zero,
      end: Offset(0.0, _titleOffsetY / 500),
    ).animate(CurvedAnimation(parent: _animationController, curve: Curves.easeInOut));

    _fadeAnimationTitle = Tween<double>(
      begin: 1.0,
      end: 0.0,
    ).animate(CurvedAnimation(parent: _animationController, curve: Curves.easeIn));


    // Form and background image slide up
    // If you prefer SlideTransition for the form too, you can wrap the Positioned form card in it.

    _emailFocusNode.addListener(_onFocusChange);
    _passwordFocusNode.addListener(_onFocusChange);
  }
  ///  Check login status
  Future<void> _checkLoginStatus() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? savedEmail = prefs.getString('user_email');

    if (savedEmail != null && savedEmail.isNotEmpty) {
      // Auto-skip login
      if (mounted) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const BottomNavbarScreen()),
        );
      }
    } else {
      if (mounted) {
        setState(() {
          emailController.text = savedEmail ?? '';
        });
    }
    }
  }

  void _onFocusChange() {
    final bool currentlyFocused = _emailFocusNode.hasFocus || _passwordFocusNode.hasFocus;
    if (currentlyFocused && !_isFormFocused) {
      _animationController.forward();
      setState(() {
        _isFormFocused = true;
      });
    } else if (!currentlyFocused && _isFormFocused) {
      // Optional: Reverse animation when fields lose focus AND are empty
      // For now, let's keep it simple: once focused, it stays up until manual reset or page change.
      // If you want it to come back down when both fields are empty and unfocused:
      if (emailController.text.isEmpty && passwordController.text.isEmpty) {
        _animationController.reverse();
        setState(() {
          _isFormFocused = false;
        });
      }
    }
  }

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    _animationController.dispose();
    _emailFocusNode.removeListener(_onFocusChange);
    _passwordFocusNode.removeListener(_onFocusChange);
    _emailFocusNode.dispose();
    _passwordFocusNode.dispose();
    super.dispose();
  }


  Future<void> _loginUser() async {
    _emailFocusNode.unfocus();
    _passwordFocusNode.unfocus();

    if (!_formKey.currentState!.validate()) {
      if (!_isFormFocused) _onFocusChange();
      return;
    }

    setState(() {
      _isLoading = true;
    });

    try {
      UserCredential userCredential = await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: emailController.text.trim(),
        password: passwordController.text.trim(),
      );

      if (mounted && userCredential.user != null) {
        //  Save email to SharedPreferences
        SharedPreferences prefs = await SharedPreferences.getInstance();
        await prefs.setString('user_email', emailController.text.trim());

        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Login Successful!'), backgroundColor: Colors.green),
        );
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const BottomNavbarScreen()),
        );
      }
    } on FirebaseAuthException catch (e) {
      // ... your existing error handling ...
    } catch (e) {
      // ... your existing error handling ...
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }


  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;

    // Define initial and animated positions for the form container
    // These values might need fine-tuning
    final double initialFormTop = screenHeight * 0.38; // Adjust as per your layout
    final double animatedFormTop = screenHeight * 0.14; // How much it slides up

    return Scaffold(
      backgroundColor: const Color(0xFF1F3441),
      body: GestureDetector(
        onTap: () {
          FocusScope.of(context).unfocus();
          if (_isFormFocused && emailController.text.isEmpty && passwordController.text.isEmpty) {
            _animationController.reverse();
            setState(() {
              _isFormFocused = false;
            });
          }
        },
        child: Stack(
          children: [
            // --- Title and Welcome Text (Animated) ---
            AnimatedPositioned(
              duration: _animationController.duration!,
              curve: Curves.easeInOut,
              top: _isFormFocused ? _titleOffsetY : 50, // Animate 'top' property
              left: 20,
              child: FadeTransition(
                opacity: _fadeAnimationTitle,
                child: SlideTransition( // You can also use just AnimatedOpacity or just SlideTransition
                  position: _slideAnimationTitle, // This might be redundant if AnimatedPositioned handles slide well
                  child: RichText(
                      text: const TextSpan(
                          text: 'L',
                          style: TextStyle(fontSize: 120, fontWeight: FontWeight.w200, color: Colors.white),
                          children: [
                            TextSpan(text: 'ogin', style: TextStyle(fontSize: 70, fontWeight: FontWeight.w200, color: Colors.white))
                          ])),
                ),
              ),
            ),
            AnimatedPositioned(
              duration: _animationController.duration!,
              curve: Curves.easeInOut,
              top: _isFormFocused ? _titleOffsetY + 130 : 180, // Adjust offset relative to title
              left: 28,
              child: FadeTransition(
                opacity: _fadeAnimationTitle, // Use the same fade for welcome text
                child: const Text(
                  'WELCOME TO YOUR OWN\nBOOK SHELF!',
                  style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w300,
                      fontSize: 17,
                      fontFamily: 'RobotoCondensed'),
                  textAlign: TextAlign.start,
                ),
              ),
            ),

            // --- Background Image and Form Container (Animated) ---
            // This container will hold both the image and the Card form
            // It will slide up when a field is focused.
            AnimatedPositioned(
              duration:  _isFormFocused ? Duration(milliseconds: 200) : Duration(milliseconds: 400),
              curve: Curves.easeInOut,
              top: _isFormFocused ? screenHeight * 0.30 : screenHeight * 0.35,
              left: 0,
              right: 0,
              child: Container(
                // Add a Container with a fixed height to prevent the form from getting cut off
                height: screenHeight * 0.7,
                child: Stack(
                  children: [
                    // Background Image
                    Positioned.fill(
                      child: ClipRRect(
                        borderRadius: const BorderRadius.vertical(top: Radius.circular(80)),
                        child: Image.asset(
                          'assets/images/stakeimg1.jpg',
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),


                    // Form Card (Positioned within the animated container)
                    Positioned(
                      top: 40,
                      right: 40,
                      left: 30,
                      bottom: 350,
                      child: Card(
                        color: Colors.white.withOpacity(0.9), // Example: Card with a slightly visible background
                        elevation: 0.5,
                        shape: RoundedRectangleBorder(
                          borderRadius: const BorderRadius.vertical(
                              top: Radius.circular(12), bottom: Radius.circular(12)),
                        ),
                        clipBehavior: Clip.antiAlias, // Good practice for rounded corners
                        child: Opacity(
                          opacity: 0.9, // Make the image 80% opaque (20% transparent)
                          child: Image.asset(
                            'assets/images/stakeimg1.jpg',
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 30.0),
                    ),



                    Positioned(
                      top: 30,
                      right: 30,
                      left: 30,
                      bottom: 10, // Adjusted to give some space at the bottom
                      child: Card(
                        color: Colors.transparent,
                        elevation: 0.0,
                        child: Padding(
                          padding: const EdgeInsets.all(20.0),

                          child: Form(
                            key: _formKey,
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                TextFormField(
                                  controller: emailController,
                                  focusNode: _emailFocusNode, // Assign FocusNode
                                  style: const TextStyle(color: Color(0xFF1F3441)),
                                  // ... (rest of your TextFormField for email)
                                  decoration: InputDecoration(
                                    labelText: 'Email',
                                    labelStyle: const TextStyle(color: Color(0xFF1F3441)),
                                    hintText: 'your.email@example.com',
                                    hintStyle: TextStyle(color: const Color(0xFF1F3441).withOpacity(0.7)),
                                    prefixIcon: const Icon(CupertinoIcons.mail, color: Color(0xFF1F3441)),
                                    filled: true,
                                    fillColor: Colors.transparent,
                                    border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(8.0),
                                      borderSide: BorderSide.none,
                                    ),
                                    focusedBorder: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(8.0),
                                      borderSide: const BorderSide(color: Color(0xFF1F3441), width: 1.5),
                                    ),
                                    errorBorder: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(8.0),
                                      borderSide: const BorderSide(color: Colors.red, width: 1),
                                    ),
                                    focusedErrorBorder: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(8.0),
                                      borderSide: const BorderSide(color: Colors.red, width: 2),
                                    ),
                                    errorStyle: const TextStyle(color: Colors.redAccent, fontSize: 12),
                                  ),
                                  validator: (value) {
                                    if (value == null || value.trim().isEmpty) {
                                      return 'Please enter your email';
                                    }
                                    final emailRegex = RegExp(r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+/=?^_`{|}~-]+@[a-zA-Z0-9]+\.[a-zA-Z]+");
                                    if (!emailRegex.hasMatch(value.trim())) {
                                      return 'Please enter a valid email address';
                                    }
                                    return null;
                                  },
                                ),
                                Divider(thickness: 1,height: 20,color: Colors.black,indent: 0,endIndent: 0,),
                                const SizedBox(height: 0),
                                TextFormField(
                                  controller: passwordController,
                                  focusNode: _passwordFocusNode, // Assign FocusNode
                                  style: const TextStyle(color: Color(0xFF1F3441)),
                                  // ... (rest of your TextFormField for password)
                                  obscureText: true,
                                  decoration: InputDecoration(
                                    labelText: 'Password',
                                    labelStyle: const TextStyle(color: Color(0xFF1F3441)),
                                    hintText: 'Enter your password',
                                    hintStyle: TextStyle(color: const Color(0xFF1F3441).withOpacity(0.7)),
                                    prefixIcon: const Icon(Icons.lock, color: Color(0xFF1F3441)),
                                    filled: true,
                                    fillColor: Colors.transparent,
                                    border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(8.0),
                                      borderSide: BorderSide.none,
                                    ),
                                    focusedBorder: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(8.0),
                                      borderSide: const BorderSide(color: Color(0xFF1F3441), width: 1.5),
                                    ),
                                    errorBorder: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(8.0),
                                      borderSide: const BorderSide(color: Colors.red, width: 1),
                                    ),
                                    focusedErrorBorder: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(8.0),
                                      borderSide: const BorderSide(color: Colors.red, width: 2),
                                    ),
                                    errorStyle: const TextStyle(color: Colors.redAccent, fontSize: 12),
                                  ),
                                  validator: (value) {
                                    if (value == null || value.isEmpty) {
                                      return 'Please enter your password';
                                    }
                                    return null;
                                  },
                                ),
                                // ... (rest of your form elements: Forgot Password, Login Button, Sign Up, Google)
                                Padding(
                                  padding: const EdgeInsets.only(top: 0.0, bottom: 0.0),
                                  child: Align(
                                    alignment: Alignment.centerRight,
                                    child: TextButton(
                                      onPressed: () { /* Forgot Password */ },
                                      child: const Text('Forgot Password?', style: TextStyle(color: Color(0xFF1F3441), fontWeight: FontWeight.w700, fontSize: 14)),
                                    ),
                                  ),
                                ),
                                _isLoading
                                    ? const CircularProgressIndicator(valueColor: AlwaysStoppedAnimation<Color>(Color(0xFF1F3441)))
                                    : ElevatedButton(
                                  onPressed: _loginUser,
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: const Color(0xFF1F3441),
                                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                                    padding: const EdgeInsets.symmetric(horizontal: 80, vertical: 15),
                                    minimumSize: const Size(double.infinity, 50),
                                  ),
                                  child: const Text('Login', style: TextStyle(color: Colors.white, fontSize: 17)),
                                ),
                                const SizedBox(height: 5),
                                TextButton(
                                  onPressed: _isLoading ? null : () {
                                    Navigator.pushReplacement(
                                      context,
                                      MaterialPageRoute(builder: (context) => const RegisterPage()),
                                    );
                                  },
                                  child: const Text('New Reader? Sign Up', style: TextStyle(color: Color(0xFF1F3441), decoration: TextDecoration.underline, decorationColor: Color(0xFF1F3441), fontWeight: FontWeight.w500)),
                                ),
                                const SizedBox(height: 10),
                                Row(
                                  children: <Widget>[
                                    Expanded(child: Divider(color: Colors.grey[400])),
                                    Padding(
                                      padding: const EdgeInsets.symmetric(horizontal: 8.0),
                                      child: Text("Or sign in with", style: TextStyle(color: Colors.grey[600])),
                                    ),
                                    Expanded(child: Divider(color: Colors.grey[400])),
                                  ],
                                ),
                                const SizedBox(height: 8),
                                InkWell(
                                  onTap: () { /* Google Sign In */ },
                                  borderRadius: BorderRadius.circular(30),
                                  child: CircleAvatar(
                                    radius: 25,
                                    backgroundColor: Colors.white,
                                    child: Container(
                                      decoration: BoxDecoration(
                                        shape: BoxShape.circle,
                                        border: Border.all(color: Colors.grey.shade300, width: 1),
                                      ),
                                      alignment: Alignment.center,
                                      child: const Text('G', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 24, color: Color(0xFF1F3441))),
                                    ),
                                  ),
                                ),
                                const SizedBox(height: 5),
                                Image.asset(
                                  'assets/images/bookshelf-removebg.png',
                                  height: 70,
                                ),
                                // Ensure content doesn't get cut off
                              ],
                            ),
                          ),
                        ),
                      ),
                    )
                  ],
                ),
              ),
              // --- Bottom Logo (Static or slightly animated if desired) ---
              // Positioned(
              //   height: 70,
              //   bottom: _isFormFocused ? -100 : 30, // Also move it off-screen or hide
              //   right: 80,
              //   left: 80,
              //   child: AnimatedOpacity(
              //     opacity: _isFormFocused ? 0.0 : 1.0,
              //     duration: _animationController.duration!,
              //     child: Image.asset(
              //       'assets/images/WhatsApp_Image_2025-Photoroom.png',
              //       fit: BoxFit.contain,
              //     ),
              //   ),
              // ),
            )

          ],
        ),
      ),

    );
  }
}