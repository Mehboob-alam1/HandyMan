import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../theme/app_theme.dart';
import '../widgets/circular_image_with_text.dart';

class HowWorkScreen extends StatelessWidget {
  const HowWorkScreen({super.key});

  Widget bullet(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('\u2022  '),
          Expanded(child: Text(text)),
        ],
      ),
    );
  }
  Widget numberBullet(int index, String text) {
    // Find split point: first ":" or "("
    int splitIndex = text.indexOf(':');
    if (splitIndex == -1) splitIndex = text.indexOf('(');

    String title;
    String body;

    if (splitIndex != -1) {
      title = text.substring(0, splitIndex).trim();
      body = text.substring(splitIndex).trim();
    } else {
      title = text.trim();
      body = '';
    }

    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '$index. ',
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
          Expanded(
            child: RichText(
              text: TextSpan(
                style: const TextStyle(color: Colors.black, height: 1.4),
                children: [
                  TextSpan(
                    text: body.isEmpty ? title : '$title ',
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  if (body.isNotEmpty) TextSpan(text: body),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget letterBullet(int index, String text) {
    // Convert index → A, B, C...
    final letter = String.fromCharCode(65 + index);

    // Split into "before :" and "after :"
    final parts = text.split(':');
    final title = parts.isNotEmpty ? parts.first.trim() : '';
    final body = parts.length > 1 ? parts.sublist(1).join(':').trim() : '';

    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('$letter. ', style: const TextStyle(fontWeight: FontWeight.bold)),
          Expanded(
            child: RichText(
              text: TextSpan(
                style: const TextStyle(color: Colors.black, height: 1.4),
                children: [
                  TextSpan(
                    text: '$title: ',
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  TextSpan(text: body),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
          children: [
            Row(
              children: [
                IconButton(
                  onPressed: () => context.go('/home'),
                  style: IconButton.styleFrom(backgroundColor: Colors.white, shape: const CircleBorder()),
                  icon: const Icon(Icons.arrow_back_ios_new_rounded),
                ),
              ],
            ),
            const SizedBox(height: 8),
            BorderedImageWithText(
              image: const AssetImage('assets/howWorks.png'),
              text: '',
              size: 320,
              borderColor: Colors.white,
              borderRadius: 28,
            ),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(color: Colors.black, borderRadius: BorderRadius.circular(20)),
              child: const Text('"Keeping your home in great shape, inside and out, with reliable and expert handyman services."', style: TextStyle(color: Colors.white)),
            ),
            const SizedBox(height: 16),
            const Text('How our handyman services work.', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800)),
            const SizedBox(height: 8),
            ...[
              'Contact Us: Reach out via phone, email, or our online form to describe the handyman services you need.',
              'Schedule an Appointment: We arrange a convenient time to visit your home or property.',
              'Assessment: Our handyman assesses the work required and provides an estimate or quote.',
              'Service Delivery: Once approved, we perform the repairs, installations, or maintenance with professionalism and care.',
              'Quality Check: After completing the job, we ensure everything is working properly and meets your satisfaction.',
              'Follow-up: We are available for any questions or additional support after the service.',
            ].asMap().entries.map((entry) {
              final index = entry.key + 1;   // starts from 1
              final text = entry.value;
              return numberBullet(index, text);
            }),

            const SizedBox(height: 12),
            const Text('Our Charges for the services:', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800)),
            const SizedBox(height: 8),
            Text('we provide a detailed estimate upfront so you know the total cost before we start. No surprises!!!'),
            const SizedBox(height: 8),

            ...[
              'Hourly Rate: We charge 195 + Tax = 220.35 for the First three hours for general repairs, maintenance, and small jobs. This rate covers only labor.',
              'Fixed Price: For specific projects or installations, we provide a detailed estimate upfront so you know the total cost before we start.',
              'Package Deals: We offer discounted rates for bundled services or ongoing maintenance contracts to save you money over time.',
              'Additional Costs: Any specialized materials or parts required will be discussed and approved before purchase.',
            ].asMap().entries.map((entry) {
              final index = entry.key; // 0-based
              final text = entry.value;
              return letterBullet(index, text);
            }),

            const SizedBox(height: 12),
            const Text('Payment Methods', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800)),
            const SizedBox(height: 8),
            ...[
              'Cash/E-Transfer',
              'Credit/Debit Cards (Visa, MasterCard, American Express)',
              'Mobile Payments (Apple Pay, Google Pay)',
              'Bank Transfers: for larger projects or ongoing contracts',
              'Online Payment: via secure payment links or invoicing',
            ].asMap().entries.map((entry) {
              final index = entry.key + 1;
              final text = entry.value;
              return numberBullet(index, text);
            }),

          ],
        ),
      ),
    );
  }
}