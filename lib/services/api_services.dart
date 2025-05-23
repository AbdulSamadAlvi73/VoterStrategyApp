// import 'dart:io';
// import 'dart:convert';
// import 'package:http/http.dart' as http;
// import '../constant/data_const.dart';
// import 'api_exceptions.dart';
// import 'api_links.dart';
// import 'app_host.dart';

// class ApiService {
//   static final client = http.Client();

//   static Future<dynamic> apiGetRequest(String endPoint) async {
//     dynamic response;
//     try {
//       final jwt = await AppStorage.getValue(DataConst.storageJWToken);
//       response = await client.get(
//         Uri.parse(ApiLinks.baseURL + endPoint),
//         headers: {
//           'Content-Type': 'application/json',
//           'Accept': 'application/json',
//           'Authorization': 'Bearer $jwt'
//         },
//       );
//     } on HttpException {
//       throw FetchDataException(AppHost.apiExceptionMsg);
//     } on SocketException {
//       throw FetchDataException(AppHost.apiExceptionMsg);
//     } catch (e) {
//       rethrow;
//     }
//     final httpResponse = response as http.Response;
//     if (httpResponse.statusCode == 401) {
//       // _refreshToken().then((value) async {
//       //   final jwtToken = await DispatchProStorage.getValue(DataConstants.storageJWToken);
//       //   response = await client.get(
//       //     Uri.parse(ApiLinks.baseURL + endPoint),
//       //     headers: {
//       //     'Content-Type': 'application/json',
//       //     'Accept': 'application/json',
//       //     'Authorization': 'Bearer $jwtToken'
//       //   },
//       //   );
//       // });
//     }

//     return _returnResponse(response);
//   }

//   static Future<dynamic> apiPostRequest(String endPoint, dynamic requestBody) async {
//     dynamic response;
//     final token = await AppStorage.getValue(DataConst.storageJWToken);
//     try {
//       response = await client.post(
//         Uri.parse(ApiLinks.baseURL + endPoint),
//         headers: {
//           'Content-Type': 'application/json',
//           'Accept': 'application/json',
//           'Authorization': 'Bearer $token'
//         },
//         body: requestBody,
//         // encoding: encoding,
//       );
//     } on SocketException {
//       throw FetchDataException(_returnResponse(response));
//     }

//     return _returnResponse(response);
//   }

//   static Future<dynamic> apiPutRequest(
//       String endPoint, dynamic requestBody) async {
//     dynamic response;
//     try {
//       final token = await AppStorage.getValue(DataConst.storageJWToken);
//       response = await client.put(
//         Uri.parse(ApiLinks.baseURL + endPoint),
//         body: requestBody,
//         headers: {
//           'Content-Type': 'application/json',
//           'Accept': 'application/json',
//           'Authorization': 'Bearer $token'
//         },
//       );
//     } on SocketException {
//       throw FetchDataException(AppHost.apiExceptionMsg);
//     }

//     return _returnResponse(response);
//   }

//   static Future<dynamic> apiPatchRequest(
//       String endPoint, dynamic requestBody) async {
//     dynamic response;
//     try {
//       final token = await AppStorage.getValue(DataConst.storageJWToken);
//       response = await client.patch(
//         Uri.parse(ApiLinks.baseURL + endPoint),
//         headers: {
//           'Content-Type': 'application/json',
//           'Accept': 'application/json',
//           'Authorization': 'Bearer $token'
//         },
//         body: requestBody,
//       );
//     } on SocketException {
//       throw FetchDataException(AppHost.apiExceptionMsg);
//     }

//     return _returnResponse(response);
//   }

//   static Future<dynamic> apiDeleteRequest(String endPoint, Object body) async {
//     dynamic response;

//     try {
//       final token = await AppStorage.getValue(DataConst.storageJWToken);
//       response = await client.delete(
//         Uri.parse(ApiLinks.baseURL + endPoint),
//         body: jsonEncode(body),
//         headers: {
//           'Content-Type': 'application/json',
//           'Accept': 'application/json',
//           'Authorization': 'Bearer $token'
//         },
//       );
//     } on SocketException {
//       throw FetchDataException(AppHost.apiExceptionMsg);
//     }

//     return _returnResponse(response);
//   }

//   static Future<dynamic> postMultipart(
//       {required String endPoint,
//       required List<Map<String, String>> files,
//       required Map<String, String> additionalFields}) async {
//     final token = await AppStorage.getValue(DataConst.storageJWToken);
//     var request = http.MultipartRequest(
//       'POST',
//       Uri.parse(ApiLinks.baseURL + endPoint),
//     )..headers.addAll({
//         'Content-Type': 'application/json',
//         'Accept': 'application/json',
//         'Authorization': 'Bearer $token'
//       });
//     // Add multiple files to the request
//     for (var file in files) {
//       var fieldName = file['fieldName']!;
//       var filePath = file['filePath']!;
//       var multipartFile =
//           await http.MultipartFile.fromPath(fieldName, filePath);
//       request.files.add(multipartFile);
//     }
//     additionalFields.forEach((key, value) {
//       request.fields[key] = value;
//     });

//     // Send the request
//     var response = await request.send();
//     var response1 = await http.Response.fromStream(response);
//     var dec = jsonDecode(response1.body.toString());
//     Map<String, dynamic> fResponse = dec;

//     // Check the response
//     if (response.statusCode == 200) {
//       return fResponse;
//     } else {
//       return fResponse;
//     }
//   }
// }

// dynamic _returnResponse(http.Response response) {
//   return response.body;
// }

// Future<void> _refreshToken() async {
//   final apiResponse =
//       await ApiService.apiPostRequest(ApiLinks.refreshToken, jsonEncode({}));
//   final jsonResponse = jsonDecode(apiResponse);
//   final statusCode = jsonResponse['status'];
//   if (statusCode == 200 || statusCode == 201) {
//     DispatchProStorage.cleanData();
//     final authModel = AuthenticationModel.fromJson(jsonResponse);
//     await DeafStorage.setValue(
//         DataConstants.storageJWToken, authModel.data.token);
//     await DeafStorage.setValue(
//         DataConstants.userAuthModel, jsonEncode(jsonResponse['data']['user']));
//   }
// }
