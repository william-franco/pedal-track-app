import 'package:flutter/material.dart';
import 'package:pedal_track_app/common/design/theme_design.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  AppBar _appBarWidget() {
    return AppBar(
      backgroundColor: ThemeDesign.backgroundDark.withOpacity(0.9),
      centerTitle: true,
      toolbarHeight: 60,
      title: const Text(
        'Olá, Cadu',
        style: TextStyle(
          fontWeight: FontWeight.bold,
          color: ThemeDesign.textDark,
        ),
      ),
      actions: [IconButton(icon: Icon(Icons.person_outline), onPressed: () {})],
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: ThemeDesign.backgroundDark,
      appBar: _appBarWidget(),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 🚴 Status Card
            Container(
              margin: const EdgeInsets.only(bottom: 24),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: ThemeDesign.primary.withOpacity(0.2),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Row(
                children: [
                  Expanded(
                    flex: 2,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Manutenção em dia!',
                          style: theme.textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                            color: isDark
                                ? ThemeDesign.textDark
                                : ThemeDesign.textLight,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Todas as suas bicicletas estão prontas para pedalar.',
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: isDark ? Colors.grey[300] : Colors.grey[700],
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 16),
                  Container(
                    height: 64,
                    width: 64,
                    decoration: BoxDecoration(
                      color: ThemeDesign.primary.withOpacity(0.3),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.task_alt,
                      color: ThemeDesign.primary,
                      size: 40,
                    ),
                  ),
                ],
              ),
            ),

            // 📊 Estatísticas
            Row(
              children: [
                Expanded(
                  child: _StatCard(
                    icon: Icons.route,
                    title: 'Distância Total',
                    value: '1,250 km',
                    isDark: isDark,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _StatCard(
                    icon: Icons.pedal_bike,
                    title: 'Total de Pedais',
                    value: '88',
                    isDark: isDark,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),

            // 🚲 Minhas Bicicletas
            Text(
              'Minhas Bicicletas',
              style: theme.textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
                color: isDark ? ThemeDesign.textDark : ThemeDesign.textLight,
              ),
            ),
            const SizedBox(height: 12),

            // 🎠 Carrossel de Bikes
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: const [
                  _BikeCard(
                    imageUrl:
                        'https://lh3.googleusercontent.com/aida-public/AB6AXuCCFHVptGyPPjLWdBXzaRSePqDmOiv-rg7r9STJIugNx2h5hViPfLLP2kYq3-aD6ewz8QOGjWaK3h5uo3kuzQyuYZUlcZ6mRn-PjYuaA01zQngrdw8Nzy6OkPPJz__qBamYVZYlsciHsvXDXBTCD_UDtyENEcO21fu-plXsAgIkRGKI4_T4DkOxqRK32G4qHwuNnwKyTn6OjmxekH08wuMJn4U_QTr_hJc5uKxSY0FzyVYLl5DOVNwceVp1DLXmeXcxtKO4lrALAxI',
                    name: 'Caloi Elite Carbon',
                    detail: 'Corrente: 80% de vida útil',
                  ),
                  _BikeCard(
                    imageUrl:
                        'https://lh3.googleusercontent.com/aida-public/AB6AXuDW0wbsF-oCau06p2nzcZE8aca3MqHynniYsQnUo64m7-q5iEq-PRbSl6MQNyHf6QikGcjFluGMj5utxuxBupadkfmH3sNFzQJprj4QLiV7fG0xAGDSM71s1JqZPI_eZjnQGndy1VEb8ITB2qM1ETSn8JpnKalPBtEFwL2CzJUgpeshVgYzyX9tOjzTZynSgny-HQ-i53ljBJWpe_WXHvgMKMgSGXGV7mbVKUkctq-JbQOpcZJ2Rcuq6bui3b0VWAPMETQU9H0ftdo',
                    name: 'Trek Marlin 5',
                    detail: 'Pneus: 55% de vida útil',
                  ),
                  _BikeCard(
                    imageUrl:
                        'https://lh3.googleusercontent.com/aida-public/AB6AXuAkecdBp2Novrk4s3R9yNM_6d7QCCk03tpb0e-y3pszTCGh8iYk6LV4YVaOuOn48suxtPS2ddbznKCnE_eAjQ1iP88ig-NK6SCCuLbH0q0kfvSY8zU3IZg02-TdiKWZi2J4RUq9wQwO1ATuX6dntCnCWHvgoYcsVOhlRzmZyQ3gthN95rTic7zvuuQJbTd0QHmV1nMEfvp7YviuX6hat5xm-GhbO1Pe6J88NuAWaI0-N4CKJuPlf2cVmWXaw7Ua-u-Gk5020MhoWQs',
                    name: 'Specialized Tarmac',
                    detail: 'Freios: Revisão OK',
                  ),
                ],
              ),
            ),
          ],
        ),
      ),

      // ➕ Floating Action Button
      floatingActionButton: FloatingActionButton(
        backgroundColor: ThemeDesign.primary,
        onPressed: () {},
        child: const Icon(Icons.add, color: ThemeDesign.backgroundDark),
      ),
    );
  }
}

// -----------------------------------------------------------------------------
// 📊 Estatísticas
// -----------------------------------------------------------------------------
class _StatCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String value;
  final bool isDark;

  const _StatCard({
    required this.icon,
    required this.title,
    required this.value,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: isDark
            ? Colors.white.withOpacity(0.05)
            : Colors.grey.withOpacity(0.1),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                icon,
                size: 18,
                color: isDark ? Colors.grey[400] : Colors.grey[600],
              ),
              const SizedBox(width: 6),
              Text(
                title,
                style: TextStyle(
                  fontSize: 16,
                  color: isDark ? Colors.grey[300] : Colors.grey[700],
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            value,
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
              color: isDark ? Colors.white : Colors.black87,
            ),
          ),
        ],
      ),
    );
  }
}

// -----------------------------------------------------------------------------
// 🚲 Cartão de Bicicleta
// -----------------------------------------------------------------------------
class _BikeCard extends StatelessWidget {
  final String imageUrl;
  final String name;
  final String detail;

  const _BikeCard({
    required this.imageUrl,
    required this.name,
    required this.detail,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Container(
      width: 260,
      margin: const EdgeInsets.only(right: 16),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: isDark
            ? Colors.white.withOpacity(0.05)
            : Colors.grey.withOpacity(0.1),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: AspectRatio(
              aspectRatio: 16 / 9,
              child: Image.network(imageUrl, fit: BoxFit.cover),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            name,
            style: theme.textTheme.titleMedium?.copyWith(
              color: isDark ? Colors.white : Colors.black87,
            ),
          ),
          Text(
            detail,
            style: theme.textTheme.bodySmall?.copyWith(
              color: isDark ? Colors.grey[400] : Colors.grey[600],
            ),
          ),
          const SizedBox(height: 8),
          FilledButton.tonal(
            style: FilledButton.styleFrom(
              backgroundColor: ThemeDesign.primary.withOpacity(0.2),
              foregroundColor: ThemeDesign.primary,
            ),
            onPressed: () {},
            child: const Text('Ver Manutenção'),
          ),
        ],
      ),
    );
  }
}
