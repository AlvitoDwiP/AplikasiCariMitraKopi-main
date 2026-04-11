import 'package:flutter/material.dart';

class MitraFormFields extends StatelessWidget {
  const MitraFormFields({
    super.key,
    required this.nameController,
    required this.addressController,
    required this.openHoursController,
    required this.productController,
    required this.descriptionController,
    required this.locationController,
    required this.phoneController,
    this.showIcons = false,
  });

  final TextEditingController nameController;
  final TextEditingController addressController;
  final TextEditingController openHoursController;
  final TextEditingController productController;
  final TextEditingController descriptionController;
  final TextEditingController locationController;
  final TextEditingController phoneController;
  final bool showIcons;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _MitraFormField(
          controller: nameController,
          labelText: 'Nama Mitra',
          icon: showIcons ? Icons.person : null,
        ),
        _MitraFormField(
          controller: addressController,
          labelText: 'Alamat Mitra',
          icon: showIcons ? Icons.location_on : null,
        ),
        _MitraFormField(
          controller: openHoursController,
          labelText: 'Jam Buka',
          icon: showIcons ? Icons.access_time : null,
        ),
        _MitraFormField(
          controller: productController,
          labelText: 'Produk yang Dijual',
          icon: showIcons ? Icons.shopping_cart : null,
        ),
        _MitraFormField(
          controller: descriptionController,
          labelText: 'Deskripsi',
          icon: showIcons ? Icons.description : null,
        ),
        _MitraFormField(
          controller: locationController,
          labelText: 'Lokasi (Latitude, Longitude)',
          keyboardType: TextInputType.text,
          icon: showIcons ? Icons.location_pin : null,
        ),
        _MitraFormField(
          controller: phoneController,
          labelText: 'Nomor Telepon',
          icon: showIcons ? Icons.phone : null,
        ),
      ],
    );
  }
}

class _MitraFormField extends StatelessWidget {
  const _MitraFormField({
    required this.controller,
    required this.labelText,
    this.icon,
    this.keyboardType,
  });

  final TextEditingController controller;
  final String labelText;
  final IconData? icon;
  final TextInputType? keyboardType;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16.0),
      child: TextField(
        controller: controller,
        keyboardType: keyboardType,
        decoration: InputDecoration(
          labelText: labelText,
          prefixIcon: icon != null ? Icon(icon) : null,
        ),
      ),
    );
  }
}
