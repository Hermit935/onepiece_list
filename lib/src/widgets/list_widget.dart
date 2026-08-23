import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:onepiece_list/src/pages/datail_page.dart';
class Listapersonajes extends StatefulWidget {
  const Listapersonajes({super.key});
  @override
  State<Listapersonajes> createState() => _ListapersonajesState();
}

class _ListapersonajesState extends State<Listapersonajes> {
    double screenwhidth =0;
    final tituloStyletext = const TextStyle(
      fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white);
  @override
  Widget build(BuildContext context) {
screenwhidth=MediaQuery.of(context).size.width-50;

    return Expanded(
      child: ListView(
        padding: const EdgeInsets.all(25),
        children: [
          Text(
            'Portadas', style: tituloStyletext,
          ),
          const SizedBox(height:15),
          Row(
            children: [
              bloquePortada('p1.jpg', 'titulo', '2026'),
              SizedBox(width: screenwhidth*0.03),
              bloquePortada('p2.jpg', 'titulo', '2024'),
              SizedBox(width: screenwhidth*0.03),
              bloquePortada('p3.jpg', 'titulo', '2022')
            ]
          )
          , const Divider(
          thickness: 1,
          color: Color.fromARGB(255, 62, 62, 62),
          ),
          const SizedBox(height:20),
          bloquePersonajes('Vinksmoke Sanji', 0xffFFCB26, 'o7'),
          bloquePersonajes('Monky D. Luffy', 0xffF82A2D, 'o2'),
          bloquePersonajes('Roronoa Zoro', 0xff21E295, 'o6'),
          bloquePersonajes('Boa Hancock', 0xffDF1C6A, 'o5'),
          bloquePersonajes('Boa Hancock', 0xffFE4649, 'o4'),
          bloquePersonajes('Portgas D. Ace', 0xffFFCB28, 'o3'),
          bloquePersonajes('Brook', 0xff4913C4, 'o1'),
        ],
      ),
    );
  }

  Widget bloquePersonajes(String nombre, int color, String imagen) {
    return GestureDetector(
      onTap: (){
        Navigator.of(context).push(CupertinoPageRoute(builder:(context) => DetailPage(color: color, image: 'assets/$imagen.png',nombre: nombre)));
      },
      child: Container( 
        margin: const EdgeInsets.only(bottom: 20),
        padding: const EdgeInsets.symmetric(horizontal: 20),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(15),
          color: Color.fromARGB(66, 252, 251, 251)
        ),
        height: 65,
        child: Row( mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                Container(
                  decoration: BoxDecoration(
                    boxShadow: [
                      BoxShadow(
                        blurRadius: 8,
                        blurStyle: BlurStyle.normal,
                        offset: const Offset(0, 5),
                        spreadRadius: 0,
                        color:Color(color),
                      )
                    ], borderRadius: BorderRadius.circular(20)
                  ),
                  padding: const EdgeInsets.all(8),
                  child: Hero(tag: color,child: Image.asset('assets/$imagen.png')),
                ), const SizedBox(height:12),
                Text(nombre, style: TextStyle(fontSize: 16, color: Colors.white),)
              ]
            ),
         IconButton(onPressed: (){}, icon: const Icon(Icons.more_vert_rounded, color: Colors.grey))  
          ],
        ),
      ),
    );
  }

  Column bloquePortada(String image, String titulo, String subtitulo) {
    return Column(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(18),
          child: Image.asset('assets/$image', width: screenwhidth*0.31, height: 110, fit: BoxFit.cover)
        ),
        const SizedBox(height:15),
        RichText(text: TextSpan(
          text: titulo, style: const TextStyle(
            color: Colors.white70,
            fontSize: 14
          ),
          children: [
            TextSpan(
              text: subtitulo,
              style: const TextStyle(
                color: Colors.grey,
                fontWeight: FontWeight.w300,
                fontSize: 14
              ),
            )
          ]
        ))
      ],
    );
  }
}