import 'package:flutter/material.dart';
import 'package:pedal_track_app/common/design/theme_design.dart';

class RecordsView extends StatefulWidget {
  const RecordsView({super.key});

  @override
  State<RecordsView> createState() => _RecordsViewState();
}

class _RecordsViewState extends State<RecordsView> {
  AppBar _appBarWidget() {
    return AppBar(
      backgroundColor: ThemeDesign.backgroundDark.withOpacity(0.9),
      centerTitle: true,
      title: const Text('Registros'),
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
        padding: const EdgeInsets.all(16),
        children: [
          // Seção: Adicionar registro
          Text(
            'Adicionar registro',
            style: TextStyle(
              fontFamily: ThemeDesign.fontDisplay,
              fontWeight: FontWeight.bold,
              fontSize: 18,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 16),

          _buildInputField('Distância (km)', theme),
          const SizedBox(height: 12),
          _buildInputField('Condição da estrada', theme),
          const SizedBox(height: 12),
          _buildDateField('Data', theme),

          const SizedBox(height: 8),
          Align(
            alignment: Alignment.centerRight,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: ThemeDesign.primary,
                foregroundColor: ThemeDesign.backgroundDark,
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 10,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              onPressed: () {},
              child: const Text(
                'Salvar',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
          ),

          const SizedBox(height: 32),

          // Seção: Histórico de passeios
          Text(
            'Histórico de passeios',
            style: TextStyle(
              fontFamily: ThemeDesign.fontDisplay,
              fontWeight: FontWeight.bold,
              fontSize: 18,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 16),

          // Tabs
          Row(
            children: [
              Expanded(
                child: Column(
                  children: [
                    Text(
                      'Lista',
                      style: TextStyle(
                        color: ThemeDesign.primary,
                        fontWeight: FontWeight.w600,
                        fontSize: 14,
                      ),
                    ),
                    Container(
                      margin: const EdgeInsets.only(top: 4),
                      height: 2,
                      color: ThemeDesign.primary,
                    ),
                  ],
                ),
              ),
              Expanded(
                child: Column(
                  children: [
                    Text(
                      'Gráfico',
                      style: TextStyle(
                        color: Colors.white60,
                        fontWeight: FontWeight.w500,
                        fontSize: 14,
                      ),
                    ),
                    Container(
                      margin: const EdgeInsets.only(top: 4),
                      height: 2,
                      color: Colors.transparent,
                    ),
                  ],
                ),
              ),
            ],
          ),

          const SizedBox(height: 8),
          const Divider(color: Colors.white12),

          // Lista de passeios
          _buildRideItem('Passeio 1', '2024-07-26', theme),
          _buildRideItem('Passeio 2', '2024-07-25', theme),
          _buildRideItem('Passeio 3', '2024-07-24', theme),
        ],
      ),
    );
  }

  Widget _buildInputField(String placeholder, ThemeDesign theme) {
    return TextField(
      style: const TextStyle(color: Colors.white),
      decoration: InputDecoration(
        hintText: placeholder,
        hintStyle: const TextStyle(color: Colors.white54),
        filled: true,
        fillColor: Colors.white.withOpacity(0.1),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 14,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }

  Widget _buildDateField(String label, ThemeDesign theme) {
    return TextField(
      readOnly: true,
      style: const TextStyle(color: Colors.white),
      decoration: InputDecoration(
        hintText: label,
        hintStyle: const TextStyle(color: Colors.white54),
        filled: true,
        fillColor: Colors.white.withOpacity(0.1),
        suffixIcon: const Icon(Icons.calendar_today, color: Colors.white54),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 14,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
      ),
      onTap: () async {
        // Implementar seleção de data aqui
      },
    );
  }

  Widget _buildRideItem(String title, String date, ThemeDesign theme) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 14),
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: Colors.white12)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w500,
                ),
              ),
              Text(
                date,
                style: const TextStyle(color: Colors.white54, fontSize: 13),
              ),
            ],
          ),
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.edit, color: Colors.white54, size: 22),
          ),
        ],
      ),
    );
  }
}
