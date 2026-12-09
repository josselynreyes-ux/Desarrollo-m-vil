import 'package:flutter/cupertino.dart';

const Color verde = Color(0xFF417A58);
const Color verdeClaro = Color(0xFFEDF5E9);
const Color rosa = Color(0xFFF5BBD1);
const Color rosaClaro = Color(0xFFFCE4EC);

void main() {
  runApp(const RolodexApp());
}

class Contacto {
  final String nombre;
  final String telefono;
  final String correo;
  final String ocupacion;

  const Contacto(
    this.nombre,
    this.telefono,
    this.correo,
    this.ocupacion,
  );
}

const contactos = [
  Contacto('Ana García', '0990000001',
      'ana@example.com', 'Estudiante'),
  Contacto('Andrés López', '0990000002',
      'andres@example.com', 'Ingeniero'),
  Contacto('Camila Torres', '0990000003',
      'camila@example.com', 'Diseñadora'),
  Contacto('Daniel Ruiz', '0990000004',
      'daniel@example.com', 'Programador'),
  Contacto('Gabriela Mora', '0990000005',
      'gabriela@example.com', 'Estudiante'),
  Contacto('Josselyn Reyes', '0990000006',
      'josselyn@example.com', 'Desarrolladora'),
  Contacto('Laura Pérez', '0990000007',
      'laura@example.com', 'Arquitecta'),
  Contacto('María Castro', '0990000008',
      'maria@example.com', 'Docente'),
  Contacto('Mateo Flores', '0990000009',
      'mateo@example.com', 'Ingeniero'),
  Contacto('Sofía Vega', '0990000010',
      'sofia@example.com', 'Estudiante'),
  Contacto('Valentina Díaz', '0990000011',
      'valentina@example.com', 'Diseñadora'),
];

class RolodexApp extends StatelessWidget {
  const RolodexApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const CupertinoApp(
      debugShowCheckedModeBanner: false,
      title: 'Rolodex',
      theme: CupertinoThemeData(
        primaryColor: verde,
        scaffoldBackgroundColor: verdeClaro,
        barBackgroundColor: rosa,
        brightness: Brightness.light,
      ),
      home: ContactosPage(),
    );
  }
}

class ContactosPage extends StatefulWidget {
  const ContactosPage({super.key});

  @override
  State<ContactosPage> createState() =>
      _ContactosPageState();
}

class _ContactosPageState extends State<ContactosPage> {
  String busqueda = '';

