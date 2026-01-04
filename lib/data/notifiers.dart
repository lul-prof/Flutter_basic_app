import 'package:flutter/widgets.dart';


//ValueNotifier: holds the data
//valueListenableBuilder: Listen to the  data(no need for state)

ValueNotifier<int> selectedPageNotifier=ValueNotifier(0);
ValueNotifier<bool> isDarkNotifier=ValueNotifier(true);