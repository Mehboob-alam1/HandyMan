import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../theme/app_theme.dart';
import '../widgets/circular_image_with_text.dart';
import '../widgets/image_text_tile.dart';

class OurServicesScreen extends StatelessWidget {
  const OurServicesScreen({super.key});

  Widget para(BuildContext context, String title, String body) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: Theme.of(context).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700),
        ),
        const SizedBox(height: 6),
        Text(
          body,
          style: Theme.of(context).textTheme.bodyMedium,
        ),
        const SizedBox(height: 16),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
          children: [
            const SizedBox(height: 12),
            Image.asset(
              'assets/logo.png',
              width: 80,
              height: 80,
              fit: BoxFit.contain,
            ),
            const SizedBox(height: 16),
            BorderedImageWithText(
              image: const AssetImage('assets/our_service.png'),
              text: 'Home Reno Services\ncomfort and values',
              size: 320,
              borderColor: Colors.white,
              borderRadius: 28,
            ),
            const SizedBox(height: 16),
            Text(
              'Our services divided into three categories:',
              style: textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            para(context, 'Small Services: Handyman services.',
            '''These are entry-level or basic services designed for smaller projects or clients with limited needs. They typically involve less complexity, shorter timelines, and lower costs. It’s we call Handyman services.
These services are tailored for clients or projects with minimal requirements and budgets. They usually involve straightforward tasks, limited resources, and quick turnaround times. Examples might include basic consultations, simple repairs, or entry-level product offerings. Small services are ideal for clients who need efficient, cost-effective solutions without extensive customization. ''' ),
            para(
                context,
                'Medium Services: Budget services',
                '''These services cater to mid-sized projects or clients requiring more comprehensive solutions. 
They involve moderate complexity, longer timelines, and medium-range budgets. We call Budget services; our service charge will be hourly bases. \$65 per hourly as per size of work (condition Apply).

This category addresses clients or projects that require more comprehensive and moderately complex solutions. 
These services often involve multiple steps, specialized expertise, and a moderate investment of time and resources. 
Examples could include mid-level project management, customized product development, or enhanced support packages. 
Medium services strike a balance between affordability and depth of service.'''
            ),

            para(context, 'Major services',
                'These are extensive, high-impact services for large-scale projects or clients with significant requirements. They involve high complexity, extended timelines, and higher investment.These are high-value, large-scale services designed for clients with extensive needs and significant budgets. They typically involve complex processes, advanced technology, and long-term commitments. Examples include full-scale project execution, enterprise-level solutions, or premium consulting services. Major services are aimed at delivering maximum impact and tailored solutions for demanding clients.'),
            const SizedBox(height: 16),



            Center(
              child: Container(
                width: double.infinity, // takes full width, you can set fixed if needed
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.black,
                  borderRadius: BorderRadius.circular(16), // rounded corners
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start, // left align text
                  children: [
                    Center(
                      child: Text(
                        'Major Services',
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'These are extensive, high-impact services for large-scale projects or clients with significant requirements. They involve high complexity, extended timelines, and higher investment.',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: Colors.white70,
                        height: 1.4,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),

            Center(
              child: Container(
                width: 80,
                height: 6,
                decoration: BoxDecoration(color: Colors.black, borderRadius: BorderRadius.circular(12)),
              ),
            ),
            const SizedBox(height: 8),
            // List of service cards
            ImageTextTile(
              image: const AssetImage('assets/s1.png'),
              title: 'Home Reno Services',
              subtitle: 'Reimagine your entire home with custom upgrades that boost comfort and value.',
            ),
            ImageTextTile(
              image: const AssetImage('assets/s2.png'),
              title: 'Basement Renovation',
              subtitle: 'we create purposeful and stylish environments. Enjoy increased property value, better comfort, and smart use of every square foot.',
            ),
            ImageTextTile(
              image: const AssetImage('assets/s3.png'),
              title: 'Kitchen Renovation',
              subtitle: 'Upgrade your kitchen with modern design , smart storage,and elegant finishes throughout.',
            ),
            ImageTextTile(
              image: const AssetImage('assets/s4.png'),
              title: 'Bathroom Renovation',
              subtitle: 'Ready to give your bathroom a fresh new look? we make sure your bathroom is both beautiful and built to last',
            ),
            ImageTextTile(
              image: const AssetImage('assets/s5.png'),
              title: 'Separate Entrance',
              subtitle: 'Add privacy and convenience with a professionally built, secure separate entrance access.',
            )

          ],
        ),
      ),
    );
  }
}
