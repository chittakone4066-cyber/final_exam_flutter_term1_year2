import 'package:aj_song/models/restaurant.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:form_field_validator/form_field_validator.dart'
    hide FormFieldValidator;

class AddScreen extends StatefulWidget {
  const AddScreen({super.key});

  @override
  State<AddScreen> createState() => _AddScreenState();
}

class _AddScreenState extends State<AddScreen> {
  final CollectionReference restaurantCollection = FirebaseFirestore.instance
      .collection('restaurants');

  final _formKey = GlobalKey<FormState>();
  String _name = '';
  String _address = '';
  String _tel = '';

  final Color _primaryColor = Colors.deepPurple.shade700;
  final BorderRadius _borderRadius = BorderRadius.circular(12.0);

  Future<void> _saveRestaurant() async {
    if (_formKey.currentState!.validate()) {
      _formKey.currentState!.save();
      final newRestaurant = Restaurant(
        address: _address,
        id: '',
        name: _name,
        tel: _tel,
      );
      try {
        await restaurantCollection.add(newRestaurant.toMap());
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              'ບັນທຶກຂໍ້ມູນສຳເລັດ!',
              style: TextStyle(color: Colors.white),
            ),
          ),
        );
      } catch (e) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              'ເກີດຂໍ້ຜິດພາດໃນການບັນທຶກ: $e',
              style: TextStyle(color: Colors.white),
            ),
          ),
        );
      }
    }
  }

  Widget _buildTextField({
    required String labelText,
    required String hintText,
    required FormFieldSetter<String> onSaved,
    required FormFieldValidator<String> validator,
    TextInputType keyboardType = TextInputType.text,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(height: 16),
        Text(
          labelText,
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 16,
            color: Colors.black87,
          ),
        ),
        SizedBox(height: 8),
        TextFormField(
          keyboardType: keyboardType,
          decoration: InputDecoration(
            hintText: hintText,
            contentPadding: EdgeInsets.symmetric(
              vertical: 10.0,
              horizontal: 10.0,
            ),
            fillColor: Colors.grey.shade50,
            filled: true,
            border: OutlineInputBorder(
              borderRadius: _borderRadius,
              borderSide: BorderSide(color: Colors.grey.shade300),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: _borderRadius,
              borderSide: BorderSide(color: Colors.grey.shade300, width: 1.0),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: _borderRadius,
              borderSide: BorderSide(color: _primaryColor, width: 2.5),
            ),
            errorBorder: OutlineInputBorder(
              borderRadius: _borderRadius,
              borderSide: BorderSide(color: Colors.red, width: 2.0),
            ),
          ),
          onSaved: onSaved,
          validator: validator,
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'ເພີ່ມຂໍ້ມູນຮ້ານອາຫານ',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        backgroundColor: _primaryColor,
        elevation: 0,
        iconTheme: IconThemeData(color: Colors.white),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(20.0),
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                _buildTextField(
                  labelText: 'ຊື່ຮ້ານອາຫານ',
                  hintText: 'ຕົວຢ່າງ: ຮ້ານປິ້ງເປັດ AONE',
                  onSaved: (value) => _name = value ?? '',
                  validator: RequiredValidator(errorText: 'ກະລຸນາປ້ອນຊື່'),
                ),

                _buildTextField(
                  labelText: 'ທີ່ຢູ່ຮ້ານອາຫານ',
                  hintText: 'ປ້ອນທີ່ຢູ່',
                  onSaved: (value) => _address = value ?? '',
                  validator: RequiredValidator(errorText: 'ກະລຸນາປ້ອນທີ່ຢູ່'),
                ),

                _buildTextField(
                  labelText: 'ເບີໂທລະສັບ',
                  hintText: 'ຕົວຢ່າງ: 020 1234 5678',
                  onSaved: (value) => _tel = value ?? '',
                  validator: RequiredValidator(errorText: 'ກະລຸນາປ້ອນເບີໂທ'),
                ),

                SizedBox(height: 40),
                SizedBox(
                  width: double.infinity,
                  height: 55,
                  child: ElevatedButton(
                    onPressed: _saveRestaurant,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: _primaryColor,
                      shape: RoundedRectangleBorder(
                        borderRadius: _borderRadius,
                      ),
                      elevation: 5,
                      shadowColor: _primaryColor.withOpacity(0.5),
                    ),
                    child: Text(
                      'ບັນທຶກຂໍ້ມູນ',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                      ),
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
