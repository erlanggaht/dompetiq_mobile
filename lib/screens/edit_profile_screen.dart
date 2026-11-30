import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:image_picker/image_picker.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

import 'package:dompetiq/core/app_theme.dart';
import 'package:dompetiq/l10n/generated/app_localizations.dart';
import 'package:dompetiq/core/config.dart';
import 'package:dompetiq/core/format.dart';
import 'package:dompetiq/feat/transaction/transaction_service.dart'
    show apiDate;
import 'package:dompetiq/feat/user/user_service.dart';
import 'package:dompetiq/widgets/app_page_header.dart';
import 'package:dompetiq/widgets/profile_avatar.dart';
import 'package:dompetiq/widgets/app_text_field.dart';
import 'package:dompetiq/widgets/app_date_field.dart';
import 'package:dompetiq/widgets/app_select_field.dart';

class EditProfileScreen extends StatefulWidget {
  final Map<String, dynamic> profile;

  const EditProfileScreen({super.key, required this.profile});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  final _formKey = GlobalKey<FormState>();
  late final _fullName = TextEditingController(
    text: widget.profile['fullName'] as String? ?? '',
  );
  late final _username = TextEditingController(
    text: widget.profile['username'] as String? ?? '',
  );
  late final _email = TextEditingController(
    text: widget.profile['email'] as String? ?? '',
  );
  late final _age = TextEditingController(
    text: widget.profile['age']?.toString() ?? '',
  );
  late String _gender = widget.profile['gender'] as String? ?? 'unknown';
  String? _avatar;
  bool _saving = false;
  bool _uploadingAvatar = false;

  @override
  void initState() {
    super.initState();
    _avatar = StorageConfig.avatarUrl(widget.profile['avatar'] as String?);
  }

