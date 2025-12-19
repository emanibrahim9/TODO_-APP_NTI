import 'package:flutter/material.dart' ;
import 'package:flutter_svg/flutter_svg.dart';
class CustomSvgWrapper extends StatelessWidget {
  const CustomSvgWrapper( {super.key, required this.path, this.width, this.height, this.color,});

  final String path;
  final double? width;
  final double? height;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    return SvgPicture.asset(path,width: width,height:height,
      colorFilter:color != null ? ColorFilter.mode(color!, BlendMode.srcIn) : null,);
  }
}
