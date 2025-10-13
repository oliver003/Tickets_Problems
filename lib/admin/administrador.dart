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
                        return Text(dias[index], style: const TextStyle(fontSize: 12, color: Colors.white));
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
                      BarChartRodData(toY: value.toDouble(), color: Colors.blueAccent, width: 20, borderRadius: BorderRadius.circular(6)),
                    ],
                    showingTooltipIndicators: [0],
                    barsSpace: 4,
                  );
                }),
                gridData: FlGridData(show: false),
                borderData: FlBorderData(show: false),
              ),
            ),
          ),
          const SizedBox(height: 12),
          Text("Total de Tickets esta semana: $totalSemana",
            style: const TextStyle(
              color: Colors.white,
              fontSize: 16,
              fontWeight: FontWeight.w600,
            )
          ),
        ],
      ),
    );
  }

  Widget _buildTicketList(String estado) {
    return StreamBuilder(
      stream: FirebaseFirestore.instance
          .collection('Registro-Tickets')
          .where('Status', isEqualTo: estado)
          .orderBy('Fecha', descending: false) // Para cambiar su orden a true, editar el indice en Firestore Database. De lo contrario dara Error.
          .snapshots(),
      builder: (context, snapshot) {
        if (snapshot.hasError) return Text('Error: ${snapshot.error}', style: TextStyle(color: Colors.white));
        if (!snapshot.hasData) {
          return const Center(child: CircularProgressIndicator());
        }

        if (snapshot.data!.docs.isEmpty) {
          return Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text("No hay tickets $estado",
              style: const TextStyle(
                color: Colors.white70,
                fontStyle: FontStyle.italic,
              )
            ),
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
                color: const Color(0xFF233554),
                elevation: 4,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
                child: ListTile(
                  title: Text(document['Asunto'], style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Nombre: ${document['Nombre']}', style: const TextStyle(color: Colors.white70)),
                      Text('Correo: ${document['Correo']}', style: const TextStyle(color: Colors.white70)),
                      Text('Descripción: ${document['Descripcion']}', style: const TextStyle(color: Colors.white70)),
                      Text('Status: ${document['Status']}', style: const TextStyle(color: Colors.orangeAccent)),
                      Text('Fecha: ${document['Fecha'].toDate().toString().substring(0, 16)}', style: const TextStyle(color: Colors.white54)),
                    ],
                  ),
                  trailing: IconButton(
                    icon: const Icon(Icons.edit, color: Colors.blueAccent),
                    onPressed: () {
                      showDialog(
                        context: context,
                        builder: (context) {
                          String? status = document['Status'];
                          return AlertDialog(
                            backgroundColor: const Color(0xFF112240),
                            title: const Text('Editar Estado del Ticket', style: TextStyle(color: Colors.white)),
                            content: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                DropdownButtonFormField(
                                  value: status,
                                  dropdownColor: const Color(0xFF233554),
                                  style: const TextStyle(color: Colors.white),
                                  onChanged: (value) {
                                    status = value.toString();
                                  },
                                  items: const [
                                    DropdownMenuItem(
                                      value: 'Pendiente',
                                      child: Text('Pendiente'),
                                    ),
                                    DropdownMenuItem(
                                      value: 'Cerrado',
                                      child: Text('Cerrado'),
                                    ),
                                    DropdownMenuItem(
                                      value: 'Suspendido',
                                      child: Text('Suspendido'),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 10),
                                ElevatedButton(
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: Colors.blueAccent,
                                  ),
                                  onPressed: () {
                                    FirebaseFirestore.instance
                                        .collection('Registro-Tickets')
                                        .doc(document.id)
                                        .update({'Status': status});
                                    Navigator.pop(context);
                                  },
                                  child: const Text('Aceptar', style: TextStyle(color: Colors.white)),
                                ),
                              ],
                            ),
                          );
                        },
                      );
                    },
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
      backgroundColor: const Color.fromARGB(255, 10, 25, 47),
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 10, 25, 47),
        centerTitle: true,
        toolbarHeight: 100,
        automaticallyImplyLeading: false,
        title: GestureDetector(
          onTap: () {
            Navigator.pushNamed(context, '/');
          },
          child: SizedBox(
            height: 100,
            child: Image.asset(
              'assets/imagenes/Checkfix-logo-bg.png',
              fit: BoxFit.contain,
            ),
          ),
        ),
      ),
      body: ListView(
        children: [
          const Padding(
            padding: EdgeInsets.all(16.0),
            child: Text(
              'Panel de Administrador',
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
                color: Colors.white,
                letterSpacing: 1.2,
              ),
              textAlign: TextAlign.center,
            ),
          ),
          const SizedBox(height: 20),
          ExpansionTile(
            backgroundColor: const Color(0xFF112240),
            collapsedBackgroundColor: const Color(0xFF233554),
            iconColor: Colors.blueAccent,
            collapsedIconColor: Colors.white,
            title: const Center(
              child: Text(
                "📊 Detalles Avanzados",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 20,
                  color: Colors.white,
                ),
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
                        "📅 Estadísticas Semanales",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      _buildGraficoSemanal(conteo, total),
                      const SizedBox(height: 16),
                      const Text(
                        "🗓️ Estadísticas Mensuales",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      const EstadisticasMensuales(),
                    ],
                  );
                },
              ),
            ],
          ),
          ExpansionTile(
            backgroundColor: const Color(0xFF112240),
            collapsedBackgroundColor: const Color(0xFF233554),
            iconColor: Colors.orange,
            collapsedIconColor: Colors.white,
            title: const Center(
              child: Text(
                "🎟 Tickets Pendientes",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 20,
                  color: Colors.white,
                ),
              ),
            ),
            children: [_buildTicketList("Pendiente")],
          ),
          ExpansionTile(
            backgroundColor: const Color(0xFF112240),
            collapsedBackgroundColor: const Color(0xFF233554),
            iconColor: Colors.green,
            collapsedIconColor: Colors.white,
            title: const Center(
              child: Text(
                "🎞 Tickets Cerrados",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 20,
                  color: Colors.white,
                ),
              ),
            ),
            children: [_buildTicketList("Cerrado")],
          ),
          ExpansionTile(
            backgroundColor: const Color(0xFF112240),
            collapsedBackgroundColor: const Color(0xFF233554),
            iconColor: Colors.red,
            collapsedIconColor: Colors.white,
            title: const Center(
              child: Text(
                "🎫 Tickets Suspendidos",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 20,
                  color: Colors.white,
                ),
              ),
            ),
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
          style: const TextStyle(
            color: Colors.white,
            fontSize: 16,
          ),
          dropdownColor: Color(0xFF233554),
          value: mesSeleccionado,
          items: meses.map((mes) {
            return DropdownMenuItem(
              value: mes,
              child: Text(nombresMeses[int.parse(mes) - 1],
                style: const TextStyle(
                  color: Colors.white
                ),
              ),
            );
          }).toList(),
          onChanged: (value) {
            setState(() {
              mesSeleccionado = value!;
              cargarDatos();
            });
          },
        ),
         SizedBox(height: 250,
          child: PieChart(
            PieChartData(
              sectionsSpace: 8,
              centerSpaceRadius: 50,
              sections: [
                PieChartSectionData(
                  value: conteo['Pendiente']?.toDouble() ?? 0,
                  color: Colors.orange,
                  title: '${conteo['Pendiente']} Pendientes',
                  titleStyle: const TextStyle(
                    color: Colors.white,
                  )
                ),
                PieChartSectionData(
                  value: conteo['Cerrado']?.toDouble() ?? 0,
                  color: Colors.green,
                  title: '${conteo['Cerrado']} Cerrados',
                  titleStyle: const TextStyle(
                    color: Colors.white,
                  )
                ),
                PieChartSectionData(
                  value: conteo['Suspendido']?.toDouble() ?? 0,
                  color: Colors.red,
                  title: '${conteo['Suspendido']} Suspendidos',
                  titleStyle: const TextStyle(
                    color: Colors.white,
                  )
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 10),
        Text(
          'Total de tickets en el mes: $total',
          style: const TextStyle(
            color: Colors.white,
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}
