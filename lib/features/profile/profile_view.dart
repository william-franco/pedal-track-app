import 'package:flutter/material.dart';
import 'package:pedal_track_app/common/design/theme_design.dart';

class ProfileView extends StatefulWidget {
  const ProfileView({super.key});

  @override
  State<ProfileView> createState() => _ProfileViewState();
}

class _ProfileViewState extends State<ProfileView> {
  AppBar _appBarWidget(BuildContext context) {
    return AppBar(
      backgroundColor: ThemeDesign.backgroundDark.withOpacity(0.9),
      centerTitle: true,
      title: const Text(
        'Perfil',
        style: TextStyle(fontWeight: FontWeight.bold),
      ),
      toolbarHeight: 60,
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    Color bgLight = const Color(0xFFF6F8F7);
    Color bgDark = const Color(0xFF122017);
    Color primary = const Color(0xFF38E07B);

    return Scaffold(
      backgroundColor: ThemeDesign.backgroundDark,
      appBar: _appBarWidget(context),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 600),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                // Avatar e nome
                const SizedBox(height: 24),
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    CircleAvatar(
                      radius: 64,
                      backgroundImage: const NetworkImage(
                        "https://lh3.googleusercontent.com/aida-public/AB6AXuBc6xCoMVvcUudZuYrDEI47vgMdMLvNxFaMiClXTCde1RLQmY55FLAFEinbkd4gtfzzsij4vbtKXCqIgLxfAVPX45DYEsaqEqzDa6pt7Qulq72uc0kDpXxEqU5Hajr_wPT_r498WU8kTUT9fbx8zg5H35Km29mUSE7dOKDuwz2_pqgkmUq5auXlmEVV6_DUDysGEhbYW3539GQRVrnJWLlYKT41s_p0Ka27X3cZb5gGDLQxAMpaBhByQAFDLU2ZaAsBfp4laldQ7Zw",
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      "Ciclano de Tal",
                      style: theme.textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: isDark ? Colors.white : Colors.black,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      "ciclano@email.com",
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: isDark
                            ? Colors.grey.shade400
                            : Colors.grey.shade600,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 32),

                // Seção: Editar perfil
                _buildSectionCard(
                  context,
                  items: [
                    _buildListTile(
                      icon: Icons.edit,
                      text: "Editar Perfil",
                      primary: primary,
                      isDark: isDark,
                      onTap: () {},
                    ),
                  ],
                ),

                const SizedBox(height: 24),

                // Seção: Configurações
                _buildSectionTitle("CONFIGURAÇÕES", isDark),
                _buildSectionCard(
                  context,
                  items: [
                    _buildListTile(
                      icon: Icons.notifications,
                      text: "Notificações de Manutenção",
                      primary: primary,
                      isDark: isDark,
                      onTap: () {},
                    ),
                  ],
                ),

                const SizedBox(height: 24),

                // Seção: Conta e segurança
                _buildSectionTitle("CONTA E SEGURANÇA", isDark),
                _buildSectionCard(
                  context,
                  items: [
                    _buildListTile(
                      icon: Icons.lock_person,
                      text: "Privacidade e Segurança",
                      primary: primary,
                      isDark: isDark,
                      onTap: () {},
                    ),
                    const Divider(height: 1),
                    _buildListTile(
                      icon: Icons.help,
                      text: "Ajuda e Suporte",
                      primary: primary,
                      isDark: isDark,
                      onTap: () {},
                    ),
                  ],
                ),

                const SizedBox(height: 24),

                // Botão encerrar sessão
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.red.withOpacity(0.1),
                      foregroundColor: Colors.red,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                      elevation: 0,
                    ),
                    onPressed: () {},
                    icon: const Icon(Icons.logout),
                    label: const Text(
                      "Encerrar Sessão",
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
                const SizedBox(height: 24),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title, bool isDark) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Padding(
        padding: const EdgeInsets.only(left: 4, bottom: 6),
        child: Text(
          title,
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w500,
            color: isDark ? Colors.grey.shade400 : Colors.grey.shade600,
          ),
        ),
      ),
    );
  }

  Widget _buildSectionCard(
    BuildContext context, {
    required List<Widget> items,
  }) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Container(
      decoration: BoxDecoration(
        color: isDark ? Colors.grey.shade800 : Colors.grey.shade200,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(children: items),
    );
  }

  Widget _buildListTile({
    required IconData icon,
    required String text,
    required Color primary,
    required bool isDark,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        child: Row(
          children: [
            Container(
              height: 40,
              width: 40,
              decoration: BoxDecoration(
                color: primary.withOpacity(0.2),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Icon(icon, color: primary),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Text(
                text,
                style: TextStyle(
                  fontWeight: FontWeight.w500,
                  color: isDark ? Colors.white : Colors.black,
                ),
              ),
            ),
            Icon(
              Icons.chevron_right,
              color: isDark ? Colors.grey.shade500 : Colors.grey.shade400,
            ),
          ],
        ),
      ),
    );
  }
}
