import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class AdminPanel extends StatelessWidget {
  const AdminPanel({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Panel de Administrador")),
      body: Center(
        child: Column(
          children: [
            Text("Tickets Pendientes"),
            Expanded(
              child: StreamBuilder(
                stream: FirebaseFirestore.instance.collection('Registro-Tickets').where('Status', isEqualTo: 'Pendiente').snapshots(),
                builder: (context, snapshot) {
                  if (!snapshot.hasData) return Center(child: CircularProgressIndicator());

                  return ListView.builder(
                    itemCount: snapshot.data!.docs.length,
                    itemBuilder: (context, index) {
                      DocumentSnapshot document = snapshot.data!.docs[index];
                      return Card(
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
                          trailing: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              IconButton(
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
                                                status = value;
                                              },
                                              items: [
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
                                                FirebaseFirestore.instance.collection('Registro-Tickets').doc(document.id).update({
                                                  'Status': status,
                                                });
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
                            ],
                          ),
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}