import 'dart:io';
import 'dart:typed_data';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_email_sender/flutter_email_sender.dart';
import 'package:go_router/go_router.dart';
import 'package:path_provider/path_provider.dart';
import 'package:signature/signature.dart';

import '../widgets/circular_image_with_text.dart';

class AddContactScreen extends StatefulWidget {
  const AddContactScreen({super.key});

  @override
  State<AddContactScreen> createState() => _AddContactScreenState();
}

class _AddContactScreenState extends State<AddContactScreen> {
  final _formKey = GlobalKey<FormState>();

  // Controllers
  final _firstName = TextEditingController();
  final _number = TextEditingController();
  final _country = TextEditingController();
  final _email = TextEditingController();
  final _street = TextEditingController();
  final _city = TextEditingController();
  final _postal = TextEditingController();
  final _desc = TextEditingController();

  // Files & Signature
  List<PlatformFile> _pickedFiles = [];
  final _sigCtrl = SignatureController(
    penStrokeWidth: 3,
    penColor: Colors.black,
    exportBackgroundColor: Colors.transparent,
  );

  bool _sending = false;

  @override
  void dispose() {
    _firstName.dispose();
    _number.dispose();
    _country.dispose();
    _email.dispose();
    _street.dispose();
    _city.dispose();
    _postal.dispose();
    _desc.dispose();
    _sigCtrl.dispose();
    super.dispose();
  }

  Future<void> _pickFiles() async {
    final result = await FilePicker.platform.pickFiles(
      allowMultiple: true,
      withReadStream: true,
    );
    if (result != null) {
      setState(() => _pickedFiles = result.files);
    }
  }

  Future<File?> _exportSignatureToFile() async {
    if (_sigCtrl.isEmpty) return null;
    final bytes = await _sigCtrl.toPngBytes();
    if (bytes == null) return null;
    final dir = await getTemporaryDirectory();
    final file = File('${dir.path}/signature_${DateTime.now().millisecondsSinceEpoch}.png');
    await file.writeAsBytes(bytes, flush: true);
    return file;
    // Helper returns a temp .png we can attach to email
  }

  String? _req(String? v) => (v == null || v.trim().isEmpty) ? 'Required' : null;

  String? _emailValidator(String? v) {
    if (v == null || v.trim().isEmpty) return 'Required';
    final re = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');
    return re.hasMatch(v.trim()) ? null : 'Enter a valid email';
  }

  String? _phoneValidator(String? v) {
    if (v == null || v.trim().isEmpty) return 'Required';
    final re = RegExp(r'^[0-9+\-\s()]{7,}$');
    return re.hasMatch(v.trim()) ? null : 'Enter a valid phone number';
  }

