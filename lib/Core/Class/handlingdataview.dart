import 'package:islamic_project/Core/Class/StatutsRequest.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';

class handlingdataclass extends StatelessWidget {
  final StatutsRequest statutsRequest;
  final Widget widget;
  const handlingdataclass(
      {super.key, required this.statutsRequest, required this.widget});

  @override
  Widget build(BuildContext context) {
    return statutsRequest == StatutsRequest.loading
        ? Center(child: Text("64".tr))
        : statutsRequest == StatutsRequest.offlinefailure
            ? Center(child: Text("65".tr))
            : statutsRequest == StatutsRequest.serverfailure
                ? Center(child: Text("66".tr))
                : widget;
  }
}

class handlingdatarequast extends StatelessWidget {
  final StatutsRequest statutsRequest;
  final Widget widget;
  const handlingdatarequast(
      {super.key, required this.statutsRequest, required this.widget});

  @override
  Widget build(BuildContext context) {
    return statutsRequest == StatutsRequest.loading
        ? Center(child: Text("64".tr))
        : statutsRequest == StatutsRequest.offlinefailure
            ? Center(child: Text("65".tr))
            : widget;
  }
}
