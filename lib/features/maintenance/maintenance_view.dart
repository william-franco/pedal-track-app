import 'package:flutter/material.dart';
import 'package:pedal_track_app/common/design/theme_design.dart';

class MaintenanceView extends StatefulWidget {
  const MaintenanceView({super.key});

  @override
  State<MaintenanceView> createState() => _MaintenanceViewState();
}

class _MaintenanceViewState extends State<MaintenanceView> {
  AppBar _appBarWidget() {
    return AppBar(
      backgroundColor: ThemeDesign.backgroundDark.withOpacity(0.9),
      centerTitle: true,
      title: const Text('Manutenção'),
      toolbarHeight: 60,
    );
  }

  final theme = ThemeDesign();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ThemeDesign.backgroundDark,
      appBar: _appBarWidget(),
      body: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        children: [
          const SizedBox(height: 24),
          Text(
            'Itens de manutenção',
            style: TextStyle(
              fontFamily: ThemeDesign.fontDisplay,
              fontWeight: FontWeight.bold,
              fontSize: 22,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 16),

          // Lista de Itens de Manutenção
          _buildMaintenanceItem(
            icon: Icons.build,
            title: 'Freios',
            status: 'Pendente',
            statusColor: Colors.white70,
            date: '12/05/2024',
            theme: theme,
          ),
          _buildMaintenanceItem(
            icon: Icons.link,
            title: 'Corrente',
            status: 'Concluída',
            statusColor: ThemeDesign.primary,
            date: '01/05/2024',
            theme: theme,
          ),
          _buildMaintenanceItem(
            icon: Icons.tire_repair,
            title: 'Pneus',
            status: 'Pendente',
            statusColor: Colors.white70,
            date: '10/05/2024',
            theme: theme,
          ),
          _buildMaintenanceItem(
            icon: Icons.settings_input_component,
            title: 'Suspensão',
            status: 'Concluída',
            statusColor: ThemeDesign.primary,
            date: '05/05/2024',
            theme: theme,
          ),

          const SizedBox(height: 32),
          Text(
            'Alertas de manutenção',
            style: TextStyle(
              fontFamily: ThemeDesign.fontDisplay,
              fontWeight: FontWeight.bold,
              fontSize: 22,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 16),

          // Alertas de Manutenção
          _buildAlertItem(
            icon: Icons.build,
            title: 'Freios',
            status: 'Pendente',
            type: 'Troca de pastilhas',
            statusColor: Colors.white70,
            theme: theme,
          ),
          _buildAlertItem(
            icon: Icons.link,
            title: 'Corrente',
            status: 'Concluída',
            type: 'Lubrificação',
            statusColor: ThemeDesign.primary,
            theme: theme,
          ),
        ],
      ),
    );
  }

  Widget _buildMaintenanceItem({
    required IconData icon,
    required String title,
    required String status,
    required Color statusColor,
    required String date,
    required ThemeDesign theme,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.05),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Container(
                height: 48,
                width: 48,
                decoration: BoxDecoration(
                  color: ThemeDesign.primary.withOpacity(0.2),
                  shape: BoxShape.circle,
                ),
                child: Icon(icon, color: ThemeDesign.primary, size: 24),
              ),
              const SizedBox(width: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ),
                  Text(
                    status,
                    style: TextStyle(fontSize: 13, color: statusColor),
                  ),
                ],
              ),
            ],
          ),
          Text(
            date,
            style: const TextStyle(color: Colors.white60, fontSize: 13),
          ),
        ],
      ),
    );
  }

  Widget _buildAlertItem({
    required IconData icon,
    required String title,
    required String status,
    required String type,
    required Color statusColor,
    required ThemeDesign theme,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.05),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Container(
            height: 48,
            width: 48,
            decoration: BoxDecoration(
              color: ThemeDesign.primary.withOpacity(0.2),
              shape: BoxShape.circle,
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
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                Text(
                  'Status: $status',
                  style: TextStyle(color: statusColor, fontSize: 13),
                ),
                Text(
                  'Tipo: $type',
                  style: const TextStyle(color: Colors.white60, fontSize: 13),
                ),
              ],
            ),
          ),
          const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.white54),
        ],
      ),
    );
  }
}
