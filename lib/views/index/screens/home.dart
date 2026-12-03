import 'package:flutter/material.dart';
import 'package:gestao/config/app_colors.dart';
import 'package:gestao/config/app_config.dart';
import 'package:gestao/ui/Components/FloatContainer/float_container.dart';
import 'package:gestao/views/index/components/ScreenHeader/screen_header.dart';
import 'package:gestao/views/index/components/UserOption/user_option.dart';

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
            padding: EdgeInsetsGeometry.all(20),
            child: GridView.count(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: 2,
              mainAxisExtent: 180,
              crossAxisSpacing: 8,
              mainAxisSpacing: 8,
              children: [
                UserOption(
                  title: "Pagamentos",
                  subtitle: "Aguardando aprovação",
                  color: Colors.indigo,
                  icon: Icons.payment,
                  badge: 12,
                ),
                UserOption(
                  title: "Reembolsos",
                  subtitle: "Aguardando aprovação",
                  icon: Icons.monetization_on,
                  badge: 2,
                  color: Colors.amber,
                ),
                UserOption(
                  title: "Aprovação de horas",
                  subtitle: "Aguardando aprovação",
                  icon: Icons.alarm,
                  badge: 32,
                  color: Colors.redAccent,
                ),
                UserOption(
                  title: "Medições de P.J.",
                  subtitle: "Sem ações a realizar",
                  icon: Icons.document_scanner,
                  badge: 0,
                  color: Colors.deepPurple,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
