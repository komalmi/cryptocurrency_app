import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {

  List currencies = [];
  List<MaterialColor> _colorsList = [Colors.blue, Colors.green, Colors.pink];

  @override
  void initState()  {
    this.getCurrencies();
    super.initState();
  }

  Future<List> getCurrencies() async {
    final response = await http.get(
      //encode JSON data
        Uri.parse(
            "https://api.coingecko.com/api/v3/coins/markets?vs_currency=usd"),
        //accept only JSON data
        headers: {"Accept": "application/json"}
    );
    setState(() {
      var convertJsonData = jsonDecode(response.body);
      currencies = convertJsonData;
    });

    return jsonDecode(response.body);
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Crypto App"), backgroundColor: Colors.red.shade400,),
      body: cryptoWidget(),
    );
  }

  Widget cryptoWidget() {
    return ListView.builder(

        itemCount: currencies.length,
        itemBuilder: (context, index) {
          Map currency = currencies[index];
          final MaterialColor color = _colorsList[index % _colorsList.length];
          return getListItemUI(currency, color);
        }


    );
  }
  Widget getListItemUI(Map currency, MaterialColor color) {
    return ListTile(
      leading: CircleAvatar(backgroundColor: color,child: Text(currency["name"][0]),),
      title: Text(currency["name"] , style: const TextStyle(fontWeight: FontWeight.bold),),
      subtitle: getSubTitleText(currency["current_price"] , currency["price_change_percentage_24h"]),
      isThreeLine: true,


    );
  }
  
  Widget getSubTitleText ( price ,  percentChange){
    double priceVal = price.toDouble();
    double percentVal = percentChange.toDouble();
      TextSpan priceTextWidget = new TextSpan(
      text:  "$priceVal" , style: const TextStyle(color: Colors.red));
      String percentChangeText = "24h: ${percentVal.toStringAsFixed(2)}%";

      TextSpan percentageChangeTextWidget = const TextSpan();

      if(percentVal>0){
        percentageChangeTextWidget = TextSpan(
          text: percentChangeText ,style: TextStyle(color: Colors.green)
        );
      }
      else if(percentVal<0)
        {
          percentageChangeTextWidget = TextSpan(
              text: percentChangeText ,style: TextStyle(color: Colors.red)
          );
        }
      
      return RichText(
          text: TextSpan(
children: [priceTextWidget,percentageChangeTextWidget]
          ));

  }
}


  
