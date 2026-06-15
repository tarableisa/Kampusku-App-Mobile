import 'package:flutter/material.dart';
import '../models/student.dart';

class InputDataPage extends StatefulWidget {
  final Student? initial;
  final bool isEdit;
  final int? nextId;

  const InputDataPage({
    super.key,
    this.initial,
    this.isEdit = false,
    this.nextId,
  });

  @override
  State<InputDataPage> createState() => _InputDataPageState();
}

class _InputDataPageState extends State<InputDataPage>
    with TickerProviderStateMixin {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _idController = TextEditingController();
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _birthController = TextEditingController();
  final TextEditingController _addressController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _majorController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();

  String? _gender;
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();
    _initializeAnimations();
    final Student? init = widget.initial;
    if (init != null) {
      _idController.text = init.id.toString();
      _nameController.text = init.name;
      _birthController.text = init.birthDate;
      _addressController.text = init.address;
      _gender = init.gender;
      _emailController.text = init.email;
      _majorController.text = init.major;
      _phoneController.text = init.phone;
    } else if (widget.nextId != null) {
      _idController.text = widget.nextId.toString();
    }
  }

  void _initializeAnimations() {
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );
    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeInOut),
    );
    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    _idController.dispose();
    _nameController.dispose();
    _birthController.dispose();
    _addressController.dispose();
    _emailController.dispose();
    _majorController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final DateTime now = DateTime.now();
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime(now.year - 18, now.month, now.day),
      firstDate: DateTime(1980),
      lastDate: now,
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.light(
              primary: Color(0xFF667eea),
              onPrimary: Colors.white,
              surface: Colors.white,
              onSurface: Colors.black,
            ),
          ),
          child: child!,
        );
      },
    );
    if (picked != null) {
      final String formatted =
          '${picked.year.toString().padLeft(4, '0')}-${picked.month.toString().padLeft(2, '0')}-${picked.day.toString().padLeft(2, '0')}';
      _birthController.text = formatted;
      setState(() {});
    }
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;

    final Student student = Student(
      id: int.parse(_idController.text),
      name: _nameController.text,
      birthDate: _birthController.text,
      gender: _gender ?? 'Laki-laki',
      address: _addressController.text,
      email: _emailController.text,
      major: _majorController.text,
      phone: _phoneController.text,
    );

    Navigator.of(context).pop(student);
  }

  InputDecoration _dec(String label, {IconData? icon}) {
    return InputDecoration(
      labelText: label,
      labelStyle: const TextStyle(color: Color(0xFF667eea)),
      prefixIcon: icon == null ? null : Icon(icon, color: Color(0xFF667eea)),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: Color(0xFF667eea).withOpacity(0.3)),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: Color(0xFF667eea).withOpacity(0.3)),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Color(0xFF667eea), width: 2),
      ),
      filled: true,
      fillColor: Color(0xFF667eea).withOpacity(0.05),
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.isEdit ? 'Update Data' : 'Input Data',
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
        backgroundColor: const Color(0xFF667eea),
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Container(
        width: double.infinity,
        height: double.infinity,
        color: Colors.white,
        child: FadeTransition(
          opacity: _fadeAnimation,
          child: SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: Form(
                key: _formKey,
                child: Column(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(24),
                      decoration: BoxDecoration(
                        color: const Color(0xFF667eea).withOpacity(0.1),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: const Color(0xFF667eea).withOpacity(0.2),
                          width: 1,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.1),
                            blurRadius: 20,
                            offset: const Offset(0, 10),
                          ),
                        ],
                      ),
                      child: Column(
                        children: [
                          Container(
                            width: 80,
                            height: 80,
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.2),
                              shape: BoxShape.circle,
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.1),
                                  blurRadius: 20,
                                  offset: const Offset(0, 10),
                                ),
                              ],
                            ),
                            child: Icon(
                              widget.isEdit ? Icons.edit : Icons.person_add,
                              size: 40,
                              color: Color(0xFF667eea),
                            ),
                          ),
                          const SizedBox(height: 16),
                          Text(
                            widget.isEdit
                                ? 'Update Data Mahasiswa'
                                : 'Input Data Mahasiswa',
                            style: const TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF667eea),
                            ),
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(height: 8),
                          Text(
                            widget.isEdit
                                ? 'Perbarui informasi mahasiswa'
                                : 'Masukkan informasi mahasiswa baru',
                            style: TextStyle(
                              fontSize: 14,
                              color: Color(0xFF667eea).withOpacity(0.8),
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 32),

                    Container(
                      padding: const EdgeInsets.all(24),
                      decoration: BoxDecoration(
                        color: const Color(0xFF667eea).withOpacity(0.1),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: const Color(0xFF667eea).withOpacity(0.2),
                          width: 1,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.1),
                            blurRadius: 20,
                            offset: const Offset(0, 10),
                          ),
                        ],
                      ),
                      child: Column(
                        children: [
                          TextFormField(
                            controller: _idController,
                            keyboardType: TextInputType.number,
                            readOnly: widget.isEdit,
                            style: const TextStyle(color: Colors.black87),
                            decoration: _dec('Nomor', icon: Icons.edit),
                            validator: (v) {
                              if (v == null || v.isEmpty)
                                return 'Nomor wajib diisi';
                              if (int.tryParse(v) == null)
                                return 'Nomor harus angka';
                              return null;
                            },
                          ),
                          const SizedBox(height: 16),
                          TextFormField(
                            controller: _nameController,
                            style: const TextStyle(color: Colors.black87),
                            decoration: _dec('Nama', icon: Icons.person),
                            validator: (v) => (v == null || v.isEmpty)
                                ? 'Nama wajib diisi'
                                : null,
                          ),
                          const SizedBox(height: 16),
                          TextFormField(
                            controller: _emailController,
                            keyboardType: TextInputType.emailAddress,
                            style: const TextStyle(color: Colors.black87),
                            decoration: _dec(
                              'Email',
                              icon: Icons.email_outlined,
                            ),
                            validator: (v) {
                              if (v == null || v.isEmpty)
                                return 'Email wajib diisi';
                              if (!v.contains('@') || !v.contains('.')) {
                                return 'Format email tidak valid';
                              }
                              return null;
                            },
                          ),
                          const SizedBox(height: 16),
                          TextFormField(
                            controller: _majorController,
                            style: const TextStyle(color: Colors.black87),
                            decoration: _dec(
                              'Jurusan',
                              icon: Icons.school_outlined,
                            ),
                            validator: (v) => (v == null || v.isEmpty)
                                ? 'Jurusan wajib diisi'
                                : null,
                          ),
                          const SizedBox(height: 16),
                          TextFormField(
                            controller: _phoneController,
                            keyboardType: TextInputType.phone,
                            style: const TextStyle(color: Colors.black87),
                            decoration: _dec(
                              'Nomor Telepon',
                              icon: Icons.phone,
                            ),
                            validator: (v) {
                              if (v == null || v.isEmpty)
                                return 'Nomor telepon wajib diisi';
                              final numeric = RegExp(r'^\+?[0-9]{7,15}$');
                              if (!numeric.hasMatch(v))
                                return 'Format nomor tidak valid';
                              return null;
                            },
                          ),
                          const SizedBox(height: 16),
                          TextFormField(
                            controller: _birthController,
                            readOnly: true,
                            style: const TextStyle(color: Colors.black87),
                            decoration:
                                _dec(
                                  'Tanggal Lahir',
                                  icon: Icons.calendar_month,
                                ).copyWith(
                                  suffixIcon: IconButton(
                                    icon: const Icon(
                                      Icons.date_range,
                                      color: Color(0xFF667eea),
                                    ),
                                    onPressed: _pickDate,
                                  ),
                                ),
                            validator: (v) => (v == null || v.isEmpty)
                                ? 'Tanggal lahir wajib diisi'
                                : null,
                            onTap: _pickDate,
                          ),
                          const SizedBox(height: 16),
                          DropdownButtonFormField<String>(
                            value: _gender,
                            style: const TextStyle(color: Colors.black87),
                            dropdownColor: Colors.white,
                            items: const [
                              DropdownMenuItem(
                                value: 'Laki-laki',
                                child: Text(
                                  'Laki-laki',
                                  style: TextStyle(color: Colors.black87),
                                ),
                              ),
                              DropdownMenuItem(
                                value: 'Perempuan',
                                child: Text(
                                  'Perempuan',
                                  style: TextStyle(color: Colors.black87),
                                ),
                              ),
                            ],
                            onChanged: (v) => setState(() => _gender = v),
                            decoration: _dec('Jenis Kelamin', icon: Icons.male),
                            validator: (v) =>
                                v == null ? 'Pilih jenis kelamin' : null,
                          ),
                          const SizedBox(height: 16),
                          TextFormField(
                            controller: _addressController,
                            maxLines: 3,
                            style: const TextStyle(color: Colors.black87),
                            decoration: _dec('Alamat', icon: Icons.location_on),
                            validator: (v) => (v == null || v.isEmpty)
                                ? 'Alamat wajib diisi'
                                : null,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 32),

                    Container(
                      width: double.infinity,
                      height: 56,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(16),
                        boxShadow: [
                          BoxShadow(
                            color: const Color(0xFF43e97b).withOpacity(0.3),
                            blurRadius: 15,
                            offset: const Offset(0, 8),
                          ),
                        ],
                      ),
                      child: ElevatedButton.icon(
                        onPressed: _submit,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF43e97b),
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                          elevation: 0,
                        ),
                        icon: const Icon(Icons.save, size: 24),
                        label: const Text(
                          'SIMPAN',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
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
