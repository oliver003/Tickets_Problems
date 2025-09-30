import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:fl_chart/fl_chart.dart';

class AdminPanel extends StatelessWidget {
  const AdminPanel({super.key});

  Future<Map<String, dynamic>> obtenerTicketsPorDiaSemana() async {
    final now = DateTime.now();
    final inicioSemana = now.subtract(Duration(days: now.weekday - 1));
    final finSemana = inicioSemana.add(const Duration(days: 6));

    final snapshot = await FirebaseFirestore.instance
        .collection('Registro-Tickets')
        .where('Fecha', isGreaterThanOrEqualTo: Timestamp.fromDate(inicioSemana))
        .where('Fecha', isLessThanOrEqualTo: Timestamp.fromDate(finSemana))
        .get();

    Map<String, int> conteo = {
      'Lun': 0, 'Mar': 0, 'Mié': 0, 'Jue': 0, 'Vie': 0, 'Sáb': 0, 'Dom': 0,
    };

    for (var doc in snapshot.docs) {
      DateTime fecha = (doc['Fecha'] as Timestamp).toDate();
      switch (fecha.weekday) {
        case DateTime.monday: conteo['Lun'] = conteo['Lun']! + 1; break;
        case DateTime.tuesday: conteo['Mar'] = conteo['Mar']! + 1; break;
        case DateTime.wednesday: conteo['Mié'] = conteo['Mié']! + 1; break;
        case DateTime.thursday: conteo['Jue'] = conteo['Jue']! + 1; break;
        case DateTime.friday: conteo['Vie'] = conteo['Vie']! + 1; break;
        case DateTime.saturday: conteo['Sáb'] = conteo['Sáb']! + 1; break;
        case DateTime.sunday: conteo['Dom'] = conteo['Dom']! + 1; break;
      }
    }

    int totalSemana = conteo.values.reduce((a, b) => a + b);

    return {
      'conteo': conteo,
      'total': totalSemana,
    };
  }

  Widget _buildGraficoSemanal(Map<String, int> datos, int totalSemana) {
    final dias = ['Lun', 'Mar', 'Mié', 'Jue', 'Vie', 'Sáb', 'Dom'];

    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        children: [
          SizedBox(
            height: 240,
            child: BarChart(
              BarChartData(
                alignment: BarChartAlignment.spaceAround,
                maxY: (datos.values.isEmpty ? 5 : datos.values.reduce((a, b) => a > b ? a : b).toDouble() + 2),
                barTouchData: BarTouchData(enabled: true),
                titlesData: FlTitlesData(
                  leftTitles: AxisTitles(sideTitles: SideTitles(showTitles: true)),
                  bottomTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      getTitlesWidget: (value, meta) {
                        final index = value.toInt();
                        return Text(dias[index], style: const TextStyle(fontSize: 12));
                      },
                    ),
                  ),
                ),
                barGroups: List.generate(7, (i) {
                  final day = dias[i];
                  final value = datos[day] ?? 0;

                  return BarChartGroupData(
                    x: i,
                    barRods: [
                      BarChartRodData(toY: value.toDouble(), color: Colors.blue, width: 20),
                    ],
                    showingTooltipIndicators: [0],
                    barsSpace: 4,
                  );
                }),
              ),
            ),
          ),
          const SizedBox(height: 12),
          Text("Total de Tickets esta semana: $totalSemana"),
        ],
      ),
    );
  }

  Widget _buildTicketList(String estado) {
    return StreamBuilder(
      stream: FirebaseFirestore.instance
          .collection('Registro-Tickets')
          .where('Status', isEqualTo: estado)
          .snapshots(),
      builder: (context, snapshot) {
        if (!snapshot.hasData) {
          return const Center(child: CircularProgressIndicator());
        }

        if (snapshot.data!.docs.isEmpty) {
          return Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text("No hay tickets $estado"),
          );
        }

        return ListView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: snapshot.data!.docs.length,
          itemBuilder: (context, index) {
            DocumentSnapshot document = snapshot.data!.docs[index];
            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
              child: Card(
                child: ListTile(
                  title: Text(document['Asunto']),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Nombre: ${document['Nombre']}'),
                      Text('Correo: ${document['Correo']}'),
                      Text('Descripción: ${document['Descripcion']}'),
                      Text('Status: ${document['Status']}'),
                      Text('Fecha: ${document['Fecha'].toDate().toString()}'),
                    ],
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: const Text("Panel de Administrador"),
      ),
      body: ListView(
        children: [
          ExpansionTile(
            title: const Center(
              child: Text(
                "📊 Detalles Avanzados",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
              ),
            ),
            children: [
              FutureBuilder<Map<String, dynamic>>(
                future: obtenerTicketsPorDiaSemana(),
                builder: (context, snapshot) {
                  if (!snapshot.hasData) {
                    return const Center(child: CircularProgressIndicator());
                  }

                  final conteo = snapshot.data!['conteo'] as Map<String, int>;
                  final total = snapshot.data!['total'] as int;

                  return Column(
                    children: [
                      const Text(
                        "🗓️ Estadísticas Semanales",
                        style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                      _buildGraficoSemanal(conteo, total),
                      const SizedBox(height: 16),
                      const Text(
                        "🗓️ Estadísticas Mensuales",
                        style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                      const EstadisticasMensuales(),
                    ],
                  );
                },
              ),
            ],
          ),
          ExpansionTile(
            title: const Center(child: Text("Tickets Pendientes", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20))),
            children: [_buildTicketList("Pendiente")],
          ),
          ExpansionTile(
            title: const Center(child: Text("Tickets Cerrados", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20))),
            children: [_buildTicketList("Cerrado")],
          ),
          ExpansionTile(
            title: const Center(child: Text("Tickets Suspendidos", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20))),
            children: [_buildTicketList("Suspendido")],
          ),
        ],
      ),
    );
  }
}