  @override
  Widget build(BuildContext context) {
    final filtrados = contactos.where((contacto) {
      return contacto.nombre
          .toLowerCase()
          .contains(busqueda.toLowerCase());
    }).toList();

    return CupertinoPageScaffold(
      child: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final ancho = constraints.maxWidth;

            return Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(
                  maxWidth: 850,
                ),
                child: CustomScrollView(
                  slivers: [
                    const CupertinoSliverNavigationBar(
                      largeTitle: Text('Mis contactos'),
                      backgroundColor: rosa,
                    ),

                    SliverToBoxAdapter(
                      child: Padding(
                        padding: const EdgeInsets.all(20),
                        child: CupertinoSearchTextField(
                          placeholder: 'Buscar contacto',
                          backgroundColor: rosaClaro,
                          onChanged: (valor) {
                            setState(() {
                              busqueda = valor;
                            });
                          },
                        ),
                      ),
                    ),

                    SliverToBoxAdapter(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 20,
                          vertical: 10,
                        ),
                        child: Text(
                          '${filtrados.length} contactos',
                          style: const TextStyle(
                            color: verde,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),

                    if (filtrados.isEmpty)
                      const SliverFillRemaining(
                        hasScrollBody: false,
                        child: Center(
                          child: Text(
                            'No se encontraron contactos',
                          ),
                        ),
                      )
                    else
                      SliverPadding(
                        padding: const EdgeInsets.all(15),
                        sliver: SliverGrid(
                          gridDelegate:
                              SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount:
                                ancho >= 650 ? 2 : 1,
                            mainAxisSpacing: 12,
                            crossAxisSpacing: 12,
                            mainAxisExtent: 95,
                          ),
                          delegate: SliverChildBuilderDelegate(
                            (context, index) {
                              final contacto = filtrados[index];

                              return ContactoCard(
                                contacto: contacto,
                              );
                            },
                            childCount: filtrados.length,
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

class ContactoCard extends StatelessWidget {
  final Contacto contacto;

  const ContactoCard({
    super.key,
    required this.contacto,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.of(context).push(
          CupertinoPageRoute(
            builder: (context) => DetalleContacto(
              contacto: contacto,
            ),
          ),
        );
      },
      child: Container(
        padding: const EdgeInsets.all(15),
        decoration: BoxDecoration(
          color: CupertinoColors.white,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(
            color: rosa,
          ),
        ),
        child: Row(
          children: [
            Container(
              width: 55,
              height: 55,
              decoration: const BoxDecoration(
                color: rosaClaro,
                shape: BoxShape.circle,
              ),
              child: Center(
                child: Text(
                  contacto.nombre[0],
                  style: const TextStyle(
                    fontSize: 25,
                    fontWeight: FontWeight.bold,
                    color: verde,
                  ),
                ),
              ),
            ),

            const SizedBox(width: 15),

            Expanded(
              child: Column(
                mainAxisAlignment:
                    MainAxisAlignment.center,
                crossAxisAlignment:
                    CrossAxisAlignment.start,
                children: [
                  Text(
                    contacto.nombre,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                      color: verde,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    contacto.ocupacion,
                    style: const TextStyle(
                      fontSize: 13,
                      color: CupertinoColors.systemGrey,
                    ),
                  ),
                ],
              ),
            ),

            const Icon(
              CupertinoIcons.chevron_right,
              color: verde,
              size: 18,
            ),
          ],
        ),
      ),
    );
  }
}

class DetalleContacto extends StatelessWidget {
  final Contacto contacto;

  const DetalleContacto({
    super.key,
    required this.contacto,
  });

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      navigationBar: const CupertinoNavigationBar(
        middle: Text('Detalle del contacto'),
        backgroundColor: rosa,
        previousPageTitle: 'Contactos',
      ),
      child: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(
              maxWidth: 550,
            ),
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(25),
              child: Column(
                children: [
                  Container(
                    width: 120,
                    height: 120,
                    decoration: const BoxDecoration(
                      color: rosa,
                      shape: BoxShape.circle,
                    ),
                    child: Center(
                      child: Text(
                        contacto.nombre[0],
                        style: const TextStyle(
                          fontSize: 50,
                          fontWeight: FontWeight.bold,
                          color: verde,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),

                  Text(
                    contacto.nombre,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: verde,
                    ),
                  ),

                  const SizedBox(height: 10),

                  Text(contacto.ocupacion),

                  const SizedBox(height: 30),

                  CupertinoListSection.insetGrouped(
                    backgroundColor: verdeClaro,
                    header: const Text(
                      'Información personal',
                    ),
                    children: [
                      CupertinoListTile(
                        leading: const Icon(
                          CupertinoIcons.phone,
                          color: verde,
                        ),
                        title: const Text('Teléfono'),
                        subtitle: Text(contacto.telefono),
                      ),
                      CupertinoListTile(
                        leading: const Icon(
                          CupertinoIcons.mail,
                          color: verde,
                        ),
                        title: const Text('Correo'),
                        subtitle: Text(contacto.correo),
                      ),
                      CupertinoListTile(
                        leading: const Icon(
                          CupertinoIcons.briefcase,
                          color: verde,
                        ),
                        title: const Text('Ocupación'),
                        subtitle: Text(contacto.ocupacion),
                      ),
                    ],
                  ),

                  const SizedBox(height: 25),

                  CupertinoButton(
                    color: verde,
                    onPressed: () {
                      Navigator.of(context).pop();
                    },
                    child: const Text(
                      'Volver a contactos',
                      style: TextStyle(
                        color: CupertinoColors.white,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}