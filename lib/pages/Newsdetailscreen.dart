import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
class Newsdetailscreen extends StatefulWidget {
  final String newImage,newsTitle,newsDate,author,
  description,content,source;
  const Newsdetailscreen({super.key,
    required this.newImage,
    required this.newsTitle,
    required this.newsDate, required this.author,
    required this.description, required this.content, required this.source});

  @override
  State<Newsdetailscreen> createState() => _NewsdetailscreenState();
}

class _NewsdetailscreenState extends State<Newsdetailscreen> {
  final format = DateFormat('MMM dd, yyyy');
  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height*1;
    final width =   MediaQuery.sizeOf(context).width*1;
    DateTime dateTime = DateTime.parse(widget.newsDate);
    return Scaffold(
      body: Stack(
        children: [
          InkWell(
            onTap: (){
              Navigator.pop(context);
            },
            child: Container(
               height: height*.45,
              child: CachedNetworkImage(
                  imageUrl: widget.newImage,
                fit: BoxFit.cover,
              ),
            ),
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child:  Container(
              height: height*.6,
              width: width,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  topRight: Radius.circular(30),
                  topLeft: Radius.circular(30),
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.only(
                  left: 20,right: 20,
                ),
                child: ListView(
                  children: [
                    Text(widget.newsTitle,style: TextStyle(
                      fontSize: 23,color: Colors.black87,fontWeight: FontWeight.bold,
                    ),),
                    SizedBox(height: height*.02,),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(widget.source,style: TextStyle(
                          fontSize: 16,color: Colors.blueGrey.shade800,
                          fontWeight: FontWeight.w500,
                        ),),
                        Text(format.format(dateTime),style: TextStyle(
                          fontSize: 15,color: Colors.black87,fontWeight: FontWeight.w500,
                        ),),
                      ],
                    ),
                    SizedBox(height: height*.03,),
                    Text(widget.description,style: TextStyle(
                      fontSize: 17,color: Colors.black87,fontWeight: FontWeight.w500,
                    ),),
                  ],
                ),
              ),
            ),
          )
        ],
      ),
    );
  }
}
