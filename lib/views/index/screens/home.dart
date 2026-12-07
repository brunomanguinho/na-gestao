import 'package:flutter/material.dart';
import 'package:gestao/config/app_colors.dart';
import 'package:gestao/config/app_config.dart';
import 'package:gestao/ui/Components/FloatContainer/float_container.dart';
import 'package:gestao/views/index/components/ScreenHeader/screen_header.dart';
import 'package:gestao/views/index/components/UserOption/user_option.dart';
import 'package:gestao/views/index/models/model.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key, required this.onNavigate});

  final ValueChanged<int> onNavigate;

  List<Widget> FloatContainerInfo() {
    return [
      Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text("Atividades que precisam de sua atenção"),
              IconButton(
                onPressed: () {},
                icon: Icon(Icons.arrow_forward_outlined),
              ),
            ],
          ),
          Row(
            children: [
              Text(
                "12",
                style: TextStyle(
                  fontSize: 38,
                  color: AppColors.navy,
                  fontWeight: FontWeight(800),
                ),
              ),
              Text(" aprovações pendentes"),
            ],
          ),
          Divider(height: 5, indent: 5, endIndent: 5, color: Colors.grey),
          Padding(
            padding: EdgeInsets.only(top: 8),
            child: Text(
              "5 pagamentos > 3 Reembolsos",
              style: TextStyle(fontSize: 10),
            ),
          ),
        ],
      ),
    ];
  }

  @override
  State<HomeScreen> createState() => _HomeScreen();
}

class _HomeScreen extends State<HomeScreen> {
  late Future<List<Home>> _futurePendencias;

  @override
  void initState() {
    super.initState();
    _futurePendencias = ViewHome().getPendencias();
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          ScreenHeader(title: AppConfig.appName),

          FloatContainer(onTap: () {}, children: widget.FloatContainerInfo()),

          Padding(
            padding: EdgeInsets.only(left: 18, right: 30),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "SUAS PENDÊNCIAS",
                  style: TextStyle(fontSize: 9, letterSpacing: 2),
                ),
                SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Aprovações",
                      style: TextStyle(
                        color: AppColors.textColor,
                        fontSize: 18,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    Text("Ver todas ->"),
                  ],
                ),
              ],
            ),
          ),

          Padding(
            padding: EdgeInsets.all(20),
            child: FutureBuilder<List<Home>>(
              future: _futurePendencias,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }

                if (snapshot.hasError) {
                  return const Center(
                    child: Text("Erro ao carregar pendências"),
                  );
                }

                final List<Home> pendencias = snapshot.data ?? [];

                if (pendencias.isEmpty) {
                  return const Center(
                    child: Text("Nenhuma pendência encontrada"),
                  );
                }

                return GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: pendencias.length,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    mainAxisExtent: 180,
                    crossAxisSpacing: 8,
                    mainAxisSpacing: 8,
                  ),
                  itemBuilder: (context, index) {
                    final Home item = pendencias[index];

                    return UserOption(
                      title: item.Descricao,
                      subtitle: item.subtitle,
                      icon: item.icon,
                      badge: item.Quantidade,
                      color: item.color,
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
