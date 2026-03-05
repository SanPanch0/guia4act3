import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  // Lista de 21 imágenes (puedes cambiar las URLs por las tuyas)
  final List<String> images = const [
    'https://picsum.photos/id/1015/400/300',
    'https://picsum.photos/id/1016/400/300',
    'https://picsum.photos/id/1018/400/300',
    'https://picsum.photos/id/1020/400/300',
    'https://picsum.photos/id/1024/400/300',
    'https://picsum.photos/id/1025/400/300',
    'https://picsum.photos/id/1035/400/300',
    'https://picsum.photos/id/1036/400/300',
    'https://picsum.photos/id/1037/400/300',
    'https://picsum.photos/id/1040/400/300',
    'https://picsum.photos/id/1041/400/300',
    'https://picsum.photos/id/1042/400/300',
    'https://picsum.photos/id/1043/400/300',
    'https://picsum.photos/id/1044/400/300',
    'https://picsum.photos/id/1045/400/300',
    'https://picsum.photos/id/1015/400/300',
    'https://picsum.photos/id/1047/400/300',
    'https://picsum.photos/id/1048/400/300',
    'https://picsum.photos/id/1049/400/300',
    'https://picsum.photos/id/1050/400/300',
    'https://picsum.photos/id/1051/400/300',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Nuestra Galería")),
      body: GridView.builder(
        padding: const EdgeInsets.all(8),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3, // 3 columnas
          crossAxisSpacing: 8,
          mainAxisSpacing: 8,
        ),
        itemCount: images.length,
        itemBuilder: (context, index) {
          final image = images[index];
          return _HoverImageCard(url: image);
        },
      ),
    );
  }
}

class _HoverImageCard extends StatefulWidget {
  final String url;
  const _HoverImageCard({required this.url});

  @override
  State<_HoverImageCard> createState() => _HoverImageCardState();
}

class _HoverImageCardState extends State<_HoverImageCard> {
  bool _hovering = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hovering = true),
      onExit: (_) => setState(() => _hovering = false),
      child: AnimatedScale(
        scale: _hovering ? 1.05 : 1.0, // animación al pasar el cursor
        duration: const Duration(milliseconds: 200),
        child: GestureDetector(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => ImagePage(url: widget.url),
              ),
            );
          },
          child: Hero(
            tag: widget.url,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.network(widget.url, fit: BoxFit.cover),
            ),
          ),
        ),
      ),
    );
  }
}

class ImagePage extends StatelessWidget {
  final String url;
  const ImagePage({super.key, required this.url});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Center(
        child: Hero(
          tag: url,
          child: Image.network(url),
        ),
      ),
    );
  }
}
