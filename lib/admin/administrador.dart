import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class AdminPanel extends StatelessWidget {
  const AdminPanel({super.key});

  Widget _buildTicketList(String estado) {
    return StreamBuilder(
      stream: FirebaseFirestore.instance
          .collection('Registro-Tickets')
          .where('Status', isEqualTo: estado)
          .snapshots(),
      builder: (context, snapshot) {
        if (!snapshot.hasData) {
          return Center(child: CircularProgressIndicator());
        }

        if (snapshot.data!.docs.isEmpty) {
          return Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text("No hay tickets $estado"),
          );
        }

        return ListView.builder(
          shrinkWrap: true,
          physics: NeverScrollableScrollPhysics(),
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
                  trailing: IconButton(
                    icon: Icon(Icons.edit),
                    onPressed: () {
                      showDialog(
                        context: context,
                        builder: (context) {
                          String? status = document['Status'];
                          return AlertDialog(
                            title: Text('Editar Estado del Ticket'),
                            content: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                DropdownButtonFormField(
                                  value: status,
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
                                SizedBox(height: 10),
                                ElevatedButton(
                                  onPressed: () {
                                    FirebaseFirestore.instance
                                        .collection('Registro-Tickets')
                                        .doc(document.id)
                                        .update({'Status': status});
                                    Navigator.pop(context);
                                  },
                                  child: Text('Aceptar'),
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
backgroundColor: Color.fromARGB(255, 10, 25, 47),
      appBar: AppBar(
        backgroundColor: Color.fromARGB(255, 10, 25, 47),
        centerTitle: true,
        toolbarHeight: 100,
        automaticallyImplyLeading: false, // <-- Esto elimina la flecha back
        title: GestureDetector(
          onTap: () {
            Navigator.pushNamed(context, '/');
          },
          child: SizedBox(
            height: 100, // Ajusta la altura del logo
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
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
              textAlign: TextAlign.center,
            ),
          ),
          SizedBox(height: 20),
          ExpansionTile(
            title: Center(
              child: Text(
                "Tickets Pendientes",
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
            title: Center(
              child: Text(
                "Tickets Cerrados",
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
            title: Center(
              child: Text(
                "Tickets Suspendidos",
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
