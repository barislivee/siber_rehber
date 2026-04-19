import 'package:flutter/material.dart';
import '../models/tool_model.dart';
import 'detail_page.dart'; 

class ListPage extends StatelessWidget {
  const ListPage({super.key});

  @override
  Widget build(BuildContext context) {
    final List<CyberTool> tools = [
      CyberTool(
        name: 'Nmap',
        description: 'Ağ keşfi ve güvenlik denetimi aracı.',
        imageUrl: 'https://cdn-icons-png.flaticon.com/512/2850/2850785.png', 
        detailedInfo: 'Nmap (Network Mapper), ağları taramak ve hangi cihazların çalıştığını, hangi portların açık olduğunu bulmak için kullanılan açık kaynaklı bir araçtır. Sistem yöneticileri ağ envanteri çıkarmak için sıkça kullanır.',
      ),
      CyberTool(
        name: 'Wireshark',
        description: 'Ağ protokolü analizatörü.',
        imageUrl: 'https://cdn-icons-png.flaticon.com/512/2850/2850780.png',
        detailedInfo: 'Wireshark, ağdaki paketleri anlık olarak yakalayıp incelemenizi sağlar. Ağ sorunlarını gidermek, analiz yapmak ve iletişim protokollerini incelemek için vazgeçilmezdir.',
      ),
      CyberTool(
        name: 'Metasploit',
        description: 'Gelişmiş sızma testi (penetration testing) platformu.',
        imageUrl: 'https://cdn-icons-png.flaticon.com/512/2850/2850794.png',
        detailedInfo: 'Metasploit Framework, güvenlik açıklarını bulmak ve sömürmek (exploit) için kullanılır. Sistemlerin zafiyetlerini test etmek amacıyla etik hackerlar tarafından yaygın olarak tercih edilir.',
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Siber Araçlar'),
      ),
      body: ListView.builder( 
        itemCount: tools.length,
        itemBuilder: (context, index) {
          final tool = tools[index];
          
          return InkWell( 
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => DetailPage(selectedTool: tool),
                ),
              );
            },
            child: Container(
              margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(10),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withValues(alpha: 0.2),
                    blurRadius: 5,
                    offset: const Offset(0, 3),
                  ),
                ],
              ),
              child: Row( 
                children: [
                  Image.network(
                    tool.imageUrl,
                    width: 60,
                    height: 60,
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          tool.name,
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          tool.description,
                          style: const TextStyle(
                            fontSize: 14,
                            color: Colors.blueGrey,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const Icon(Icons.arrow_forward_ios, color: Colors.blueGrey, size: 16),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}