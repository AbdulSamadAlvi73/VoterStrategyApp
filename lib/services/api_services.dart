import 'dart:developer';
import 'dart:io';
import 'dart:convert';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:toastification/toastification.dart';
import 'package:votestrategy/routing/app_navigator.dart';
import 'package:votestrategy/routing/app_route_names.dart';
import 'package:votestrategy/utlis/app_storage.dart';
import '../constant/data_const.dart';
import '../models/generic_model.dart';
import '../utlis/helper_functions.dart';
import 'api_exceptions.dart';
import 'api_links.dart';
import 'app_host.dart';

class ApiService {
  static final client = http.Client();

  static Future<dynamic> apiGetRequest(String endPoint) async {
    dynamic response;
    try {
      final jwt = await AppStorage.getValue(DataConst.jWToken);
      response = await client.get(
        Uri.parse(ApiLinks.baseURL + endPoint),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
          'Authorization': 'Bearer $jwt',
        },
      );
    } on HttpException {
      throw FetchDataException(AppHost.apiExceptionMsg);
    } on SocketException {
      throw FetchDataException(AppHost.apiExceptionMsg);
    } catch (e) {
      rethrow;
    }
    final httpResponse = response as http.Response;
    if (httpResponse.statusCode == 401) {
      // _refreshToken().then((value) async {
      //   final jwtToken = await DispatchProStorage.getValue(DataConstants.jWToken);
      //   response = await client.get(
      //     Uri.parse(ApiLinks.baseURL + endPoint),
      //     headers: {
      //     'Content-Type': 'application/json',
      //     'Accept': 'application/json',
      //     'Authorization': 'Bearer $jwtToken'
      //   },
      //   );
      // });
    }

