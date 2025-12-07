import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:pedal_track_app/common/design/theme_design.dart';
import 'package:pedal_track_app/features/bikes/bike_routes.dart';

class BikesView extends StatefulWidget {
  const BikesView({super.key});

  @override
  State<BikesView> createState() => _BikesViewState();
}

class _BikesViewState extends State<BikesView> {
  AppBar _appBarWidget() {
    return AppBar(
      backgroundColor: ThemeDesign.backgroundDark.withOpacity(0.9),
      centerTitle: true,
      title: const Text('Minhas Bicicletas'),
      toolbarHeight: 60,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ThemeDesign.backgroundDark,
      appBar: _appBarWidget(),

      // Conteúdo principal
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildBikeCard(
            title: 'Bicicleta de Estrada',
            subtitle: 'Próxima manutenção: 200km',
            imageUrl:
                'https://lh3.googleusercontent.com/aida-public/AB6AXuD7DuTSagyLLX06GBmWmCVZU8RJSFgxR8kqvzqsoqB2jG2QY7EvNCpBzBmTQOP_BJrFMA7YafJFBlkU8CXDIcQvbVqcWD7ynlfeSEBUsBsBD-Q8tlHISrcSJUWmW3tdwiE-9ShZpplTVvxhcrbsUroIpUF0eOJgq-U2MeICDCTq-YYyTwRbSaVcFaOIYEOHhzrgV2-V2Q0piwHMaz5htWOrYhfD7lk35ndMe4lKPvONuhVAcNvOznkH8H8iLctB1BWz1gor7vZrEbM',
            alert: 'Alerta: Verificação de freios',
          ),
          const SizedBox(height: 12),
          _buildBikeCard(
            title: 'Mountain Bike',
            subtitle: 'Próxima manutenção: 150km',
            imageUrl:
                'https://lh3.googleusercontent.com/aida-public/AB6AXuBiXuFkGh4Ks4CdVmoTYFU33S7oCnHUheRdCO245u3_gMOwldWHszZbXQjQriQLyWsGL1sB3aoAj06YLixkW_kMVhJXHCreBOKzoqUJM5lfGN8O0-jRCnXCMC__gE7lp6fRrn8Up6cy8Zfcwr-1yfw9JKzfRDh6bfUoS5kWJFwV980lulDhTDGSFnDHGdYEB7UxZGO3s5D7tdmdEkizscaRdb0MqDPauaM1nZ2WxnSLX4mjOeHrvfpaMX9Dm4NBcUyW5WrRW3cpLYI',
          ),
          const SizedBox(height: 12),
          _buildBikeCard(
            title: 'Bicicleta Urbana',
            subtitle: 'Próxima manutenção: 300km',
            imageUrl:
                'https://lh3.googleusercontent.com/aida-public/AB6AXuAjvBDfPy74dg-6sExMdFyNfcg6ndDAm1kH-DUIUyhYx5FC-u3wyCbbrDnsN21UKzpVBh5Hnby72l4Sikrk3kwYuLFstG_efhU0r0uxCp6QjwiySGA3CGmtZBVm1xiGS9xM6Dicipfy9XMedQyp5aRR4sGeYBm-6OMrWKGotKNLPY5eUuhangSPu-o6RxCPVuzMUSZCLNYH9ql30bRhkbZXDjb4H9PIIGeun49Vc9pD1p1DFEKL7mSBpWwfgMcGCC9O6DdY2pOfa7A',
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: ThemeDesign.primary,
        onPressed: () {},
        // style: ElevatedButton.styleFrom(
        //   backgroundColor: ThemeDesign.primary,
        //   shape: const CircleBorder(),
        //   padding: const EdgeInsets.all(10),
        //   elevation: 0,
        // ),
        child: const Icon(Icons.add, color: Colors.black),
      ),
    );
  }

  // 📦 Card de bicicleta
  Widget _buildBikeCard({
    required String title,
    required String subtitle,
    required String imageUrl,
    String? alert,
  }) {
    return GestureDetector(
      onTap: () {
        context.push(BikeRoutes.bikeDetail);
      },
      child: Container(
        decoration: BoxDecoration(
          color: Colors.transparent,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 4),
          ],
        ),
        child: Card(
          elevation: 0,
          color: Colors.transparent,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          child: Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.05),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: Image.network(
                        imageUrl,
                        width: 70,
                        height: 70,
                        fit: BoxFit.cover,
                      ),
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
                              fontSize: 16,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            subtitle,
                            style: const TextStyle(
                              fontSize: 13,
                              color: Colors.grey,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                if (alert != null) ...[
                  const SizedBox(height: 10),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.red.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: Colors.red.withOpacity(0.5)),
                    ),
                    child: Row(
                      children: [
                        const Icon(
                          Icons.warning_amber_rounded,
                          size: 18,
                          color: Colors.red,
                        ),
                        const SizedBox(width: 6),
                        Expanded(
                          child: Text(
                            alert,
                            style: const TextStyle(
                              color: Colors.red,
                              fontWeight: FontWeight.w500,
                              fontSize: 13,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
