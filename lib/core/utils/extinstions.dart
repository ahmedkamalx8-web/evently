import 'package:flutter/cupertino.dart';
import 'package:intl/intl.dart';

extension EbochTimeFormat on int{
  String formateDate(String format){

    return DateFormat(format).format(DateTime.fromMillisecondsSinceEpoch(this));
  }

}
extension Spacing on num{
Widget get spaceVertical{
  return SizedBox(height: toDouble(),);

}Widget get spaceHorizontal{
  return SizedBox(width: toDouble(),);

}

}