    return _returnResponse(response);
  }

  static Future<dynamic> apiPostRequest(
    String endPoint,
    dynamic requestBody, {
    bool isUseForLogout = false,
  }) async {
    dynamic response;
    final token = await AppStorage.getValue(DataConst.jWToken);
    try {
      response = await client.post(
        Uri.parse(isUseForLogout ? endPoint : ApiLinks.baseURL + endPoint),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: requestBody,
        // encoding: encoding,
      );
    } on SocketException {
      throw FetchDataException(_returnResponse(response));
    }

    return _returnResponse(response);
  }

  static Future<dynamic> apiPutRequest(
    String endPoint,
    dynamic requestBody,
  ) async {
    dynamic response;
    try {
      final token = await AppStorage.getValue(DataConst.jWToken);
      response = await client.put(
        Uri.parse(ApiLinks.baseURL + endPoint),
        body: requestBody,
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );
    } on SocketException {
      throw FetchDataException(AppHost.apiExceptionMsg);
    }

    return _returnResponse(response);
  }

  static Future<dynamic> apiPatchRequest(
    String endPoint,
    dynamic requestBody,
  ) async {
    dynamic response;
    try {
      final token = await AppStorage.getValue(DataConst.jWToken);
      response = await client.patch(
        Uri.parse(ApiLinks.baseURL + endPoint),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: requestBody,
      );
    } on SocketException {
      throw FetchDataException(AppHost.apiExceptionMsg);
    }

    return _returnResponse(response);
  }

  static Future<dynamic> apiDeleteRequest(String endPoint, Object body) async {
    dynamic response;

    try {
      final token = await AppStorage.getValue(DataConst.jWToken);
      response = await client.delete(
        Uri.parse(ApiLinks.baseURL + endPoint),
        body: jsonEncode(body),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );
    } on SocketException {
      throw FetchDataException(AppHost.apiExceptionMsg);
    }

    return _returnResponse(response);
  }

  static Future<dynamic> postMultipart({
    required String endPoint,
    required List<Map<String, String>> files,
    required Map<String, String> additionalFields,
  }) async {
    final token = await AppStorage.getValue(DataConst.jWToken);
    var request = http.MultipartRequest(
        'POST',
        Uri.parse(ApiLinks.baseURL + endPoint),
      )
      ..headers.addAll({
        'Content-Type': 'application/json',
        'Accept': 'application/json',
        'Authorization': 'Bearer $token',
      });
    // Add multiple files to the request
    for (var file in files) {
      var fieldName = file['fieldName']!;
      var filePath = file['filePath']!;
      var multipartFile = await http.MultipartFile.fromPath(
        fieldName,
        filePath,
      );
      request.files.add(multipartFile);
    }
    additionalFields.forEach((key, value) {
      request.fields[key] = value;
    });

    // Send the request
    var response = await request.send();
    var response1 = await http.Response.fromStream(response);
    var dec = jsonDecode(response1.body.toString());
    Map<String, dynamic> fResponse = dec;

    // Check the response
    if (response.statusCode == 200) {
      return fResponse;
    } else {
      return fResponse;
    }
  }

  static dynamic _returnResponse(
    http.Response response,
    //    {
    //   // required String endPoint,
    //   // Method method = Method.GET,
    //   // dynamic requestBody,
    // }
  ) async {
    String? errorMessage;
    try {
      print("Refreshing Token ${response.statusCode}");
      log("responce body ${response.body}");
      if (response.statusCode == 401) {
        await AppStorage.cleanData();
        await Get.deleteAll();
        HelperFunctions.showNotification(
          jsonDecode(response.body)['message'],
          type: ToastificationType.error,
        );
        Get.deleteAll();
        AppNavigation.removeAllRoutes(AppRoutesNames.signinScreen);
      }
      // if (response.statusCode == 401) {
      //   // final token = await AppStorage.getValue(DataConst.refreshToken);
      //   if (token != null) {
      //     // await _apiRefreshTokenRequest(token);
      //     http.Response retryResponse;
      //     switch (method) {
      //       case Method.GET:
      //         retryResponse = await ApiService.apiGetRequest(endPoint);
      //         return;
      //       case Method.POST:
      //         retryResponse = await ApiService.apiPostRequest(
      //           endPoint,
      //           requestBody,
      //         );
      //         return;
      //       case Method.PATCH:
      //         retryResponse = await ApiService.apiPatchRequest(
      //           endPoint,
      //           requestBody,
      //         );
      //         return;
      //       case Method.PUT:
      //         retryResponse = await ApiService.apiPutRequest(
      //           endPoint,
      //           requestBody,
      //         );
      //         return;
      //       case Method.DELETE:
      //         retryResponse = await ApiService.apiDeleteRequest(
      //           endPoint,
      //           requestBody,
      //         );
      //         return;
      //     }
      //   } else {
      //     await AppStorage.cleanData();
      //     await Get.deleteAll();
      //     HelperFunctions.showNotification(jsonDecode(response.body)['message'],
      //       type: ToastificationType.error,
      //     );
      //     Get.deleteAll();
      //     AppNavigation.removeAllRoutes(AppRoutesNames.signinScreen);
      //   }
      // } else {
      //   errorMessage = GenericModel.fromJson(jsonDecode(response.body)).message;
      // }
      // }
    } catch (e) {
      throw Exception(e);
    }
    print("error message: $errorMessage");

    switch (response.statusCode) {
      case 200:
        return response.body;
      case 201:
        return response.body;
      case 204:
        throw NoContentException(errorMessage);
      case 400:
        throw BadRequestException(errorMessage);
      case 401:
        throw UnauthorisedException(errorMessage);
      case 403:
        throw ForbiddenException(errorMessage);
      case 404:
        throw ApiNotFoundException(errorMessage);
      case 409:
        throw ConflictException(errorMessage);
      case 422:
        throw UnprocessableEntityException(errorMessage);
      case 500:
        throw InternalServerException(errorMessage);
      case 502:
        throw InternalServerException(errorMessage);
      case 503:
        throw ServiceUnavailableException(errorMessage);
      default:
        throw FetchDataException(errorMessage);
    }
  }
}

enum Method { GET, POST, PATCH, PUT, DELETE }
