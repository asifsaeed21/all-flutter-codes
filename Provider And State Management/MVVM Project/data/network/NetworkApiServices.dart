import 'dart:convert';
import 'dart:io';

import 'package:shopping_carts/data/app_exceptions.dart';
import 'package:shopping_carts/data/network/BaseApiServices.dart';
import 'package:http/http.dart' as http;

class NetworkApiService extends BaseApiServices{
  @override
  Future getGetApiResponse(String url) async {
    dynamic responseJson;
    try{
      final response = await http.get(Uri.parse(url)).timeout(Duration(seconds: 10));
      responseJson = returnResponse(response);
    }on SocketException{
      throw FetchDataException('No Internet Exception');
    }
        return responseJson;
  }

  @override
  Future getPostApiResponse(String url , dynamic data) async{
    dynamic responseJson;
    try{
      final response = await http.post(Uri.parse(url ),
        body: data).timeout(Duration(seconds: 10));
      responseJson = returnResponse(response);
    }on SocketException{
      throw FetchDataException('No Internet Exception');
    }

    return responseJson;
  }
  dynamic returnResponse (http.Response response)
  {
    switch(response.statusCode)
        {
      case 200:
        dynamic respnsejson = jsonDecode(response.body);
        return respnsejson;
      case 400:
        throw BadRequestException(response.body.toString());
      case 404:
        throw UnAuthorizedException(response.body.toString());

     default:
       throw FetchDataException('Error Occured while communicating with server'+ 'with status code' + response.statusCode.toString());

    }
  }
}