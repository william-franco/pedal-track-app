import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:pedal_track_app/common/design/theme_design.dart';

class BikeDetailsView extends StatefulWidget {
  const BikeDetailsView({super.key});

  @override
  State<BikeDetailsView> createState() => _BikeDetailsViewState();
}

class _BikeDetailsViewState extends State<BikeDetailsView> {
  AppBar _appBarWidget() {
    return AppBar(
      backgroundColor: ThemeDesign.backgroundDark.withOpacity(0.9),
      centerTitle: true,
      title: const Text(''),
      toolbarHeight: 60,
      leading: IconButton(
        icon: Icon(Icons.arrow_back_ios_new_outlined),
        onPressed: () {
          context.pop();
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: theme.colorScheme.surface,
      appBar: _appBarWidget(),

      // CONTEÚDO PRINCIPAL
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(vertical: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Imagem e informações da bicicleta
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                children: [
                  const SizedBox(height: 8),
                  Container(
                    width: 128,
                    height: 128,
                    decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                      image: DecorationImage(
                        fit: BoxFit.cover,
                        image: NetworkImage(
                          'https://lh3.googleusercontent.com/aida-public/AB6AXuBB6Dm4c-82b7ZN-SHffNuZndkgTZAQIj7t2oHf_YqG-6xHisbie6uSsP-wMa6XJUFFljnhtHLTQiHlPsf8YyUNkhvyrH33smlzq-BFmN94JcazrpzprFAXyUSExg_hLFoqkvFChc38ItbMGK-l845ZKNA7TM2jn2uPGwac66a2jq_-4fElxcw9R1_8k_IX-yG6QrPv57pLm3u3FUNvnQ6e6C0ZHEzWmrHJMwSpgRLqtiiIr1J-ORpKxHGxcYGZjKEdHIQyWu3rXOM',
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    'Bicicleta de Estrada',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 22),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Marca: Trek, Modelo: Domane SL 5',
                    style: TextStyle(
                      color: isDark ? Colors.grey[400] : Colors.grey[700],
                    ),
                  ),
                  Text(
                    'Quilometragem: 5,200 km',
                    style: TextStyle(
                      color: isDark ? Colors.grey[400] : Colors.grey[700],
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // HISTÓRICO DE USO
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: Text(
                'Histórico de Uso',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
              ),
            ),
            const SizedBox(height: 12),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                children: [
                  _buildStatCard(
                    title: 'Distância Percorrida',
                    value: '1,200 km',
                    subtitle: 'Últimos 12 meses',
                    delta: '+15%',
                    deltaColor: Colors.green,
                    chart: _buildLineChart(),
                  ),
                  const SizedBox(height: 12),
                  _buildStatCard(
                    title: 'Condição da Bicicleta',
                    value: '95%',
                    subtitle: 'Últimos 6 meses',
                    delta: '-5%',
                    deltaColor: Colors.red,
                    chart: _buildBarChart(),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // MANUTENÇÃO
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: Text(
                'Manutenção',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
              ),
            ),
            const SizedBox(height: 12),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                children: [
                  _buildMaintenanceTile(
                    icon: Icons.build_circle_outlined,
                    title: 'Manutenção Completa',
                    subtitle: '20 de Julho de 2024',
                  ),
                  const SizedBox(height: 8),
                  _buildMaintenanceTile(
                    icon: Icons.warning_amber_rounded,
                    title: 'Alerta de Manutenção',
                    subtitle: 'Próxima em 150 km',
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  // 📊 Cartão de estatísticas
  Widget _buildStatCard({
    required String title,
    required String value,
    required String subtitle,
    required String delta,
    required Color deltaColor,
    required Widget chart,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.05),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey.withOpacity(0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontWeight: FontWeight.w500,
              color: Colors.grey,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            value,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 28),
          ),
          const SizedBox(height: 4),
          Row(
            children: [
              Text(
                subtitle,
                style: const TextStyle(fontSize: 13, color: Colors.grey),
              ),
              const SizedBox(width: 8),
              Text(
                delta,
                style: TextStyle(
                  color: deltaColor,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          SizedBox(height: 100, child: chart),
        ],
      ),
    );
  }

  // 📈 Gráfico de linha simplificado
  Widget _buildLineChart() {
    return Container(
      alignment: Alignment.bottomCenter,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            ThemeDesign.primary.withOpacity(0.3),
            ThemeDesign.primary.withOpacity(0.05),
          ],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
      ),
      child: CustomPaint(painter: _LinePainter(), child: Container()),
    );
  }

  // 📊 Gráfico de barras
  Widget _buildBarChart() {
    final heights = [40.0, 90.0, 20.0, 30.0, 80.0, 100.0];
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: heights
          .map(
            (h) => Container(
              width: 16,
              height: h,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(4),
                color: ThemeDesign.primary.withOpacity(h == 100 ? 1 : 0.4),
              ),
            ),
          )
          .toList(),
    );
  }

  // 🔧 Itens de manutenção
  Widget _buildMaintenanceTile({
    required IconData icon,
    required String title,
    required String subtitle,
  }) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: Colors.white.withOpacity(0.05),
      ),
      child: Row(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: ThemeDesign.primary.withOpacity(0.2),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: ThemeDesign.primary, size: 28),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 15,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  subtitle,
                  style: const TextStyle(fontSize: 13, color: Colors.grey),
                ),
              ],
            ),
          ),
          const Icon(
            Icons.arrow_forward_ios_rounded,
            size: 18,
            color: Colors.grey,
          ),
        ],
      ),
    );
  }
}

// 🎨 Desenha curva do gráfico
class _LinePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = ThemeDesign.primary
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3
      ..strokeCap = StrokeCap.round;

    final path = Path();
    final points = [
      Offset(0, size.height * 0.7),
      Offset(size.width * 0.1, size.height * 0.3),
      Offset(size.width * 0.25, size.height * 0.4),
      Offset(size.width * 0.4, size.height * 0.6),
      Offset(size.width * 0.55, size.height * 0.3),
      Offset(size.width * 0.7, size.height * 0.9),
      Offset(size.width * 0.9, size.height * 0.2),
      Offset(size.width, size.height * 0.5),
    ];

    path.moveTo(points.first.dx, points.first.dy);
    for (var i = 1; i < points.length; i++) {
      path.lineTo(points[i].dx, points[i].dy);
    }

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
