import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:untitled/login_page.dart';
import 'package:firebase_auth/firebase_auth.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> with SingleTickerProviderStateMixin {
  late TextEditingController emailController;
  late TextEditingController passwordController;
  late TextEditingController nameController;

  final _formKey = GlobalKey<FormState>();
  bool _isLoading = false;

  // --- Animation and Focus ---
  late AnimationController _animationController;
  late Animation<Offset> _slideAnimationTitle;
  late Animation<Offset> _slideAnimationForm;
  late Animation<double> _fadeAnimationTitle;


  final FocusNode _emailFocusNode = FocusNode();
  final FocusNode _passwordFocusNode = FocusNode();
  final FocusNode _nameFocusNode = FocusNode();
  bool _isFormFocused = false;

  final double _titleOffsetY = -160.0; // Move title up by 150 pixels
  final double _formAndImageOffsetY = -200.0; // Move form and background image up

  @override
  void initState() {
    super.initState();
    emailController = TextEditingController();
    passwordController = TextEditingController();
    nameController = TextEditingController();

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
    _nameFocusNode.addListener(_onFocusChange);
  }

  void _onFocusChange() {
    final bool currentlyFocused = _emailFocusNode.hasFocus || _passwordFocusNode.hasFocus || _nameFocusNode.hasFocus;
    if (currentlyFocused && !_isFormFocused) {
      _animationController.forward();
      setState(() {
        _isFormFocused = true;
      });
    } else if (!currentlyFocused && _isFormFocused) {
      // Optional: Reverse animation when fields lose focus AND are empty
      // For now, let's keep it simple: once focused, it stays up until manual reset or page change.
      // If you want it to come back down when both fields are empty and unfocused:
      if (emailController.text.isEmpty && passwordController.text.isEmpty && nameController.text.isEmpty) {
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
    nameController.dispose();
    _animationController.dispose();
    _emailFocusNode.removeListener(_onFocusChange);
    _passwordFocusNode.removeListener(_onFocusChange);
    _nameFocusNode.removeListener(_onFocusChange);
    _emailFocusNode.dispose();
    _passwordFocusNode.dispose();
    _nameFocusNode.dispose();
    super.dispose();
  }

  // --- REGISTRATION LOGIC ---
  Future<void> _registerUser() async {
    _emailFocusNode.unfocus();
    _passwordFocusNode.unfocus();
    _nameFocusNode.unfocus();

    if (!_formKey.currentState!.validate()) {
      if (!_isFormFocused) _onFocusChange();
      return;
    }
//rest of registration logic
    setState(() {
      _isLoading = true;
    });

    try {
      UserCredential userCredential =
      await FirebaseAuth.instance.createUserWithEmailAndPassword(
        email: emailController.text.trim(),
        password: passwordController.text.trim(),
      );

      User? user = userCredential.user;

      if (user != null) {
        await user.updateDisplayName(nameController.text.trim());
        await user.reload();

        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
                content: Text('Registration successful! Please log in.'),
                backgroundColor: Colors.green),
          );
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => const Login_page()),
          );
        }
      }
    } on FirebaseAuthException catch (e) {
      String message;
      if (e.code == 'weak-password') {
        message = 'The password provided is too weak.';
      } else if (e.code == 'email-already-in-use') {
        message = 'An account already exists for that email.';
      } else if (e.code == 'invalid-email') {
        message = 'The email address is not valid.';
      } else {
        message = 'Registration failed: ${e.message}';
      }
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(message), backgroundColor: Colors.red),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
              content: Text('An unexpected error occurred: $e'),
              backgroundColor: Colors.red),
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }
  // --- END OF REGISTRATION LOGIC ---

  @override
  Widget build(BuildContext context) {
    // Get screen dimensions for responsive positioning if needed
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;

    // Define initial and animated positions for the form container
    // These values might need fine-tuning
    final double initialFormTop = screenHeight * 0.20; // Adjust as per your layout
    final double animatedFormTop = screenHeight * 0.40; // How much it slides up


    return Scaffold(
        backgroundColor: const Color(0xFF1F3441),
        body: GestureDetector(
            onTap: () {
              FocusScope.of(context).unfocus();
              if (_isFormFocused && emailController.text.isEmpty && passwordController.text.isEmpty && nameController.text.isEmpty) {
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
                          text: const TextSpan(text: 'R', style: TextStyle(fontSize: 120, fontWeight: FontWeight.w200, color: Colors.white),
                              children: [
                                TextSpan(text: 'egister', style: TextStyle(fontSize: 70, fontWeight: FontWeight.w200, color: Colors.white)),
                              ]
                          )
                      ),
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
                // AnimatedPositioned(
                //   duration: _animationController.duration!,
                //   curve: Curves.easeInOut,
                //   top: _isFormFocused ? animatedFormTop : initialFormTop, // Animate 'top' property
                //   left: 0,
                //   right: 0,
                //   // height: screenHeight - animatedFormTop, // Take remaining height
                //   bottom: _isFormFocused ? - (screenHeight - (screenHeight * 0.85)) : 0, // Ensure it covers bottom or adjusts
                //   child: Stack(
                //     children: [
                //       // Background Image
                //       Positioned.fill( // Make image fill this animated container
                //         child: ClipRRect(
                //           borderRadius: const BorderRadius.vertical(top: Radius.circular(80)),
                //           child: Image.asset(
                //             'assets/images/stakeimg1.jpg',
                //             fit: BoxFit.cover,
                //           ),
                //         ),
                //       ),
          AnimatedPositioned(
            duration:  _isFormFocused ? Duration(milliseconds: 200) : Duration(milliseconds: 400),
            curve: Curves.easeInBack,
            top: _isFormFocused ? screenHeight * 0.30 : screenHeight * 0.32,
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
                        // These positions are now relative to the parent AnimatedPositioned container
                        top: 40, // Initial gap from the top of the curved image
                        right: 30,
                        left: 30,
                        bottom: 300,
                      // Padding(padding: const EdgeInsets.all(20),

                        child: Card(
                          elevation: 9.0,
                          child: ClipRRect(
                            borderRadius: const BorderRadius.vertical(
                                top: Radius.circular(12), bottom: Radius.circular(12)),
                            child: Image.asset(
                                'assets/images/stakeimg1.jpg',
                                fit: BoxFit.cover),
                          ),
                        ),
                      ),
                      // Padding(
                      //   padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 30.0),
                      // ),


                      // --- Form Section ---
                      // Positioned(

                        // top: 40,
                        // right: 45,
                        // left: 45,
                        // bottom: 150,
                        Padding(
                          padding: const EdgeInsets.only(top: 20,right: 20,left: 20),
                        child: Card(
                          color: Colors.transparent,
                          elevation: 0,
                          child:Padding(
                            padding: const EdgeInsets.all(20),
                          child:Form(
                          key: _formKey,
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              TextFormField(
                                controller: nameController,
                                focusNode: _nameFocusNode, // Assign FocusNode
                                style: const TextStyle(color: Color(0xFF1F3441)),
                                // keyboardType: TextInputType.name,
                                decoration:  InputDecoration(
                                  label: Text('Name'),
                                  labelStyle: TextStyle(color: Color(0xFF1F3441)),
                                  hintText: 'Please enter your name',
                                  hintStyle: TextStyle(color: const Color(0xFF1F3441).withOpacity(0.7)),
                                  prefixIcon: const Icon(CupertinoIcons.person, color: Color(0xFF1F3441)),
                                  // suffixIconColor: Color(0xFF1F3441),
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
                                    return 'Please enter your name';
                                  }
                                  if (value.trim().length < 2) {
                                    return 'Name must be at least 2 characters';
                                  }
                                  return null;
                                },
                              ),
                              const Divider(color: Colors.black, thickness: 1),
                              TextFormField(
                                controller: emailController,
                                focusNode: _emailFocusNode, // Assign FocusNode
                                style: const TextStyle(color: Color(0xFF1F3441)),
                                keyboardType: TextInputType.emailAddress,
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
                                  // Basic email validation regex
                                  final emailRegex = RegExp(r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+/=?^_`{|}~-]+@[a-zA-Z0-9]+\.[a-zA-Z]+");
                                  if (!emailRegex.hasMatch(value.trim())) {
                                    return 'Please enter a valid email address';
                                  }
                                  return null;
                                },
                              ),
                              const Divider(color: Colors.black, thickness: 1),
                              TextFormField(
                                controller: passwordController,
                                focusNode: _passwordFocusNode, // Assign FocusNode
                                style: const TextStyle(color: Color(0xFF1F3441)),
                                keyboardType: TextInputType.visiblePassword,
                                obscureText: true,
                                decoration: InputDecoration(
                                  label: Text('Password'),
                                  labelStyle: TextStyle(color: Color(0xFF1F3441)),
                                  hintText: 'Enter your password',
                                  hintStyle: TextStyle(color: Color(0xFF1F3441)),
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
                              const SizedBox(height: 40),
                              _isLoading
                                  ? const CircularProgressIndicator(valueColor: AlwaysStoppedAnimation<Color>(Color(0xFF1F3441)))
                                  : ElevatedButton(
                                onPressed: _registerUser,
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: const Color(0xFF1F3441),
                                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                                  padding: const EdgeInsets.symmetric(horizontal: 100, vertical: 15),
                                  minimumSize: const Size(double.infinity, 50),
                                ),
                                child: const Text('Register',style: TextStyle(color: Colors.white, fontSize: 17)),
                              ),
                              const SizedBox(height: 10),
                              TextButton(
                                onPressed: _isLoading ? null : () {
                                  Navigator.pushReplacement(
                                    context,
                                    MaterialPageRoute(
                                        builder: (context) => const Login_page()),
                                  );
                                },
                                child: const Text('Already a reader? Sign in',style: TextStyle(color: Color(0xFF1F3441), decoration: TextDecoration.underline, decorationColor: Color(0xFF1F3441), fontWeight: FontWeight.w500)),
                              ),
                              const SizedBox(height: 20),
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
                              const SizedBox(height: 20),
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
                              const SizedBox(height: 0),
                              // Image.asset(
                              //   'assets/images/bookshelf-removebg.png',
                              //   height: 45,
                              // ),// Ensure content doesn't get cut off
                            ],
                          ),
                        ),
                      ),
    )
                        )
                    ],
                  ),
                ),
          )
              ],
            ),
            ),
        );
    }
}