  Future<void> _submit() async {
    FocusScope.of(context).unfocus();

    if (!_formKey.currentState!.validate()) {
      // Scroll to first error if needed
      return;
    }

    setState(() => _sending = true);

    try {
      // Export signature if present
      final sigFile = await _exportSignatureToFile();

      // Collect attachments (picked files + signature if any)
      final attachments = <String>[];
      for (final f in _pickedFiles) {
        if (f.path != null) attachments.add(f.path!);
      }
      if (sigFile != null) attachments.add(sigFile.path);

      // Compose body
      final body = '''
New Handyman Inquiry

First name: ${_firstName.text}
Number: ${_number.text}
Country: ${_country.text}
E-mail: ${_email.text}
Street Address: ${_street.text}
City: ${_city.text}
Postal code: ${_postal.text}

Describe work:
${_desc.text}

Attachments: ${attachments.length} file(s) ${sigFile != null ? '(includes signature)' : ''}
''';

      // TODO: replace this with the client’s Gmail address
      const toAddress = 'client@gmail.com';

      final email = Email(
        body: body,
        subject: 'Handyman Service Request',
        recipients: const [toAddress],
        attachmentPaths: attachments,
        isHTML: false,
      );

      await FlutterEmailSender.send(email);

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Email draft created in your mail app.')),
        );
        context.pop(); // or go('/home')
      }
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Failed to open email app: $e')),
      );
    } finally {
      if (mounted) setState(() => _sending = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    const labelColor = Color(0xFF6C677A);
    const soft = Color(0xFFFBF9FF);

    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
          children: [
            Row(
              children: [
                IconButton(
                  onPressed: () => context.go('/home'),
                  style: IconButton.styleFrom(
                    backgroundColor: Colors.white,
                    shape: const CircleBorder(),
                  ),
                  icon: const Icon(Icons.arrow_back_ios_new_rounded),
                ),
                const Spacer(),
                Image.asset(
                  'assets/logo.png',
                  width: 80,
                  height: 80,
                  fit: BoxFit.contain,
                ),
                const Spacer(flex: 2),
              ],
            ),
            const SizedBox(height: 12),

            BorderedImageWithText(
              image: const AssetImage('assets/add_contact.png'),
              text: '',
              size: 160,
              borderColor: Colors.white,
              borderRadius: 28, // makes it softer, not a tight circle
            ),

            const SizedBox(height: 12),

            // Title + intro
            Center(
              child: Text(
                'Add contact',
                style: Theme.of(context).textTheme.displaySmall?.copyWith(fontWeight: FontWeight.w700),
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Create a user-friendly inquiry form for a Handyman Services where users can submit their service requests.',
              style: TextStyle(color: labelColor),
            ),
            const SizedBox(height: 18),

            // FORM
            Form(
              key: _formKey,
              child: Column(
                children: [
                  _LabeledField(
                    label: 'First name',
                    controller: _firstName,
                    validator: _req,
                  ),
                  const SizedBox(height: 12),

                  _LabeledField(
                    label: 'Number',
                    controller: _number,
                    keyboardType: TextInputType.phone,
                    validator: _phoneValidator,
                  ),
                  const SizedBox(height: 12),

                  _LabeledField(
                    label: 'Country',
                    controller: _country,
                    validator: _req,
                  ),
                  const SizedBox(height: 12),

                  _LabeledField(
                    label: 'E-mail',
                    controller: _email,
                    keyboardType: TextInputType.emailAddress,
                    validator: _emailValidator,
                  ),
                  const SizedBox(height: 12),

                  _LabeledField(
                    label: 'Street Address',
                    controller: _street,
                    validator: _req,
                  ),
                  const SizedBox(height: 12),

                  _LabeledField(
                    label: 'City',
                    controller: _city,
                    validator: _req,
                  ),
                  const SizedBox(height: 12),

                  _LabeledField(
                    label: 'Postal code',
                    controller: _postal,
                    validator: _req,
                  ),
                  const SizedBox(height: 12),

                  _LabeledField(
                    label: 'Describe work (optional)',
                    controller: _desc,
                    maxLines: 5,
                  ),
                ],
              ),
            ),

            const SizedBox(height: 12),

            // File picker (centered content)
            Container(
              height: 120,
              decoration: BoxDecoration(
                color: soft,
                borderRadius: BorderRadius.circular(24),
              ),
              child: InkWell(
                borderRadius: BorderRadius.circular(24),
                onTap: _pickFiles,
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(Icons.upload_file, color: labelColor),
                      const SizedBox(height: 6),
                      const Text('Browse Files', style: TextStyle(fontWeight: FontWeight.w600)),
                      const SizedBox(height: 4),
                      Text(
                        _pickedFiles.isEmpty
                            ? 'Choose file'
                            : '${_pickedFiles.length} file(s) selected',
                        style: const TextStyle(color: labelColor, fontSize: 12),
                      ),
                    ],
                  ),
                ),
              ),
            ),

            const SizedBox(height: 16),

            // Signature pad
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(color: soft, borderRadius: BorderRadius.circular(24)),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const Text('Sign Here', style: TextStyle(color: labelColor, fontWeight: FontWeight.w600)),
                  const SizedBox(height: 8),
                  Container(
                    height: 160,
                    decoration: BoxDecoration(
                      color: Color(0xFFFBF9FF),
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: const Color(0xFFFBF9FF)),
                    ),
                    child: Signature(
                      controller: _sigCtrl,
                      backgroundColor: Color(0xFFFBF9FF),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      OutlinedButton.icon(
                        onPressed: () => _sigCtrl.clear(),
                        icon: const Icon(Icons.refresh),
                        label: const Text('Clear'),
                      ),
                      const SizedBox(width: 12),
                      OutlinedButton.icon(
                        onPressed: () async {
                          final f = await _exportSignatureToFile();
                          if (!mounted) return;
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text(f != null ? 'Signature saved: ${f.path.split('/').last}' : 'No signature to save')),
                          );
                        },
                        icon: const Icon(Icons.save_alt),
                        label: const Text('Preview/Save'),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            FilledButton(
              onPressed: _sending ? null : _submit,
              child: _sending
                  ? const SizedBox(
                width: 18, height: 18,
                child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white),
              )
                  : const Text('Send the contact'),
            ),
          ],
        ),
      ),
    );
  }
}

// ---- Small helper for consistent fields with your theming ----
class _LabeledField extends StatelessWidget {
  final String label;
  final TextEditingController controller;
  final int maxLines;
  final TextInputType? keyboardType;
  final String? Function(String?)? validator;

  const _LabeledField({
    required this.label,
    required this.controller,
    this.maxLines = 1,
    this.keyboardType,
    this.validator,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      maxLines: maxLines,
      keyboardType: keyboardType,
      validator: validator,
      decoration: InputDecoration(
        labelText: label,
      ),
    );
  }
}
