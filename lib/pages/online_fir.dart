import 'dart:ui';

import 'package:flutter/material.dart';

class OnlineFir extends StatefulWidget {
  const OnlineFir({super.key});

  @override
  State<OnlineFir> createState() => _OnlineFirState();
}

class _OnlineFirState extends State<OnlineFir> {
  final _formKey = GlobalKey<FormState>();

  String? selectedValue;

  final TextEditingController nameController = TextEditingController();
  final TextEditingController aadhaarController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController pincodeController = TextEditingController();

  final List<String> items = [
    'Abuse',
    'Torture',
    'Harassment',
    'Domestic Violence',
    'Cyber Crime',
    'Stalking',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:Colors.pink,
      extendBodyBehindAppBar: true,
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color(0xffee0979),
              Color(0xffff6a00),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),

        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [

                /// Header
                const SizedBox(height: 20),

                const Text(
                  "Online FIR",
                  style: TextStyle(
                    fontSize: 36,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                    letterSpacing: 1,
                  ),
                ),

                const SizedBox(height: 8),

                const Text(
                  "Register Your Complaint Securely",
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 16,
                  ),
                ),

                const SizedBox(height: 30),

                /// Glass Card
                _buildGlassCard(),

              ],
            ),
          ),
        ),
      ),
    );
  }

  /// Glass Card UI
  Widget _buildGlassCard() {
    return ClipRRect(
      borderRadius: BorderRadius.circular(25),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15),

        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.all(22),

          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.15),
            borderRadius: BorderRadius.circular(25),
            border: Border.all(
              color: Colors.white.withOpacity(0.3),
            ),
          ),

          child: Form(
            key: _formKey,

            child: Column(
              children: [

                /// Name
                _buildField(
                  controller: nameController,
                  label: "Full Name",
                  icon: Icons.person,
                ),

                /// Aadhaar
                _buildField(
                  controller: aadhaarController,
                  label: "Aadhaar Number",
                  icon: Icons.credit_card,
                  keyboard: TextInputType.number,
                ),

                /// Phone
                _buildField(
                  controller: phoneController,
                  label: "Phone Number",
                  icon: Icons.phone,
                  keyboard: TextInputType.phone,
                ),

                /// Pincode
                _buildField(
                  controller: pincodeController,
                  label: "Pincode",
                  icon: Icons.location_on,
                  keyboard: TextInputType.number,
                ),

                /// Dropdown
                _buildDropdown(),

                const SizedBox(height: 30),

                /// Submit Button
                _buildSubmitButton(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  /// Input Field
  Widget _buildField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    TextInputType keyboard = TextInputType.text,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 18),

      child: TextFormField(
        controller: controller,
        keyboardType: keyboard,
        style: const TextStyle(color: Colors.white),

        decoration: InputDecoration(
          prefixIcon: Icon(icon, color: Colors.white70),

          labelText: label,
          labelStyle: const TextStyle(color: Colors.white70),

          filled: true,
          fillColor: Colors.white.withOpacity(0.1),

          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15),
            borderSide: BorderSide.none,
          ),

          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15),
            borderSide: const BorderSide(color: Colors.white),
          ),

          errorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15),
            borderSide: const BorderSide(color: Colors.redAccent),
          ),
        ),

        validator: (value) {
          if (value == null || value.isEmpty) {
            return "Please enter $label";
          }
          return null;
        },
      ),
    );
  }

  /// Dropdown
  Widget _buildDropdown() {
    return Padding(
      padding: const EdgeInsets.only(bottom: 18),

      child: DropdownButtonFormField<String>(
        value: selectedValue,

        style: const TextStyle(color: Colors.white),

        dropdownColor: Colors.black87,

        decoration: InputDecoration(
          prefixIcon: const Icon(Icons.report, color: Colors.white70),

          labelText: "Select Complaint Type",
          labelStyle: const TextStyle(color: Colors.white70),

          filled: true,
          fillColor: Colors.white.withOpacity(0.1),

          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15),
            borderSide: BorderSide.none,
          ),
        ),

        items: items
            .map(
              (e) => DropdownMenuItem(
                value: e,
                child: Text(e),
              ),
            )
            .toList(),

        onChanged: (value) {
          setState(() {
            selectedValue = value;
          });
        },

        validator: (value) {
          if (value == null) {
            return "Please select a complaint";
          }
          return null;
        },
      ),
    );
  }

  /// Submit Button
  Widget _buildSubmitButton() {
    return SizedBox(
      width: double.infinity,
      height: 55,

      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.white,
          foregroundColor: Colors.pinkAccent,

          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),

          elevation: 8,
        ),

        onPressed: () {
          if (_formKey.currentState!.validate()) {
            _submitForm();
          }
        },

        child: const Text(
          "Submit FIR",
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            letterSpacing: 1,
          ),
        ),
      ),
    );
  }

  /// Submit Logic
  void _submitForm() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("FIR Submitted Successfully"),
        backgroundColor: Colors.green,
      ),
    );

    nameController.clear();
    aadhaarController.clear();
    phoneController.clear();
    pincodeController.clear();

    setState(() {
      selectedValue = null;
    });
  }
}
