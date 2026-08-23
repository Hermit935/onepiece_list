import 'package:flutter/material.dart';
import 'package:onepiece_list/src/animations/fade_animation.dart';
import 'package:onepiece_list/src/widgets/blur_container.dart';
import 'package:onepiece_list/src/widgets/infotitle_widget.dart';
class DetailPage extends StatefulWidget {
  const DetailPage({super.key, required this.color, required this.image, required this.nombre, });
  final int color;
  final String image;
  final String nombre;

  @override
  State<DetailPage> createState() => _DetailPageState();
}

class _DetailPageState extends State<DetailPage> {
  double alturapantalla = 0;

  @override
  Widget build(BuildContext context) {
    alturapantalla = MediaQuery.of(context).size.height;
    return Scaffold(
      backgroundColor: Colors.black,
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color(widget.color),
              Colors.black,
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          )
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                Container( padding: EdgeInsets.only(left: 12),
                  child: SizedBox(
                    height: alturapantalla*0.6, child: Hero(tag: widget.color ,child: Image.asset(widget.image)),
                  ),
                ),
                Positioned(
                  bottom: 10,
                  left: 10,
                  child: FadeAnimation(
                    intervalEnd: 0.8,
                    child: BlurContainer(
                      child: Container(
                        width: 160,
                        height: 50,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          color: Colors.white.withValues(alpha: 0.1)
                        ),
                        child: Text(widget.nombre, style: const TextStyle(
                          fontWeight: FontWeight.bold, fontSize: 18, color: Colors.white
                        ),
                        )
                                    ),
                                    ),
                  ))
              ],
            ),
            const SizedBox(height:30),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: FadeAnimation(
                intervaStart: 0.3,
                child: Text(
                  '${widget.nombre} #Personaje', style: const TextStyle(
                  color: Colors.white,
                  fontSize: 22,
                  fontWeight: FontWeight.bold
                ),
                            ),
              ),
            ),
            const SizedBox(height:5),
            const Padding(padding: EdgeInsets.symmetric(horizontal: 8), child: FadeAnimation(
              intervaStart: 0.35,
              child: Text(
                "One Piece", style: TextStyle(
                  color: Colors.white70
                ),
              ),
            ),),
            const SizedBox(height:50),
            Padding(padding: EdgeInsets.symmetric(horizontal: 8),
            child: FadeAnimation(
              intervaStart: 0.4,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                  Infotitle(title: 'Eiichiró Oda', subtitle: 'Creador'), Infotitle(title: 'Japón', subtitle: 'País')
                ],
              ),
            ),
            ),
            const Spacer(),
            FadeAnimation(
              intervaStart: 0.5,
              child: GestureDetector(
                onTap: () => {Navigator.pop(context)},
                child: Container(
                  width: double.infinity,
                  height: 50,
                  alignment: Alignment.center,
                  margin: const EdgeInsets.symmetric(horizontal: 8),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    color: Color(widget.color)
                  ),
                  child: Text('Volver', style: TextStyle(
                    color: Colors.white60,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),),
                ),
              ),
            )
          ],
        ),
      )
    );
  }
}