class EstadisticasMensuales extends StatefulWidget {
  const EstadisticasMensuales({super.key});

  @override
  State<EstadisticasMensuales> createState() => _EstadisticasMensualesState();
}

class _EstadisticasMensualesState extends State<EstadisticasMensuales> {
  String mesSeleccionado = DateTime.now().month.toString();

  Map<String, int> conteo = {
    'Pendiente': 0,
    'Cerrado': 0,
    'Suspendido': 0,
  };

  final List<String> meses = ['1', '2', '3', '4', '5', '6','7', '8', '9', '10', '11', '12'];
  final List<String> nombresMeses = [
    'Enero', 'Febrero', 'Marzo', 'Abril', 'Mayo', 'Junio',
    'Julio', 'Agosto', 'Septiembre', 'Octubre', 'Noviembre', 'Diciembre'
  ];

  @override
  void initState() {
    super.initState();
    cargarDatos();
  }

  Future<void> cargarDatos() async {
    int mes = int.parse(mesSeleccionado);
    DateTime now = DateTime.now();
    DateTime inicio = DateTime(now.year, mes, 1);
    DateTime fin = DateTime(now.year, mes + 1, 1).subtract(const Duration(days: 1));

    QuerySnapshot snapshot = await FirebaseFirestore.instance
        .collection('Registro-Tickets')
        .where('Fecha', isGreaterThanOrEqualTo: Timestamp.fromDate(inicio))
        .where('Fecha', isLessThanOrEqualTo: Timestamp.fromDate(fin))
        .get();

    Map<String, int> nuevosConteos = {
      'Pendiente': 0,
      'Cerrado': 0,
      'Suspendido': 0,
    };

    for (var doc in snapshot.docs) {
      String estado = doc['Status'];
      if (nuevosConteos.containsKey(estado)) {
        nuevosConteos[estado] = nuevosConteos[estado]! + 1;
      }
    }

    setState(() {
      conteo = nuevosConteos;
    });
  }

  @override
  Widget build(BuildContext context) {
    int total = conteo.values.reduce((a, b) => a + b);

    return Column(
      children: [
        const SizedBox(height: 10),
        DropdownButton<String>(
          value: mesSeleccionado,
          items: meses.map((mes) {
            return DropdownMenuItem(
              value: mes,
              child: Text(nombresMeses[int.parse(mes) - 1]),
            );
          }).toList(),
          onChanged: (value) {
            setState(() {
              mesSeleccionado = value!;
              cargarDatos();
            });
          },
        ),
         SizedBox(height: 350,
          child: PieChart(
            PieChartData(
              sectionsSpace: 8,
              centerSpaceRadius: 50,
              sections: [
                PieChartSectionData(
                  value: conteo['Pendiente']?.toDouble() ?? 0,
                  color: Colors.orange,
                  title: '${conteo['Pendiente']} Pendientes',
                ),
                PieChartSectionData(
                  value: conteo['Cerrado']?.toDouble() ?? 0,
                  color: Colors.green,
                  title: '${conteo['Cerrado']} Cerrados',
                ),
                PieChartSectionData(
                  value: conteo['Suspendido']?.toDouble() ?? 0,
                  color: Colors.red,
                  title: '${conteo['Suspendido']} Suspendidos',
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 10),
        Text('Total de tickets en el mes: $total'),
      ],
    );
  }
}
