import 'package:flutter/material.dart';
import 'package:pedal_track_app/common/design/theme_design.dart';
import 'package:pedal_track_app/features/bottom/bottom_view_model.dart';

class BottomView extends StatelessWidget {
  final BottomViewModel bottomViewModel;
  final List<Widget> listOfViews;

  const BottomView({
    super.key,
    required this.bottomViewModel,
    required this.listOfViews,
  });

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: bottomViewModel,
      builder: (context, child) {
        return Scaffold(
          body: listOfViews.elementAt(bottomViewModel.bottomModel.indexTab),
          bottomNavigationBar: NavigationBar(
            backgroundColor: ThemeDesign.backgroundDark,
            selectedIndex: bottomViewModel.bottomModel.indexTab,
            animationDuration: const Duration(milliseconds: 600),
            onDestinationSelected: (int index) {
              bottomViewModel.updateIndexBottom(index);
            },
            destinations: const <NavigationDestination>[
              NavigationDestination(
                icon: Icon(Icons.home_outlined),
                label: 'Inicio',
              ),
              NavigationDestination(
                icon: Icon(Icons.pedal_bike_outlined),
                label: 'Bicicletas',
              ),
              NavigationDestination(
                icon: Icon(Icons.build_outlined),
                label: 'Manutenção',
              ),
              NavigationDestination(
                icon: Icon(Icons.history_outlined),
                label: 'Registros',
              ),
              NavigationDestination(
                icon: Icon(Icons.person_outline),
                label: 'Perfil',
              ),
            ],
          ),
        );
      },
    );
  }
}
