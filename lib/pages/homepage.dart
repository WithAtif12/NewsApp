import 'package:app/Model/categories_new_model.dart';
import 'package:app/Model/news_channel_headlines_model.dart';
import 'package:app/pages/Categories_screen.dart';
import 'package:app/pages/Newsdetailscreen.dart';
import 'package:app/view_model/news_view_model.dart';
import 'package:flutter/material.dart';
 import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:cached_network_image/cached_network_image.dart';
class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}
enum FilterList {
  bbcNews,aryNews,independent,reuters,cnn,alJazeera,
}
class _HomepageState extends State<Homepage> {
  NewsViewModel newsViewModel = NewsViewModel();
  FilterList? selectedMenu;
  final format = DateFormat('MMMM dd, yyy');
  String name = 'bbc-news';
  String categoryName = 'General';
  @override
  Widget build(BuildContext context) {
    final height= MediaQuery.of(context).size.height*1;
    final width = MediaQuery.of(context).size.width*1;
    return Scaffold(
      appBar: AppBar(
        actions: [
          PopupMenuButton<FilterList>(
            initialValue: selectedMenu,
              icon: Icon(Icons.more_vert,color: Colors.black,),
              onSelected: (FilterList item){
                if (FilterList.bbcNews.name == item.name) {
                  name = 'bbc-news';
                }
                if (FilterList.aryNews.name == item.name) {
                  name = 'ary-news';
                }
                if (FilterList.alJazeera.name == item.name) {
                  name = 'al-jazeera-english';
                }
                if (FilterList.cnn.name == item.name) {
                  name = 'cnn';
                }
                if (FilterList.independent.name == item.name) {
                  name = 'independent';
                }
                setState(() {
                  selectedMenu=item;
                });
              },
              itemBuilder: (BuildContext context) => <PopupMenuEntry<FilterList>>[
                PopupMenuItem<FilterList>(
                  value: FilterList.bbcNews,
                    child: Text('BBC News'),
                ),
                PopupMenuItem<FilterList>(
                  value: FilterList.aryNews,
                  child: Text('Ary News'),
                ),
                PopupMenuItem<FilterList>(
                  value: FilterList.alJazeera,
                  child: Text('AlJazeera News'),
                ),
                PopupMenuItem<FilterList>(
                  value: FilterList.independent,
                  child: Text('Independent News'),
                )
              ]
          )
        ],
        centerTitle: true,
        title: Row(
          children: [
            InkWell(
              onTap: (){
                Navigator.push(context, MaterialPageRoute(builder: (context)=> CategoriesScreen()));
              },
                child: Image.asset('assets/category_icon.png',height: 35,width: 35,fit: BoxFit.cover,)),
            SizedBox(width: width*.3,),
            Text('News',style: GoogleFonts.poppins(
              fontSize: 25,fontWeight: FontWeight.bold,
            ),),
          ],
        ),
      ),
      body: ListView(
        children: [
          SizedBox(
            height: height*.55,
            width: width,
      child: FutureBuilder<NewsChannelsHeadlinesModel>(
          future: newsViewModel.fetchNewChannelHeadlinesApi(name),
          builder: (BuildContext context, snapshot){
            if(snapshot.connectionState == ConnectionState.waiting){
              return Center(
                child: SpinKitCircle(
                  size: 50,
                ),
              );
            }
            else if (snapshot.hasError) {
              return Center(
                child: Text('Error: ${snapshot.error}'),
              );
            } else if (!snapshot.hasData || snapshot.data?.articles == null) {
              return const Center(
                child: Text('No data found'),
              );
          }
            else{
              return ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: snapshot.data!.articles!.length,
                  itemBuilder: (context,index){
                  DateTime dateTime = DateTime.parse(snapshot.data!.articles![index].publishedAt.toString());
                  return Stack(
                     alignment: Alignment.center,
                    children: [
                      Container(
                        height: height*0.6,
                        width: width*.9,
                        child: Padding(
                          padding: EdgeInsets.symmetric(
                            horizontal: height*.02,
                          ),
                          child: InkWell(
                            onTap: (){
                              Navigator.push(context, MaterialPageRoute(builder: (context)=>Newsdetailscreen(
                                  newImage: snapshot.data!.articles![index].urlToImage.toString(),
                                  newsTitle: snapshot.data!.articles![index].title.toString(),
                                  newsDate: snapshot.data!.articles![index].publishedAt.toString(),
                                  author: snapshot.data!.articles![index].author.toString(),
                                  description: snapshot.data!.articles![index].description.toString(),
                                  content: snapshot.data!.articles![index].content.toString(),
                                  source: snapshot.data!.articles![index].source!.name.toString(),
                              )));
                            },
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(15),
                              child: CachedNetworkImage(
                                imageUrl: snapshot.data!.articles![index].urlToImage.toString(),fit: BoxFit.cover,
                            placeholder: (context,url) => Container(
                              child: Center(
                                child: SpinKitFadingCircle(size: 50,color: Colors.amber,),
                              ),
                            ) ,
                                errorWidget: (context,url,error)=> Icon(Icons.error_outline,color: Colors.red,),
                              ),

                            ),
                          ),
                        ),
                      ),
                      Positioned(
                        bottom: 20,
                          child: Card(
                            elevation:5,
                            shape:RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                            ),
                            child: Container(
                              // alignment: Alignment.bottomCenter,
                              padding: EdgeInsets.all(15),
                              color: Colors.white,
                              height: height*.22,
                              child: Column(
                                children: [
                            Container(
                              width: width*0.7,
                              child: Text(
                                snapshot.data!.articles![index].title.toString(),
                                style: GoogleFonts.poppins(
                                fontSize: 17,fontWeight: FontWeight.w700,
                              ),
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                                  Spacer(),
                                  Container(
                                    width: width*0.7,
                                    child: Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text(
                                          snapshot.data!.articles![index].source!.name.toString(),
                                          style: GoogleFonts.poppins(
                                          ),
                                          maxLines: 2,
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                        Text(
                                          format.format(dateTime),
                                          style: GoogleFonts.poppins(
                                          ),
                                          maxLines: 2,
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ],
                                    ),
                                  )
                                ],
                              ),
                            ),
                          )
                      )
                    ],
                  );
                  }
              );
            }
          }
      ),
          ),
          SizedBox(
            height: MediaQuery.of(context).size.height*0.5,
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: FutureBuilder<CategoriesNewsModel>(
                  future: newsViewModel.fetchCategoriesNewsApi(categoryName),
                  builder: (BuildContext context, snapshot){
                    if(snapshot.connectionState == ConnectionState.waiting){
                      return Center(
                        child: SpinKitCircle(
                          size: 50,color: Colors.blue,
                        ),
                      );
                    }
                    else{
                      return ListView.builder(
                        itemCount: snapshot.data!.articles!.length,
                          itemBuilder: (context,index){
                            DateTime dateTime = DateTime.parse(snapshot.data!.articles![index].publishedAt.toString());
                            return Padding(
                                padding:EdgeInsets.only(
                                  bottom: 15,
                                ),
                              child: Row(
                                children: [
                                  InkWell(
                                    onTap: (){
                                      Navigator.push(context, MaterialPageRoute(builder: (context)=>Newsdetailscreen(
                                        newImage: snapshot.data!.articles![index].urlToImage.toString(),
                                        newsTitle: snapshot.data!.articles![index].title.toString(),
                                        newsDate: snapshot.data!.articles![index].publishedAt.toString(),
                                        author: snapshot.data!.articles![index].author.toString(),
                                        description: snapshot.data!.articles![index].description.toString(),
                                        content: snapshot.data!.articles![index].content.toString(),
                                        source: snapshot.data!.articles![index].source!.name.toString(),
                                      )));
                                    },
                                    child: ClipRRect(
                                      borderRadius: BorderRadius.circular(15),
                                      child: CachedNetworkImage(
                                          imageUrl: snapshot.data!.articles![index].urlToImage.toString(),
                                        fit: BoxFit.cover,
                                          height: height*.18,
                                        width: width*.3,
                                      ),
                                    ),
                                  ),
                                  Expanded(
                                    child: Container(
                                        height: height*.18,
                                        padding: EdgeInsets.only(left: 6),
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Text(snapshot.data!.articles![index].title.toString(),
                                          style: GoogleFonts.poppins(fontSize: 15,color: Colors.black54,fontWeight: FontWeight.w700),),
                                          Spacer(),
                                          Row(
                                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                            children: [
                                              Text(snapshot.data!.articles![index].source!.name.toString(),
                                                style: GoogleFonts.poppins(),),
                                              Text(format.format(dateTime),
                                                style: GoogleFonts.poppins(fontSize: 12,fontWeight: FontWeight.w700,),overflow: TextOverflow.ellipsis,),
                                            ],
                                          )
                                        ],
                                      ),
                                    ),
                                  )
                                ],
                              ),
                            );
                          }
                      );
                    }
                  }
              ),
            ),
          )
        ],
      ),
    );
  }
}
