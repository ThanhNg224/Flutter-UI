import 'package:google_maps_flutter/google_maps_flutter.dart';

class Atm {
  String? shopName;
  String? address;
  String? time;
  String? thumbNail;
  LatLng? locationCoords;

  Atm({this.shopName, this.address, this.time, this.thumbNail, this.locationCoords});
}

final List<Atm> atmList = [
  Atm(
      shopName: 'Location 1',
      address: 'Nhà hát Lớn',
      time: '4Min',
      locationCoords: LatLng(21.026214789706824, 105.86122326963905),
      thumbNail: 'https://lh3.googleusercontent.com/gps-proxy/ALd4DhE3xFtEHYLcg3B5iBGNcU4bVzmCrHvdOupitakB3kuzwWWwtP85XXHW1rGbfRBv5vSKmK9c5UnNssssvXDUpZuDXV3AFzvsAeCrHnCG3Cw5Q8jNHro6j_XahgPK5sI9lZgAVQCIyzk_-ER7ZVeeSY30yGOlZa4YTzHmNHd-A_qm9Vp6n1kCryw5=w408-h272-k-no'),
  Atm(
      shopName: 'Location 2',
      address: 'Lăng Bác',
      time: '5Min',
      locationCoords: LatLng(21.037127596756743, 105.8353640701691),
      thumbNail: 'https://lh5.googleusercontent.com/p/AF1QipNk0hiKji1aeJiKGmyWvsQkokDlNbXQyJufTMiV=w408-h307-k-no'),
  Atm(
      shopName: 'Location 3',
      address: 'Hồ Hoàn Kiếm',
      time: '6Min',
      locationCoords: LatLng(21.027859316947932, 105.85227272699794),
      thumbNail: 'https://lh5.googleusercontent.com/p/AF1QipN3-_0wrzFsf30vYg5nR6mwLroFyNp-qYsnV6B6=w408-h246-k-no'),
  Atm(
      shopName: 'Location 4',
      address: 'Hoàng Thành Thăng Long',
      time: '7Min',
      locationCoords: LatLng(21.036027288543146, 105.84244921719726),
      thumbNail: 'https://lh5.googleusercontent.com/p/AF1QipOCl26ad64r-kpHcqMJFbRAoy8rt_OdM5hGDkaf=w408-h306-k-no'),
  Atm(
      shopName: 'Location 5',
      address: 'Văn Miếu',
      time: '8Min',
      locationCoords: LatLng(21.02861699543999, 105.83815482134301),
      thumbNail: 'https://lh5.googleusercontent.com/p/AF1QipO6afkO-K6SXbrj8NFvzKsFJSHWKbj9vCGxRjUc=w408-h272-k-no')
];
