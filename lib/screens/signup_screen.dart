import 'package:flutter/material.dart';
import 'package:flutter_application_1/screens/login_screen.dart';

class SignupPage extends StatefulWidget {
  const SignupPage({super.key});

  @override
  State<SignupPage> createState() => _SignupPageState();
}

class _SignupPageState extends State<SignupPage> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  // Controllers for all text fields
  final TextEditingController _firstNameController = TextEditingController();
  final TextEditingController _lastNameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _studentNoController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController = TextEditingController();

  bool _isPasswordVisible = false;
  bool _isConfirmPasswordVisible = false;

  bool _agreedToTerms = false;

  String? _selectedDepartment;
  String? _selectedCourse; 

  final List<String> _departmentsList = [
    'SCMCS (School of Communication, Multimedia, and Computer Studies)',
    'SASE (School of Accountancy, Science, And Education)',
    'SIHTM (School of International Hospitality, Tourism, And Management)',
    'SNAHS (School of Nursing and Allied Health Studies)',
    'SMLS (School of Medical Laboratory Sciences)',
  ];

  final Map<String, List<String>> _coursesMap = {
    'SCMCS (School of Communication, Multimedia, and Computer Studies)': [
      'BS Information Technology', 
      'BS Multimedia Arts',
      'BS Communication'
    ],
    'SASE (School of Accountancy, Science, And Education)': [
      'BS Accounting Information System', 
      'BS Accountancy',
      'BS Psychology',
      'BS Education'
    ],
    'SIHTM (School of International Hospitality, Tourism, And Management)': [
      'BS Tourism', 
      'BS Hospitality Management',
      'BS Business Administration'
    ],
    'SNAHS (School of Nursing and Allied Health Studies)': [
      'BS Radiologic Technology', 
      'BS Physical Therapy',
      'BS Nursing'
    ],
    'SMLS (School of Medical Laboratory Sciences)': [
      'BS Biology', 
      'BS Pharmacy',
      'BS Medical Laboratory Science'
    ],
  };


  @override
  void dispose() {
    _firstNameController.dispose();
    _lastNameController.dispose();
    _emailController.dispose();
    _studentNoController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  void _handleSignUp() {
    if (_formKey.currentState!.validate()) {
      print('Sign Up successful! Data collected:');
      print('First Name: ${_firstNameController.text}');
      print('Email: ${_emailController.text}');
      print('Department: $_selectedDepartment'); 
      print('Course: $_selectedCourse'); 
      
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Sign Up successful! (functionality pending)')),
      );
    } else {
       ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please correct the errors and agree to the terms.')),
      );
    }
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String labelText,
    required IconData icon,
    bool isPassword = false,
    bool isConfirmPassword = false,
    TextInputType keyboardType = TextInputType.text,
  }) {
    bool isVisible = isPassword ? _isPasswordVisible : (isConfirmPassword ? _isConfirmPasswordVisible : true);
    IconData visibilityIcon = isVisible ? Icons.visibility : Icons.visibility_off;

    return Padding(
      padding: const EdgeInsets.only(bottom: 16.0),
      child: TextFormField(
        controller: controller,
        obscureText: isPassword || isConfirmPassword ? !isVisible : false,
        keyboardType: keyboardType,
        decoration: InputDecoration(
          labelText: labelText,
          prefixIcon: Icon(icon),
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
          suffixIcon: isPassword || isConfirmPassword
              ? IconButton(
                  icon: Icon(visibilityIcon),
                  onPressed: () {
                    setState(() {
                      if (isPassword) {
                        _isPasswordVisible = !_isPasswordVisible;
                      } else if (isConfirmPassword) {
                        _isConfirmPasswordVisible = !_isConfirmPasswordVisible;
                      }
                    });
                  },
                )
              : null,
        ),
        validator: (value) {
          if (value == null || value.isEmpty) {
            return 'This field is required';
          }
          if (isConfirmPassword) {
            if (value != _passwordController.text) {
              return 'Passwords do not match';
            }
          }
          if (isPassword && value.length < 6) {
             return 'Password must be at least 6 characters';
          }
          if (labelText == 'Email' && !RegExp(r'^[^@]+@[^@]+\.[^@]+').hasMatch(value)) {
             return 'Please enter a valid email address';
          }
          return null;
        },
      ),
    );
  }

  Widget _buildDepartmentDropdown() {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16.0),
      child: DropdownButtonFormField<String>(
        decoration: InputDecoration(
          labelText: 'Department',
          prefixIcon: const Icon(Icons.apartment_outlined),
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
          errorMaxLines: 2,
        ),
        value: _selectedDepartment,
        hint: const Text('Select your Department'),
        isExpanded: true,
        items: _departmentsList.map((String value) {
          return DropdownMenuItem<String>(
            value: value,
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 3.0),
              child: Text(value),
            ),
          );
        }).toList(),
        onChanged: (String? newValue) {
          setState(() {
            _selectedDepartment = newValue;
            _selectedCourse = null; 
          });
        },
        validator: (value) {
          if (value == null || value.isEmpty) {
            return 'Please select your Department';
          }
          return null;
        },
      ),
    );
  }

  Widget _buildCourseDropdown() {
    final List<String> availableCourses = _selectedDepartment != null && _coursesMap.containsKey(_selectedDepartment)
        ? _coursesMap[_selectedDepartment]!
        : [];
    
    // Reset selected course if it's no longer available for the selected department
    if (!availableCourses.contains(_selectedCourse)) {
      _selectedCourse = null;
    }

    return Padding(
      padding: const EdgeInsets.only(bottom: 16.0),
      child: DropdownButtonFormField<String>(
        decoration: InputDecoration(
          labelText: 'Course',
          prefixIcon: const Icon(Icons.school_outlined),
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
          errorMaxLines: 2,
        ),
        value: _selectedCourse,
        hint: Text(_selectedDepartment == null ? 'Select a Department first' : 'Select your Course'),
        isExpanded: true,
        items: availableCourses.map((String value) {
          return DropdownMenuItem<String>(
            value: value,
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 1.0),
              child: Text(value),
            ),
          );
        }).toList(),
        onChanged: _selectedDepartment == null
            ? null 
            : (String? newValue) {
                setState(() {
                  _selectedCourse = newValue;
                });
              },
        validator: (value) {
          if (value == null || value.isEmpty) {
            return 'Please select your Course';
          }
          return null;
        },
      ),
    );
  }

  void _showTermsDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Terms and Conditions'),
          content: const SingleChildScrollView(
            child: Text(
              'By clicking "Sign Up", you agree to the following terms: 1. Your data may be used for educational purposes. 2. You will keep your password secure. 3. Abuse of the system will result in account termination. This is placeholder text and should be replaced with actual legal terms.',
              style: TextStyle(fontSize: 14),
            ),
          ),
          actions: <Widget>[
            TextButton(
              child: const Text('Close'),
              onPressed: () {
                Navigator.of(context).pop();
              },
            ),
          ],
        );
      },
    );
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Create Account'),
        backgroundColor: const Color.fromARGB(255, 46, 192, 102),
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView( 
        child: Center( 
          child: ConstrainedBox(
            constraints: const BoxConstraints(
              maxWidth: 500, 
            ),
            child: Padding(
              padding: const EdgeInsets.all(32.0), 
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: <Widget>[
                    Image.asset(
                      'assets/sdca_banner.png', 
                      height: 100,      
                      
                    ),
                    const SizedBox(height: 10),
                    Text(
                      'Enter your details to create a new student profile.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.grey[600],
                      ),
                    ),
                    const SizedBox(height: 20),
                    
                    _buildTextField(
                            controller: _firstNameController,
                            labelText: 'First Name',
                            icon: Icons.badge_outlined,
                          ),  
                    _buildTextField(
                             controller: _lastNameController,
                            labelText: 'Last Name',
                            icon: Icons.badge,
                          ),
                    _buildTextField(
                      controller: _emailController,
                      labelText: 'Email',
                      icon: Icons.email_outlined,
                      keyboardType: TextInputType.emailAddress,
                    ),

                    _buildTextField(
                      controller: _studentNoController,
                      labelText: 'Student No.',
                      icon: Icons.tag,
                      keyboardType: TextInputType.number,
                    ),
                    
                    _buildDepartmentDropdown(),

                    _buildCourseDropdown(),

                    _buildTextField(
                      controller: _passwordController,
                      labelText: 'Password',
                      icon: Icons.lock_outline,
                      isPassword: true,
                    ),

                    _buildTextField(
                      controller: _confirmPasswordController,
                      labelText: 'Confirm Password',
                      icon: Icons.lock_reset,
                      isConfirmPassword: true,
                    ),

                    const SizedBox(height: 10),

                    FormField<bool>(
                      initialValue: _agreedToTerms,
                      validator: (value) {
                        if (value != true) {
                          return 'You must agree to the terms to sign up.';
                        }
                        return null;
                      },
                      builder: (state) {
                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: <Widget>[
                                Checkbox(
                                  value: _agreedToTerms,
                                  onChanged: (bool? newValue) {
                                    setState(() {
                                      _agreedToTerms = newValue ?? false;
                                      state.didChange(newValue); 
                                    });
                                  },
                                  activeColor: const Color.fromARGB(255, 46, 192, 102),
                                ),
                                Flexible(
                                  child: GestureDetector(
                                    onTap: () {
                                      setState(() {
                                        _agreedToTerms = !_agreedToTerms;
                                        state.didChange(_agreedToTerms);
                                      });
                                    },
                                    child: Row(
                                      children: [
                                        const Text('I agree to the ', style: TextStyle(fontSize: 14)),
                                        TextButton(
                                          onPressed: () => _showTermsDialog(context),
                                          style: TextButton.styleFrom(padding: EdgeInsets.zero, minimumSize: Size.zero),
                                          child: const Text(
                                            'Terms and Conditions',
                                            style: TextStyle(
                                              fontSize: 14,
                                              fontWeight: FontWeight.bold,
                                              color: Color.fromARGB(255, 47, 0, 255),
                                              decoration: TextDecoration.underline,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            if (state.errorText != null)
                              Padding(
                                padding: const EdgeInsets.only(left: 12.0),
                                child: Text(
                                  state.errorText!,
                                  style: const TextStyle(color: Colors.red, fontSize: 12),
                                ),
                              ),
                          ],
                        );
                      },
                    ),

                    const SizedBox(height: 10),

                    ElevatedButton(
                      onPressed: _handleSignUp,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color.fromARGB(255, 46, 192, 102),
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 15),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: const Text(
                        'Sign Up',
                        style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                    ),

                    const SizedBox(height: 20),

                    // ----or---- 
                    Row(
                      children: <Widget>[
                        const Expanded(child: Divider()),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 10.0),
                          child: Text(
                            'or',
                            style: TextStyle(color: Colors.grey[600]),
                          ),
                        ),
                        const Expanded(child: Divider()),
                      ],
                    ),
                    const SizedBox(height: 10),

                    TextButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const LoginPage()),
                      );
                    },
                    child: const Text("Already have an account? Login", style: TextStyle(color: Color.fromARGB(255, 0, 0, 0))),
                  ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
