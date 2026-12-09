import 'package:flutter/material.dart';

void main() => runApp(MaterialApp(
      home: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          backgroundColor: Colors.blue,
          title: const Text("Favorite cards"),
        ),
        body: Column(
          children: [
            FavoriteCard(
              title: "First Card",
              description: "First description",
            ),
            FavoriteCard(
              title: "Second Card",
              description: "Second description",
            ),
            FavoriteCard(
              title: "Third Card",
              description: "Third description",
            )
          ],
        ),
      ),
    ));

class FavoriteCard extends StatefulWidget {
  final String title;
  final String description;
  const new({super.key, required this.title, required this.description});

  @override
  State<FavoriteCard> createState() => _FavoriteCardState();
}

class _FavoriteCardState extends State<FavoriteCard> {
  bool isFavorite = false;

  IconData get favoriteIcon{
    if(isFavorite){
      return Icons.favorite;
    }
    return Icons.favorite_border;
  }

  Color get favoriteColor{
    if(isFavorite){
      return Colors.red;
    }
    return Colors.grey;
  }

  void setFavorite(){
      setState(() {
        isFavorite = !isFavorite;
      });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      // YOUR CODE
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(width: 1, color: Colors.grey.shade700))
        ),
        padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(widget.title),
                Text(widget.description)
              ],
            ),
            IconButton(
              onPressed: setFavorite,
              icon: Icon(
                favoriteIcon,
                color: favoriteColor,
              )
            )
          ],        
        ),
      );
  }
}