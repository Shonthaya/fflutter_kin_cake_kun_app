// ignore_for_file: sized_box_for_whitespace

import 'package:fflutter_kin_cake_kun_app/models/cake_shop.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';

class CakeShopDetailUi extends StatefulWidget {
  CakeShop? cakeShop; // ตัวแปรเก็บข้อมูลร้านเค้กที่ถูกส่งมา

  CakeShopDetailUi({super.key, this.cakeShop}); // Constructor รับข้อมูลร้านเค้ก

  @override
  State<CakeShopDetailUi> createState() => _CakeShopDetailUiState();
}

class _CakeShopDetailUiState extends State<CakeShopDetailUi> {
  // ฟังก์ชันสำหรับโทรออก
  Future<void> _makePhoneCall(String phoneNumber) async {
    final Uri launchUri = Uri(
      scheme: 'tel',
      path: phoneNumber,
    );
    await launchUrl(launchUri);
  }

// ฟังก์ชันสำหรับเปิดเว็บไซต์ในเบราว์เซอร์
  Future<void> _launchInBrowser(Uri url) async {
    if (!await launchUrl(
      url,
      mode: LaunchMode.externalApplication,
    )) {
      throw Exception('Could not launch $url');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 157, 17, 7),
        title: Text(
          widget.cakeShop!.name!,
          style: TextStyle(
              fontSize: 20, fontWeight: FontWeight.bold, color: Colors.white),
        ),
        centerTitle: true,
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios, color: Colors.white),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(10),
        child: Center(
          child: Column(
            children: [
              SizedBox(height: 20),
              //แสดงรูป
              ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: Image.asset(
                  'assets/images/${widget.cakeShop!.image1!}',
                  width: 130,
                  height: 100,
                  fit: BoxFit.cover,
                ),
              ),
              SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: Image.asset(
                      'assets/images/${widget.cakeShop!.image2!}',
                      width: 130,
                      height: 100,
                      fit: BoxFit.cover,
                    ),
                  ),
                  SizedBox(width: 10),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: Image.asset(
                      'assets/images/${widget.cakeShop!.image3!}',
                      width: 130,
                      height: 100,
                      fit: BoxFit.cover,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 20),
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  widget.cakeShop!.name!,
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              SizedBox(
                height: 10,
              ),
              Text(
                widget.cakeShop!.description!,
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.normal,
                ),
              ),
              SizedBox(
                height: 10,
              ),
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'เวลาเปิด-ปิด',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              SizedBox(
                height: 10,
              ),
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  widget.cakeShop!.openCloseTime!,
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.normal,
                  ),
                ),
              ),
              SizedBox(
                height: 10,
              ),
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'ที่อยู่ร้าน',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              SizedBox(
                height: 10,
              ),
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  widget.cakeShop!.address!,
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.normal,
                  ),
                ),
              ),
              //เบอร์โทรร้าน
              SizedBox(
                height: 20,
              ),
              ElevatedButton(
                onPressed: () {
                  _makePhoneCall(widget.cakeShop!.phone!);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color.fromARGB(255, 9, 205, 45),
                  fixedSize: Size(
                    MediaQuery.of(context).size.width * 0.5,
                    40,
                  ),
                ),
                child: Text(
                  widget.cakeShop!.phone!,
                  style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.normal,
                      color: Colors.white),
                ),
              ),
              SizedBox(
                height: 15,
              ),
              //เว็บไซต์ร้าน
              ListTile(
                onTap: () {
                  _launchInBrowser(Uri.parse(widget.cakeShop!.website!));
                },
                leading: Icon(
                  FontAwesomeIcons.globe,
                  color: const Color.fromARGB(255, 230, 148, 6),
                  size: 35,
                ),
                title: Text(
                  widget.cakeShop!.website!,
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.normal,
                    color: const Color.fromARGB(255, 6, 117, 207),
                  ),
                ),
                trailing: Icon(
                  FontAwesomeIcons.angleRight,
                  color: const Color.fromARGB(255, 230, 148, 6),
                ),
              ),
              SizedBox(
                height: 10,
              ),
              //Facebook ร้าน
              InkWell(
                onTap: () {
                  _launchInBrowser(Uri.parse(widget.cakeShop!.facebook!));
                },
                child: Icon(
                  FontAwesomeIcons.facebook,
                  color: const Color.fromARGB(255, 6, 117, 207),
                  size: 35,
                ),
              ),
              SizedBox(
                height: 20,
              ),
              Container(
                width: MediaQuery.of(context).size.width,
                height: 300,
                child: FlutterMap(
                  //กำหนดตำแหน่งของแผนที่
                  options: MapOptions(
                    initialCenter: LatLng(
                      double.parse(widget.cakeShop!.latitude!),
                      double.parse(widget.cakeShop!.longitude!),
                    ),
                    initialZoom: 15.0,
                  ),
                  //วาดแผนที่
                  children: [
                    TileLayer(
                      urlTemplate:
                          'https://{s}.google.com/vt/lyrs=m,h&x={x}&y={y}&z={z}&hl=ar-MA&gl=MA',
                      subdomains: const ['mt0', 'mt1', 'mt2', 'mt3'],
                      userAgentPackageName: 'com.example.app',
                    ),
                    RichAttributionWidget(
                      attributions: [
                        TextSourceAttribution(
                          'OpenStreetMap contributors',
                          onTap: () {
                            launchUrl(
                              Uri.parse('https://openstreetmap.org/copyright'),
                            );
                          },
                        ),
                      ],
                    ),
                    MarkerLayer(
                      markers: [
                        Marker(
                          point: LatLng(
                            double.parse(widget.cakeShop!.latitude!),
                            double.parse(widget.cakeShop!.longitude!),
                          ),
                          child: InkWell(
                            onTap: () {
                              //เปิด Google Maps ด้วยพิกัดที่กำหนด
                              String googleMapsUrl =
                                  'https://www.google.com/maps/search/?api=1&query=${widget.cakeShop!.latitude!},${widget.cakeShop!.longitude!}';
                              _launchInBrowser(Uri.parse(googleMapsUrl));
                            },
                            child: Icon(
                              // FontAwesomeIcons.locationArrow,
                              Icons.location_pin,
                              color: Colors.red,
                              size: 40.0,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
