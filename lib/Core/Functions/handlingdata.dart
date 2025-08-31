import 'package:islamic_project/Core/Class/StatutsRequest.dart';

handlingdata(response) {
  if (response is StatutsRequest) {
    return response;
  } else {
    return StatutsRequest.success;
  }
}
