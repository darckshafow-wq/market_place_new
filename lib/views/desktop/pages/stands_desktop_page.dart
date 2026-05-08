import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:market_piece_new/controllers/stand_controller.dart';
import 'package:market_piece_new/models/stand.dart';
import 'package:market_piece_new/views/desktop/pages/stand_detail_desktop_page.dart';
import 'package:market_piece_new/core/theme/app_theme.dart';

class StandsDesktopPage extends StatefulWidget {
  const StandsDesktopPage({super.key});

  @override
  State<StandsDesktopPage> createState() => _StandsDesktopPageState();
}

class _StandsDesktopPageState extends State<StandsDesktopPage> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() => context.read<StandController>().fetchStands());
  }

  @override
  Widget build(BuildContext context) {
    final controller = context.watch<StandController>();

    if (controller.isLoading && controller.stands.isEmpty) {
      return const Center(child: CircularProgressIndicator());
    }

    if (controller.error != null && controller.stands.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.cloud_off, size: 60, color: Colors.grey.shade400),
            const SizedBox(height: 16),
            Text(controller.error!, style: const TextStyle(color: Colors.grey)),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: () => controller.fetchStands(),
              child: const Text('Réessayer'),
            ),
          ],
        ),
      );
    }

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: controller.stands.isEmpty
          ? const Center(child: Text('Aucun stand disponible pour le moment.'))
          : GridView.builder(
              padding: const EdgeInsets.all(32),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                childAspectRatio: 1.4,
                mainAxisSpacing: 24,
                crossAxisSpacing: 24,
              ),
              itemCount: controller.stands.length,
              itemBuilder: (context, index) {
                return _StandCard(stand: controller.stands[index]);
              },
            ),
    );
  }
}

class _StandCard extends StatelessWidget {
  final Stand stand;
  const _StandCard({required this.stand});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: Colors.grey.shade200),
      ),
      child: InkWell(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => StandDetailDesktopPage(standId: stand.id),
            ),
          );
        },
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: AppTheme.primaryColor.withOpacity(0.2), width: 2),
                    ),
                    child: CircleAvatar(
                      radius: 35,
                      backgroundColor: Colors.white,
                      backgroundImage: NetworkImage(stand.logoUrl),
                    ),
                  ),
                  const SizedBox(width: 20),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(stand.name, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                        const SizedBox(height: 4),
                        Row(
                          children: [
                            const Icon(Icons.star, color: Colors.orange, size: 18),
                            Text(' ${stand.rating} ', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                            Text('(${stand.reviewsCount} avis)', style: const TextStyle(color: Colors.grey, fontSize: 13)),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              Text(
                stand.description,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(color: Colors.grey.shade700, fontSize: 14, height: 1.5),
              ),
              const Spacer(),
              const Divider(),
              const SizedBox(height: 8),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Icon(Icons.verified, color: AppTheme.primaryColor, size: 16),
                      const SizedBox(width: 4),
                      Text('Vendeur certifié', style: TextStyle(color: AppTheme.primaryColor, fontSize: 12, fontWeight: FontWeight.bold)),
                    ],
                  ),
                  TextButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => StandDetailDesktopPage(standId: stand.id),
                        ),
                      );
                    },
                    child: const Text('Visiter la boutique →'),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