  @override
  void dispose() {
    _fullName.dispose();
    _username.dispose();
    _email.dispose();
    _age.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;

    setState(() => _saving = true);
    try {
      await UserService.updateProfile(
        fullName: _fullName.text.trim(),
        username: _username.text.trim(),
        email: _email.text.trim(),
        gender: _gender,
        age: _age.text.trim(),
      );
      if (!mounted) return;
      Navigator.pop(context, true);
    } catch (e) {
      if (!mounted) return;
      _showMessage(e.toString().replaceFirst('Exception: ', ''));
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  Future<void> _pickBirthDate() async {
    final initial = parseApiDate(_age.text) ?? DateTime(2000);
    final picked = await showDatePicker(
      context: context,
      initialDate: initial,
      firstDate: DateTime(1900),
      lastDate: DateTime.now(),
    );
    if (picked == null) return;
    setState(() => _age.text = apiDate(picked));
  }

  Future<void> _pickAvatar() async {
    final file = await ImagePicker().pickImage(source: ImageSource.gallery);
    if (file == null || !mounted) return;

    setState(() => _uploadingAvatar = true);
    try {
      final profile = await UserService.uploadAvatar(file);
      if (!mounted) return;
      setState(() {
        _avatar = StorageConfig.avatarUrl(profile['avatar'] as String?);
        widget.profile['avatar'] = profile['avatar'];
      });
    } catch (e) {
      if (!mounted) return;
      _showMessage(e.toString().replaceFirst('Exception: ', ''));
    } finally {
      if (mounted) setState(() => _uploadingAvatar = false);
    }
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final name = widget.profile['fullName'] as String? ?? 'DompetIQ';
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surface,
      body: SafeArea(
        child: Column(
          children: [
            AppPageHeader(title: AppLocalizations.of(context)!.editProfileTitle),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(24, 14, 24, 36),
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Center(
                        child: GestureDetector(
                          onTap: _uploadingAvatar ? null : _pickAvatar,
                          child: Stack(
                            children: [
                              ProfileAvatar(
                                imageUrl: _avatar,
                                name: name,
                                radius: 36,
                                backgroundColor: colors.border,
                              ),
                              Positioned(
                                right: 0,
                                bottom: 0,
                                child: Container(
                                  width: 28,
                                  height: 28,
                                  decoration: BoxDecoration(
                                    color: colors.ink,
                                    shape: BoxShape.circle,
                                  ),
                                  child: _uploadingAvatar
                                      ? const Padding(
                                          padding: EdgeInsets.all(7),
                                          child: CircularProgressIndicator(
                                            color: Colors.white,
                                            strokeWidth: 2,
                                          ),
                                        )
                                      : const Icon(
                                          PhosphorIconsRegular.camera,
                                          color: Colors.white,
                                          size: 15,
                                        ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        name,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 19,
                          fontWeight: FontWeight.w700,
                          color: colors.ink,
                        ),
                      ),
                      Text(
                        '@${widget.profile['username'] ?? ''}',
                        textAlign: TextAlign.center,
                        style: TextStyle(color: colors.grey, fontSize: 14),
                      ),
                      const SizedBox(height: 28),
                      Divider(color: colors.border, height: 1),
                      const SizedBox(height: 22),
                      _field(
                        AppLocalizations.of(context)!.editProfileFullName,
                        _fullName,
                        validator: (value) => _required(value, AppLocalizations.of(context)!.editProfileFullName),
                      ),
                      const SizedBox(height: 14),
                      Row(
                        children: [
                          Expanded(child: _genderField()),
                          const SizedBox(width: 14),
                          Expanded(
                            child: AppDateField(
                              label: AppLocalizations.of(context)!.editProfileBirthDate,
                              valueLabel: _age.text.isEmpty ? null : _age.text,
                              onTap: _pickBirthDate,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 14),
                      _field(
                        AppLocalizations.of(context)!.editProfileEmail,
                        _email,
                        keyboard: TextInputType.emailAddress,
                        readOnly: true,
                        validator: _emailValidator,
                      ),
                      const SizedBox(height: 14),
                      _field(
                        AppLocalizations.of(context)!.editProfileUsername,
                        _username,
                        readOnly: true,
                        validator: _usernameValidator,
                      ),
                      const SizedBox(height: 32),
                      SizedBox(
                        height: 50,
                        child: FilledButton(
                          onPressed: _saving || _uploadingAvatar ? null : _save,
                          style: FilledButton.styleFrom(
                            backgroundColor: colors.accent,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                          child: _saving
                              ? const SizedBox(
                                  width: 22,
                                  height: 22,
                                  child: CircularProgressIndicator(
                                    color: Colors.white,
                                    strokeWidth: 2,
                                  ),
                                )
                              : Text(
                                  AppLocalizations.of(context)!.editProfileSave,
                                  style: TextStyle(
                                    fontSize: 15,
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
          ],
        ),
      ),
    );
  }

  Widget _field(
    String label,
    TextEditingController controller, {
    TextInputType? keyboard,
    List<TextInputFormatter>? inputFormatters,
    String? Function(String?)? validator,
    bool readOnly = false,
    Widget? suffixIcon,
    VoidCallback? onTap,
  }) {
    return AppTextField(
      label: label,
      controller: controller,
      keyboardType: keyboard,
      inputFormatters: inputFormatters,
      validator: validator,
      readOnly: readOnly,
      onTap: onTap,
      suffixIcon: suffixIcon,
      enabled: !(readOnly && onTap == null),
    );
  }

  Widget _genderField() {
    return AppSelectField<String>(
      label: AppLocalizations.of(context)!.editProfileGender,
      value: _gender,
      valueLabel: switch (_gender) {
        'male' => AppLocalizations.of(context)!.editProfileMale,
        'female' => AppLocalizations.of(context)!.editProfileFemale,
        _ => 'Unknown',
      },
      onTap: () async {
        final value = await showModalBottomSheet<String>(
          context: context,
          builder: (context) => ListView(
            shrinkWrap: true,
            children: [
              for (final item in [
                ('male', AppLocalizations.of(context)!.editProfileMale),
                ('female', AppLocalizations.of(context)!.editProfileFemale),
                ('unknown', 'Unknown'),
              ])
                ListTile(
                  title: Text(item.$2),
                  onTap: () => Navigator.pop(context, item.$1),
                ),
            ],
          ),
        );
        if (value != null) setState(() => _gender = value);
      },
    );
  }

  String? _required(String? value, String label) {
    if (value == null || value.trim().isEmpty) return '$label is required';
    if (value.trim().length < 2) return '$label is too short';
    return null;
  }

  String? _usernameValidator(String? value) {
    final error = _required(value, AppLocalizations.of(context)!.editProfileUsername);
    if (error != null) return error;
    if (!RegExp(r'^[a-zA-Z0-9._-]+$').hasMatch(value!.trim())) {
      return 'Username contains invalid characters';
    }
    return null;
  }

  String? _emailValidator(String? value) {
    final error = _required(value, AppLocalizations.of(context)!.editProfileEmail);
    if (error != null) return error;
    if (!RegExp(r'^[^\s@]+@[^\s@]+\.[^\s@]+$').hasMatch(value!.trim())) {
      return AppLocalizations.of(context)!.editProfileEnterValidEmail;
    }
    return null;
  }
}
