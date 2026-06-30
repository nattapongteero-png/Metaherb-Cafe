import 'package:flutter/material.dart';
import '/backend/schema/structs/index.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'flutter_flow/flutter_flow_util.dart';

class FFAppState extends ChangeNotifier {
  static FFAppState _instance = FFAppState._internal();

  factory FFAppState() {
    return _instance;
  }

  FFAppState._internal();

  static void reset() {
    _instance = FFAppState._internal();
  }

  Future initializePersistedState() async {
    prefs = await SharedPreferences.getInstance();
    _safeInit(() {
      _isIntro = prefs.getBool('ff_isIntro') ?? _isIntro;
    });
    _safeInit(() {
      _islogin = prefs.getBool('ff_islogin') ?? _islogin;
    });
    _safeInit(() {
      _firstName = prefs.getString('ff_firstName') ?? _firstName;
    });
    _safeInit(() {
      _lastName = prefs.getString('ff_lastName') ?? _lastName;
    });
    _safeInit(() {
      _email = prefs.getString('ff_email') ?? _email;
    });
    _safeInit(() {
      _bottomIndex = prefs.getInt('ff_bottomIndex') ?? _bottomIndex;
    });
    _safeInit(() {
      _address = prefs.getString('ff_address') ?? _address;
    });
    _safeInit(() {
      _homeIndex = prefs.getInt('ff_homeIndex') ?? _homeIndex;
    });
    _safeInit(() {
      if (prefs.containsKey('ff_userModel')) {
        try {
          final serializedData = prefs.getString('ff_userModel') ?? '{}';
          _userModel =
              LoginModelStruct.fromSerializableMap(jsonDecode(serializedData));
        } catch (e) {
          print("Can't decode persisted data type. Error: $e.");
        }
      }
    });
  }

  void update(VoidCallback callback) {
    callback();
    notifyListeners();
  }

  late SharedPreferences prefs;

  List<NotificationStruct> _notification = [
    NotificationStruct.fromSerializableMap(jsonDecode(
        '{\"title\":\"ออเดอร์ #1042 กำลังจัดทำเครื่องดื่มของคุณ\",\"time\":\"เมื่อสักครู่\"}')),
    NotificationStruct.fromSerializableMap(jsonDecode(
        '{\"title\":\"เครื่องดื่มของคุณพร้อมรับแล้วที่เคาน์เตอร์\",\"time\":\"1 นาที\"}')),
    NotificationStruct.fromSerializableMap(jsonDecode(
        '{\"title\":\"คุณได้รับ 5 แต้มสะสมจากการสั่งล่าสุด\",\"time\":\"5 นาที\"}')),
    NotificationStruct.fromSerializableMap(jsonDecode(
        '{\"title\":\"โปรพิเศษ! ลด 20% เมนูชาทุกแก้ว วันนี้เท่านั้น\",\"time\":\"30 นาที\"}')),
    NotificationStruct.fromSerializableMap(jsonDecode(
        '{\"title\":\"เมนูใหม่ มัทฉะลาเต้ มาแล้ว ลองเลย\",\"time\":\"1 ชม.\"}')),
    NotificationStruct.fromSerializableMap(jsonDecode(
        '{\"title\":\"ขอบคุณที่อุดหนุน Metaherb\",\"time\":\"2 ชม.\"}')),
    NotificationStruct.fromSerializableMap(jsonDecode(
        '{\"title\":\"คะแนนสะสมใกล้ครบแลกเครื่องดื่มฟรีแล้ว\",\"time\":\"3 ชม.\"}')),
    NotificationStruct.fromSerializableMap(jsonDecode(
        '{\"title\":\"ออเดอร์ #1031 ทำรายการสำเร็จ\",\"time\":\"เมื่อวาน\"}')),
    NotificationStruct.fromSerializableMap(jsonDecode(
        '{\"title\":\"ยินดีต้อนรับสู่ Metaherb\",\"time\":\"2 วัน\"}'))
  ];
  List<NotificationStruct> get notification => _notification;
  set notification(List<NotificationStruct> value) {
    _notification = value;
  }

  void addToNotification(NotificationStruct value) {
    notification.add(value);
  }

  void removeFromNotification(NotificationStruct value) {
    notification.remove(value);
  }

  void removeAtIndexFromNotification(int index) {
    notification.removeAt(index);
  }

  void updateNotificationAtIndex(
    int index,
    NotificationStruct Function(NotificationStruct) updateFn,
  ) {
    notification[index] = updateFn(_notification[index]);
  }

  void insertAtIndexInNotification(int index, NotificationStruct value) {
    notification.insert(index, value);
  }

  List<CategoriesStruct> _categories = [
    CategoriesStruct.fromSerializableMap(jsonDecode(
        '{\"image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/bigbasket-app-dhruvika-ycmzrr/assets/kygcadfwjxin/cate1.png\",\"title\":\"ขนม\"}')),
    CategoriesStruct.fromSerializableMap(jsonDecode(
        '{\"image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/bigbasket-app-dhruvika-ycmzrr/assets/q3gzmgil4wom/cat2.png\",\"title\":\"เครื่องดื่ม\"}'))
  ];
  List<CategoriesStruct> get categories => _categories;
  set categories(List<CategoriesStruct> value) {
    _categories = value;
  }

  void addToCategories(CategoriesStruct value) {
    categories.add(value);
  }

  void removeFromCategories(CategoriesStruct value) {
    categories.remove(value);
  }

  void removeAtIndexFromCategories(int index) {
    categories.removeAt(index);
  }

  void updateCategoriesAtIndex(
    int index,
    CategoriesStruct Function(CategoriesStruct) updateFn,
  ) {
    categories[index] = updateFn(_categories[index]);
  }

  void insertAtIndexInCategories(int index, CategoriesStruct value) {
    categories.insert(index, value);
  }

  List<CategformodelStruct> _cateList = [
    CategformodelStruct.fromSerializableMap(jsonDecode(
        '{\"id\":\"1\",\"image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/menuorder-jw124a/assets/4ndawtufxc8z/subcate_drink1.png\",\"name\":\"กาแฟ\",\"price\":\"\",\"description\":\"\",\"catetype\":\"Drink\",\"isfav\":\"false\",\"iscart\":\"false\",\"size\":\"\",\"subtotal\":\"\",\"is_fruit\":\"false\"}')),
    CategformodelStruct.fromSerializableMap(jsonDecode(
        '{\"id\":\"2\",\"image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/menuorder-jw124a/assets/aazp9s11tfhl/subcate_drink3.png\",\"name\":\"ชา\",\"price\":\"\",\"description\":\"\",\"catetype\":\"Drink\",\"isfav\":\"false\",\"iscart\":\"false\",\"size\":\"\",\"subtotal\":\"\",\"is_fruit\":\"false\"}')),
    CategformodelStruct.fromSerializableMap(jsonDecode(
        '{\"id\":\"3\",\"image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/menuorder-jw124a/assets/krl9j8cr8e0y/subcate_drink2.png\",\"name\":\"โซดา\",\"price\":\"\",\"description\":\"\",\"catetype\":\"Drink\",\"isfav\":\"false\",\"iscart\":\"false\",\"size\":\"\",\"subtotal\":\"\",\"is_fruit\":\"false\"}')),
    CategformodelStruct.fromSerializableMap(jsonDecode(
        '{\"id\":\"4\",\"image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/menuorder-jw124a/assets/4j3bqlvb3y5g/coffee_2.png\",\"name\":\"เบเกอรี่\",\"price\":\"\",\"description\":\"\",\"catetype\":\"Dessert\",\"isfav\":\"false\",\"iscart\":\"false\",\"size\":\"\",\"subtotal\":\"\",\"is_fruit\":\"false\"}'))
  ];
  List<CategformodelStruct> get cateList => _cateList;
  set cateList(List<CategformodelStruct> value) {
    _cateList = value;
  }

  void addToCateList(CategformodelStruct value) {
    cateList.add(value);
  }

  void removeFromCateList(CategformodelStruct value) {
    cateList.remove(value);
  }

  void removeAtIndexFromCateList(int index) {
    cateList.removeAt(index);
  }

  void updateCateListAtIndex(
    int index,
    CategformodelStruct Function(CategformodelStruct) updateFn,
  ) {
    cateList[index] = updateFn(_cateList[index]);
  }

  void insertAtIndexInCateList(int index, CategformodelStruct value) {
    cateList.insert(index, value);
  }

  List<CategformodelStruct> _coffee = [
    CategformodelStruct.fromSerializableMap(jsonDecode(
        '{\"id\": \"0\", \"image\": \"assets/images/menu_cafe/drink/Coffee/Black_Coffee.png\", \"name\": \"กาแฟดำ\", \"price\": \"45\", \"description\": \"กาแฟดำเข้มข้น หอมกรุ่นแท้ ๆ\", \"catetype\": \"กาแฟ\", \"isfav\": \"false\", \"iscart\": \"false\", \"size\": \"\", \"subtotal\": \"\", \"is_fruit\": \"false\", \"sale\": \"\"}')),
    CategformodelStruct.fromSerializableMap(jsonDecode(
        '{\"id\": \"1\", \"image\": \"assets/images/menu_cafe/drink/Coffee/Black_Honey_Lemon.png\", \"name\": \"กาแฟดำน้ำผึ้งมะนาว\", \"price\": \"55\", \"description\": \"กาแฟดำผสมน้ำผึ้งมะนาว เปรี้ยวหวานสดชื่น\", \"catetype\": \"กาแฟ\", \"isfav\": \"false\", \"iscart\": \"false\", \"size\": \"\", \"subtotal\": \"\", \"is_fruit\": \"false\", \"sale\": \"\"}')),
    CategformodelStruct.fromSerializableMap(jsonDecode(
        '{\"id\": \"2\", \"image\": \"assets/images/menu_cafe/drink/Coffee/Hot_Americano.png\", \"name\": \"อเมริกาโน่ร้อน\", \"price\": \"45\", \"description\": \"กาแฟดำร้อน หอมกรุ่นเข้มข้น\", \"catetype\": \"กาแฟ\", \"isfav\": \"false\", \"iscart\": \"false\", \"size\": \"\", \"subtotal\": \"\", \"is_fruit\": \"false\", \"sale\": \"\"}')),
    CategformodelStruct.fromSerializableMap(jsonDecode(
        '{\"id\": \"3\", \"image\": \"assets/images/menu_cafe/drink/Coffee/Hot_Cappuccino.png\", \"name\": \"คาปูชิโน่ร้อน\", \"price\": \"50\", \"description\": \"เอสเพรสโซกับฟองนมนุ่ม หอมละมุน\", \"catetype\": \"กาแฟ\", \"isfav\": \"false\", \"iscart\": \"false\", \"size\": \"\", \"subtotal\": \"\", \"is_fruit\": \"false\", \"sale\": \"\"}')),
    CategformodelStruct.fromSerializableMap(jsonDecode(
        '{\"id\": \"4\", \"image\": \"assets/images/menu_cafe/drink/Coffee/Hot_Espresso.png\", \"name\": \"เอสเพรสโซร้อน\", \"price\": \"45\", \"description\": \"ช็อตเข้มข้น หอมกรุ่นแบบดั้งเดิม\", \"catetype\": \"กาแฟ\", \"isfav\": \"false\", \"iscart\": \"false\", \"size\": \"\", \"subtotal\": \"\", \"is_fruit\": \"false\", \"sale\": \"\"}')),
    CategformodelStruct.fromSerializableMap(jsonDecode(
        '{\"id\": \"5\", \"image\": \"assets/images/menu_cafe/drink/Coffee/Hot_Mocha.png\", \"name\": \"มอคค่าร้อน\", \"price\": \"55\", \"description\": \"กาแฟผสมช็อกโกแลต หอมหวานกลมกล่อม\", \"catetype\": \"กาแฟ\", \"isfav\": \"false\", \"iscart\": \"false\", \"size\": \"\", \"subtotal\": \"\", \"is_fruit\": \"false\", \"sale\": \"\"}')),
    CategformodelStruct.fromSerializableMap(jsonDecode(
        '{\"id\": \"6\", \"image\": \"assets/images/menu_cafe/drink/Coffee/Iced_Americano.png\", \"name\": \"อเมริกาโน่เย็น\", \"price\": \"45\", \"description\": \"กาแฟดำเย็นเข้มข้น สดชื่นชื่นใจ\", \"catetype\": \"กาแฟ\", \"isfav\": \"false\", \"iscart\": \"false\", \"size\": \"\", \"subtotal\": \"\", \"is_fruit\": \"false\", \"sale\": \"\"}')),
    CategformodelStruct.fromSerializableMap(jsonDecode(
        '{\"id\": \"7\", \"image\": \"assets/images/menu_cafe/drink/Coffee/Iced_Cappuccino.png\", \"name\": \"คาปูชิโน่เย็น\", \"price\": \"50\", \"description\": \"คาปูชิโน่เย็นกับฟองนมนุ่ม\", \"catetype\": \"กาแฟ\", \"isfav\": \"false\", \"iscart\": \"false\", \"size\": \"\", \"subtotal\": \"\", \"is_fruit\": \"false\", \"sale\": \"\"}')),
    CategformodelStruct.fromSerializableMap(jsonDecode(
        '{\"id\": \"8\", \"image\": \"assets/images/menu_cafe/drink/Coffee/Iced_Caramel_Macchiato.png\", \"name\": \"คาราเมลมัคคิอาโต้เย็น\", \"price\": \"60\", \"description\": \"ลาเต้เย็นราดคาราเมลหอมหวาน\", \"catetype\": \"กาแฟ\", \"isfav\": \"false\", \"iscart\": \"false\", \"size\": \"\", \"subtotal\": \"\", \"is_fruit\": \"false\", \"sale\": \"\"}')),
    CategformodelStruct.fromSerializableMap(jsonDecode(
        '{\"id\": \"9\", \"image\": \"assets/images/menu_cafe/drink/Coffee/Iced_Coconut_Americano.png\", \"name\": \"อเมริกาโน่มะพร้าวเย็น\", \"price\": \"55\", \"description\": \"อเมริกาโน่ผสมน้ำมะพร้าว หอมหวานธรรมชาติ\", \"catetype\": \"กาแฟ\", \"isfav\": \"false\", \"iscart\": \"false\", \"size\": \"\", \"subtotal\": \"\", \"is_fruit\": \"false\", \"sale\": \"\"}')),
    CategformodelStruct.fromSerializableMap(jsonDecode(
        '{\"id\": \"10\", \"image\": \"assets/images/menu_cafe/drink/Coffee/Iced_Coconut_Latte.png\", \"name\": \"ลาเต้มะพร้าวเย็น\", \"price\": \"60\", \"description\": \"ลาเต้ผสมน้ำมะพร้าว หอมมันละมุน\", \"catetype\": \"กาแฟ\", \"isfav\": \"false\", \"iscart\": \"false\", \"size\": \"\", \"subtotal\": \"\", \"is_fruit\": \"false\", \"sale\": \"\"}')),
    CategformodelStruct.fromSerializableMap(jsonDecode(
        '{\"id\": \"11\", \"image\": \"assets/images/menu_cafe/drink/Coffee/Iced_Espresso.png\", \"name\": \"เอสเพรสโซเย็น\", \"price\": \"45\", \"description\": \"เอสเพรสโซช็อตเข้มแบบเย็น\", \"catetype\": \"กาแฟ\", \"isfav\": \"false\", \"iscart\": \"false\", \"size\": \"\", \"subtotal\": \"\", \"is_fruit\": \"false\", \"sale\": \"\"}')),
    CategformodelStruct.fromSerializableMap(jsonDecode(
        '{\"id\": \"12\", \"image\": \"assets/images/menu_cafe/drink/Coffee/Iced_Latte.png\", \"name\": \"ลาเต้เย็น\", \"price\": \"50\", \"description\": \"เอสเพรสโซกับนมสตีมนุ่มละมุน เย็นชื่นใจ\", \"catetype\": \"กาแฟ\", \"isfav\": \"false\", \"iscart\": \"false\", \"size\": \"\", \"subtotal\": \"\", \"is_fruit\": \"false\", \"sale\": \"\"}')),
    CategformodelStruct.fromSerializableMap(jsonDecode(
        '{\"id\": \"13\", \"image\": \"assets/images/menu_cafe/drink/Coffee/Iced_Mocha.png\", \"name\": \"มอคค่าเย็น\", \"price\": \"55\", \"description\": \"กาแฟช็อกโกแลตเย็น หอมหวานเข้มข้น\", \"catetype\": \"กาแฟ\", \"isfav\": \"false\", \"iscart\": \"false\", \"size\": \"\", \"subtotal\": \"\", \"is_fruit\": \"false\", \"sale\": \"\"}')),
    CategformodelStruct.fromSerializableMap(jsonDecode(
        '{\"id\": \"14\", \"image\": \"assets/images/menu_cafe/drink/Coffee/Iced_Orange_Americano.png\", \"name\": \"อเมริกาโน่ส้มเย็น\", \"price\": \"55\", \"description\": \"อเมริกาโน่ผสมส้ม เปรี้ยวหอมสดชื่น\", \"catetype\": \"กาแฟ\", \"isfav\": \"false\", \"iscart\": \"false\", \"size\": \"\", \"subtotal\": \"\", \"is_fruit\": \"true\", \"sale\": \"\"}')),
    CategformodelStruct.fromSerializableMap(jsonDecode(
        '{\"id\": \"15\", \"image\": \"assets/images/menu_cafe/drink/Coffee/Iced_Yuzu_Americano.png\", \"name\": \"อเมริกาโน่ยูซุเย็น\", \"price\": \"55\", \"description\": \"อเมริกาโน่ผสมยูซุ หอมเปรี้ยวสดชื่น\", \"catetype\": \"กาแฟ\", \"isfav\": \"false\", \"iscart\": \"false\", \"size\": \"\", \"subtotal\": \"\", \"is_fruit\": \"true\", \"sale\": \"\"}')),
    CategformodelStruct.fromSerializableMap(jsonDecode(
        '{\"id\": \"16\", \"image\": \"assets/images/menu_cafe/drink/Tea/Assam_Milk_Tea.png\", \"name\": \"ชานมอัสสัม\", \"price\": \"50\", \"description\": \"ชาอัสสัมเข้มข้นกับนม หอมกลมกล่อม\", \"catetype\": \"ชา\", \"isfav\": \"false\", \"iscart\": \"false\", \"size\": \"\", \"subtotal\": \"\", \"is_fruit\": \"false\", \"sale\": \"\"}')),
    CategformodelStruct.fromSerializableMap(jsonDecode(
        '{\"id\": \"17\", \"image\": \"assets/images/menu_cafe/drink/Tea/Camellia_Milk_Tea.png\", \"name\": \"ชานมคามิเลีย\", \"price\": \"50\", \"description\": \"ชานมหอมละมุน รสนุ่มกลมกล่อม\", \"catetype\": \"ชา\", \"isfav\": \"false\", \"iscart\": \"false\", \"size\": \"\", \"subtotal\": \"\", \"is_fruit\": \"false\", \"sale\": \"\"}')),
    CategformodelStruct.fromSerializableMap(jsonDecode(
        '{\"id\": \"18\", \"image\": \"assets/images/menu_cafe/drink/Tea/Green_Tea_Coconut.png\", \"name\": \"ชาเขียวมะพร้าว\", \"price\": \"55\", \"description\": \"ชาเขียวผสมน้ำมะพร้าว หอมสดชื่น\", \"catetype\": \"ชา\", \"isfav\": \"false\", \"iscart\": \"false\", \"size\": \"\", \"subtotal\": \"\", \"is_fruit\": \"false\", \"sale\": \"\"}')),
    CategformodelStruct.fromSerializableMap(jsonDecode(
        '{\"id\": \"19\", \"image\": \"assets/images/menu_cafe/drink/Tea/Green_Tea_Latte.png\", \"name\": \"ชาเขียวลาเต้\", \"price\": \"55\", \"description\": \"ชาเขียวกับนมสด หอมมันละมุน\", \"catetype\": \"ชา\", \"isfav\": \"false\", \"iscart\": \"false\", \"size\": \"\", \"subtotal\": \"\", \"is_fruit\": \"false\", \"sale\": \"\"}')),
    CategformodelStruct.fromSerializableMap(jsonDecode(
        '{\"id\": \"20\", \"image\": \"assets/images/menu_cafe/drink/Tea/Green_Tea.png\", \"name\": \"ชาเขียว\", \"price\": \"45\", \"description\": \"ชาเขียวแท้ หอมสดชื่น\", \"catetype\": \"ชา\", \"isfav\": \"false\", \"iscart\": \"false\", \"size\": \"\", \"subtotal\": \"\", \"is_fruit\": \"false\", \"sale\": \"\"}')),
    CategformodelStruct.fromSerializableMap(jsonDecode(
        '{\"id\": \"21\", \"image\": \"assets/images/menu_cafe/drink/Tea/Iced_Black_Tea.png\", \"name\": \"ชาดำเย็น\", \"price\": \"40\", \"description\": \"ชาดำเย็นหอมกรุ่น สดชื่น\", \"catetype\": \"ชา\", \"isfav\": \"false\", \"iscart\": \"false\", \"size\": \"\", \"subtotal\": \"\", \"is_fruit\": \"false\", \"sale\": \"\"}')),
    CategformodelStruct.fromSerializableMap(jsonDecode(
        '{\"id\": \"22\", \"image\": \"assets/images/menu_cafe/drink/Tea/Iced_Honey_Lemon_Tea.png\", \"name\": \"ชามะนาวน้ำผึ้งเย็น\", \"price\": \"45\", \"description\": \"ชามะนาวผสมน้ำผึ้ง เปรี้ยวหวานชื่นใจ\", \"catetype\": \"ชา\", \"isfav\": \"false\", \"iscart\": \"false\", \"size\": \"\", \"subtotal\": \"\", \"is_fruit\": \"true\", \"sale\": \"\"}')),
    CategformodelStruct.fromSerializableMap(jsonDecode(
        '{\"id\": \"23\", \"image\": \"assets/images/menu_cafe/drink/Tea/Iced_Lemon_Tea.png\", \"name\": \"ชามะนาวเย็น\", \"price\": \"45\", \"description\": \"ชามะนาวเย็น เปรี้ยวสดชื่น\", \"catetype\": \"ชา\", \"isfav\": \"false\", \"iscart\": \"false\", \"size\": \"\", \"subtotal\": \"\", \"is_fruit\": \"true\", \"sale\": \"\"}')),
    CategformodelStruct.fromSerializableMap(jsonDecode(
        '{\"id\": \"24\", \"image\": \"assets/images/menu_cafe/drink/Tea/Jasmine_Milk_Tea.png\", \"name\": \"ชานมมะลิ\", \"price\": \"50\", \"description\": \"ชานมกลิ่นมะลิ หอมละมุน\", \"catetype\": \"ชา\", \"isfav\": \"false\", \"iscart\": \"false\", \"size\": \"\", \"subtotal\": \"\", \"is_fruit\": \"false\", \"sale\": \"\"}')),
    CategformodelStruct.fromSerializableMap(jsonDecode(
        '{\"id\": \"25\", \"image\": \"assets/images/menu_cafe/drink/Tea/Osmanthus_Milk_Tea.png\", \"name\": \"ชานมหอมหมื่นลี้\", \"price\": \"55\", \"description\": \"ชานมกลิ่นดอกหอมหมื่นลี้ หอมหวานละมุน\", \"catetype\": \"ชา\", \"isfav\": \"false\", \"iscart\": \"false\", \"size\": \"\", \"subtotal\": \"\", \"is_fruit\": \"false\", \"sale\": \"\"}')),
    CategformodelStruct.fromSerializableMap(jsonDecode(
        '{\"id\": \"26\", \"image\": \"assets/images/menu_cafe/drink/Tea/Pure_Matcha_Coconut.png\", \"name\": \"มัทฉะมะพร้าว\", \"price\": \"60\", \"description\": \"มัทฉะแท้ผสมน้ำมะพร้าว หอมเข้มสดชื่น\", \"catetype\": \"ชา\", \"isfav\": \"false\", \"iscart\": \"false\", \"size\": \"\", \"subtotal\": \"\", \"is_fruit\": \"false\", \"sale\": \"\"}')),
    CategformodelStruct.fromSerializableMap(jsonDecode(
        '{\"id\": \"27\", \"image\": \"assets/images/menu_cafe/drink/Tea/Pure_Matcha.png\", \"name\": \"มัทฉะแท้\", \"price\": \"55\", \"description\": \"มัทฉะญี่ปุ่นแท้ เข้มข้นกลมกล่อม\", \"catetype\": \"ชา\", \"isfav\": \"false\", \"iscart\": \"false\", \"size\": \"\", \"subtotal\": \"\", \"is_fruit\": \"false\", \"sale\": \"\"}')),
    CategformodelStruct.fromSerializableMap(jsonDecode(
        '{\"id\": \"28\", \"image\": \"assets/images/menu_cafe/drink/Tea/Thai_Tea_Coconut.png\", \"name\": \"ชาไทยมะพร้าว\", \"price\": \"55\", \"description\": \"ชาไทยผสมน้ำมะพร้าว หอมหวานมัน\", \"catetype\": \"ชา\", \"isfav\": \"false\", \"iscart\": \"false\", \"size\": \"\", \"subtotal\": \"\", \"is_fruit\": \"false\", \"sale\": \"\"}')),
    CategformodelStruct.fromSerializableMap(jsonDecode(
        '{\"id\": \"29\", \"image\": \"assets/images/menu_cafe/drink/Tea/Thai_Tea.png\", \"name\": \"ชาไทย\", \"price\": \"45\", \"description\": \"ชาไทยสูตรเข้มข้น หอมหวานมันกลมกล่อม\", \"catetype\": \"ชา\", \"isfav\": \"false\", \"iscart\": \"false\", \"size\": \"\", \"subtotal\": \"\", \"is_fruit\": \"false\", \"sale\": \"\"}')),
    CategformodelStruct.fromSerializableMap(jsonDecode(
        '{\"id\": \"30\", \"image\": \"assets/images/menu_cafe/drink/Milk/Butterfly_Pea_Latte.png\", \"name\": \"อัญชันลาเต้\", \"price\": \"50\", \"description\": \"อัญชันกับนมสด สีสวยหอมมัน\", \"catetype\": \"นม\", \"isfav\": \"false\", \"iscart\": \"false\", \"size\": \"\", \"subtotal\": \"\", \"is_fruit\": \"false\", \"sale\": \"\"}')),
    CategformodelStruct.fromSerializableMap(jsonDecode(
        '{\"id\": \"31\", \"image\": \"assets/images/menu_cafe/drink/Milk/Caramel_Milk.png\", \"name\": \"นมคาราเมล\", \"price\": \"50\", \"description\": \"นมสดผสมคาราเมล หอมหวานละมุน\", \"catetype\": \"นม\", \"isfav\": \"false\", \"iscart\": \"false\", \"size\": \"\", \"subtotal\": \"\", \"is_fruit\": \"false\", \"sale\": \"\"}')),
    CategformodelStruct.fromSerializableMap(jsonDecode(
        '{\"id\": \"32\", \"image\": \"assets/images/menu_cafe/drink/Milk/Coconut_Milk.png\", \"name\": \"นมมะพร้าว\", \"price\": \"50\", \"description\": \"นมสดผสมมะพร้าว หอมมันธรรมชาติ\", \"catetype\": \"นม\", \"isfav\": \"false\", \"iscart\": \"false\", \"size\": \"\", \"subtotal\": \"\", \"is_fruit\": \"false\", \"sale\": \"\"}')),
    CategformodelStruct.fromSerializableMap(jsonDecode(
        '{\"id\": \"33\", \"image\": \"assets/images/menu_cafe/drink/Milk/Iced_Cocoa.png\", \"name\": \"โกโก้เย็น\", \"price\": \"50\", \"description\": \"โกโก้เข้มข้นเย็น หอมหวานชื่นใจ\", \"catetype\": \"นม\", \"isfav\": \"false\", \"iscart\": \"false\", \"size\": \"\", \"subtotal\": \"\", \"is_fruit\": \"false\", \"sale\": \"\"}')),
    CategformodelStruct.fromSerializableMap(jsonDecode(
        '{\"id\": \"34\", \"image\": \"assets/images/menu_cafe/drink/Milk/Mint_Dark_Cocoa.png\", \"name\": \"โกโก้เข้มมินต์\", \"price\": \"55\", \"description\": \"โกโก้เข้มผสมมินต์ หอมเย็นสดชื่น\", \"catetype\": \"นม\", \"isfav\": \"false\", \"iscart\": \"false\", \"size\": \"\", \"subtotal\": \"\", \"is_fruit\": \"false\", \"sale\": \"\"}')),
    CategformodelStruct.fromSerializableMap(jsonDecode(
        '{\"id\": \"35\", \"image\": \"assets/images/menu_cafe/drink/Milk/Pink_Milk.png\", \"name\": \"นมชมพู\", \"price\": \"45\", \"description\": \"นมเย็นสีชมพู หวานละมุนน่ารัก\", \"catetype\": \"นม\", \"isfav\": \"false\", \"iscart\": \"false\", \"size\": \"\", \"subtotal\": \"\", \"is_fruit\": \"false\", \"sale\": \"\"}')),
    CategformodelStruct.fromSerializableMap(jsonDecode(
        '{\"id\": \"36\", \"image\": \"assets/images/menu_cafe/drink/Milk/Strawberry_Milk.png\", \"name\": \"นมสตรอว์เบอร์รี\", \"price\": \"50\", \"description\": \"นมสดผสมสตรอว์เบอร์รี หวานละมุน\", \"catetype\": \"นม\", \"isfav\": \"false\", \"iscart\": \"false\", \"size\": \"\", \"subtotal\": \"\", \"is_fruit\": \"true\", \"sale\": \"\"}')),
    CategformodelStruct.fromSerializableMap(jsonDecode(
        '{\"id\": \"37\", \"image\": \"assets/images/menu_cafe/drink/Milk/Sweet_Potato_Milk.png\", \"name\": \"นมมันม่วง\", \"price\": \"55\", \"description\": \"นมสดผสมมันม่วง หอมหวานเนียนนุ่ม\", \"catetype\": \"นม\", \"isfav\": \"false\", \"iscart\": \"false\", \"size\": \"\", \"subtotal\": \"\", \"is_fruit\": \"false\", \"sale\": \"\"}')),
    CategformodelStruct.fromSerializableMap(jsonDecode(
        '{\"id\": \"38\", \"image\": \"assets/images/menu_cafe/drink/Soda/Blue_Hawaii_Soda.png\", \"name\": \"โซดาบลูฮาวาย\", \"price\": \"50\", \"description\": \"โซดาสีฟ้าสดใส ซ่าสดชื่น\", \"catetype\": \"โซดา\", \"isfav\": \"false\", \"iscart\": \"false\", \"size\": \"\", \"subtotal\": \"\", \"is_fruit\": \"false\", \"sale\": \"\"}')),
    CategformodelStruct.fromSerializableMap(jsonDecode(
        '{\"id\": \"39\", \"image\": \"assets/images/menu_cafe/drink/Soda/Butterfly_Pea_Lemon_Soda.png\", \"name\": \"โซดาอัญชันมะนาว\", \"price\": \"45\", \"description\": \"อัญชันมะนาวโซดา สีสวยซ่าสดชื่น\", \"catetype\": \"โซดา\", \"isfav\": \"false\", \"iscart\": \"false\", \"size\": \"\", \"subtotal\": \"\", \"is_fruit\": \"true\", \"sale\": \"\"}')),
    CategformodelStruct.fromSerializableMap(jsonDecode(
        '{\"id\": \"40\", \"image\": \"assets/images/menu_cafe/drink/Soda/Honey_Lemon_Soda.png\", \"name\": \"โซดาน้ำผึ้งมะนาว\", \"price\": \"45\", \"description\": \"น้ำผึ้งมะนาวโซดา เปรี้ยวหวานกำลังดี\", \"catetype\": \"โซดา\", \"isfav\": \"false\", \"iscart\": \"false\", \"size\": \"\", \"subtotal\": \"\", \"is_fruit\": \"true\", \"sale\": \"\"}')),
    CategformodelStruct.fromSerializableMap(jsonDecode(
        '{\"id\": \"41\", \"image\": \"assets/images/menu_cafe/drink/Soda/Lychee_Soda.png\", \"name\": \"โซดาลิ้นจี่\", \"price\": \"50\", \"description\": \"ลิ้นจี่โซดา หอมหวานซ่าสดชื่น\", \"catetype\": \"โซดา\", \"isfav\": \"false\", \"iscart\": \"false\", \"size\": \"\", \"subtotal\": \"\", \"is_fruit\": \"true\", \"sale\": \"\"}')),
    CategformodelStruct.fromSerializableMap(jsonDecode(
        '{\"id\": \"42\", \"image\": \"assets/images/menu_cafe/drink/Soda/Pineapple_Soda.png\", \"name\": \"โซดาสับปะรด\", \"price\": \"50\", \"description\": \"สับปะรดโซดา เปรี้ยวหวานซ่า\", \"catetype\": \"โซดา\", \"isfav\": \"false\", \"iscart\": \"false\", \"size\": \"\", \"subtotal\": \"\", \"is_fruit\": \"true\", \"sale\": \"\"}')),
    CategformodelStruct.fromSerializableMap(jsonDecode(
        '{\"id\": \"43\", \"image\": \"assets/images/menu_cafe/drink/Soda/Plum_Soda.png\", \"name\": \"โซดาบ๊วย\", \"price\": \"45\", \"description\": \"บ๊วยโซดา เปรี้ยวอมหวานชื่นใจ\", \"catetype\": \"โซดา\", \"isfav\": \"false\", \"iscart\": \"false\", \"size\": \"\", \"subtotal\": \"\", \"is_fruit\": \"true\", \"sale\": \"\"}')),
    CategformodelStruct.fromSerializableMap(jsonDecode(
        '{\"id\": \"44\", \"image\": \"assets/images/menu_cafe/drink/Soda/Pure_Matcha_Lemon_Soda.png\", \"name\": \"โซดามัทฉะมะนาว\", \"price\": \"55\", \"description\": \"มัทฉะมะนาวโซดา เข้มข้นสดชื่น\", \"catetype\": \"โซดา\", \"isfav\": \"false\", \"iscart\": \"false\", \"size\": \"\", \"subtotal\": \"\", \"is_fruit\": \"true\", \"sale\": \"\"}')),
    CategformodelStruct.fromSerializableMap(jsonDecode(
        '{\"id\": \"45\", \"image\": \"assets/images/menu_cafe/drink/Soda/Red_Lime_Soda.png\", \"name\": \"โซดามะนาวแดง\", \"price\": \"45\", \"description\": \"มะนาวแดงโซดา ซ่าเปรี้ยวสดชื่น\", \"catetype\": \"โซดา\", \"isfav\": \"false\", \"iscart\": \"false\", \"size\": \"\", \"subtotal\": \"\", \"is_fruit\": \"true\", \"sale\": \"\"}')),
    CategformodelStruct.fromSerializableMap(jsonDecode(
        '{\"id\": \"46\", \"image\": \"assets/images/menu_cafe/drink/Soda/Rose_Soda.png\", \"name\": \"โซดากุหลาบ\", \"price\": \"50\", \"description\": \"กลิ่นกุหลาบโซดา หอมหวานละมุน\", \"catetype\": \"โซดา\", \"isfav\": \"false\", \"iscart\": \"false\", \"size\": \"\", \"subtotal\": \"\", \"is_fruit\": \"false\", \"sale\": \"\"}')),
    CategformodelStruct.fromSerializableMap(jsonDecode(
        '{\"id\": \"47\", \"image\": \"assets/images/menu_cafe/drink/Soda/Strawberry_Soda.png\", \"name\": \"โซดาสตรอว์เบอร์รี\", \"price\": \"50\", \"description\": \"สตรอว์เบอร์รีซ่า หวานอมเปรี้ยว\", \"catetype\": \"โซดา\", \"isfav\": \"false\", \"iscart\": \"false\", \"size\": \"\", \"subtotal\": \"\", \"is_fruit\": \"true\", \"sale\": \"\"}')),
    CategformodelStruct.fromSerializableMap(jsonDecode(
        '{\"id\": \"48\", \"image\": \"assets/images/menu_cafe/drink/Soda/apple_soda.png\", \"name\": \"โซดาแอปเปิล\", \"price\": \"50\", \"description\": \"แอปเปิลโซดา หอมหวานซ่าสดชื่น\", \"catetype\": \"โซดา\", \"isfav\": \"false\", \"iscart\": \"false\", \"size\": \"\", \"subtotal\": \"\", \"is_fruit\": \"true\", \"sale\": \"\"}')),
    CategformodelStruct.fromSerializableMap(jsonDecode(
        '{\"id\": \"49\", \"image\": \"assets/images/menu_cafe/dessert/Bakery/Blueberry_Cream_Cheese_Croffle.png\", \"name\": \"ครอฟเฟิลบลูเบอร์รีครีมชีส\", \"price\": \"65\", \"description\": \"ครอฟเฟิลกรอบนุ่มกับบลูเบอร์รีครีมชีส\", \"catetype\": \"เบเกอรี่\", \"isfav\": \"false\", \"iscart\": \"false\", \"size\": \"\", \"subtotal\": \"\", \"is_fruit\": \"true\", \"sale\": \"\"}')),
    CategformodelStruct.fromSerializableMap(jsonDecode(
        '{\"id\": \"50\", \"image\": \"assets/images/menu_cafe/dessert/Bakery/Blueberry_Croffle.png\", \"name\": \"ครอฟเฟิลบลูเบอร์รี\", \"price\": \"60\", \"description\": \"ครอฟเฟิลกรอบนุ่มราดบลูเบอร์รี\", \"catetype\": \"เบเกอรี่\", \"isfav\": \"false\", \"iscart\": \"false\", \"size\": \"\", \"subtotal\": \"\", \"is_fruit\": \"true\", \"sale\": \"\"}')),
    CategformodelStruct.fromSerializableMap(jsonDecode(
        '{\"id\": \"51\", \"image\": \"assets/images/menu_cafe/dessert/Bakery/Brownie.png\", \"name\": \"บราวนี่\", \"price\": \"45\", \"description\": \"บราวนี่ช็อกโกแลตเข้มข้น หนึบหนับ\", \"catetype\": \"เบเกอรี่\", \"isfav\": \"false\", \"iscart\": \"false\", \"size\": \"\", \"subtotal\": \"\", \"is_fruit\": \"false\", \"sale\": \"\"}')),
    CategformodelStruct.fromSerializableMap(jsonDecode(
        '{\"id\": \"52\", \"image\": \"assets/images/menu_cafe/dessert/Bakery/Egg_Trat.png\", \"name\": \"ทาร์ตไข่\", \"price\": \"40\", \"description\": \"ทาร์ตไข่หอมหวาน เนื้อนุ่มละมุน\", \"catetype\": \"เบเกอรี่\", \"isfav\": \"false\", \"iscart\": \"false\", \"size\": \"\", \"subtotal\": \"\", \"is_fruit\": \"false\", \"sale\": \"\"}')),
    CategformodelStruct.fromSerializableMap(jsonDecode(
        '{\"id\": \"53\", \"image\": \"assets/images/menu_cafe/dessert/Bakery/Mini_Donuts.png\", \"name\": \"มินิโดนัท\", \"price\": \"45\", \"description\": \"โดนัทชิ้นเล็กนุ่มหวาน ทานเพลิน\", \"catetype\": \"เบเกอรี่\", \"isfav\": \"false\", \"iscart\": \"false\", \"size\": \"\", \"subtotal\": \"\", \"is_fruit\": \"false\", \"sale\": \"\"}')),
    CategformodelStruct.fromSerializableMap(jsonDecode(
        '{\"id\": \"54\", \"image\": \"assets/images/menu_cafe/dessert/Bakery/Mixed_Fruit_Whipped_Cream_Croffle.png\", \"name\": \"ครอฟเฟิลผลไม้รวมวิปครีม\", \"price\": \"65\", \"description\": \"ครอฟเฟิลผลไม้รวมกับวิปครีมหอมหวาน\", \"catetype\": \"เบเกอรี่\", \"isfav\": \"false\", \"iscart\": \"false\", \"size\": \"\", \"subtotal\": \"\", \"is_fruit\": \"true\", \"sale\": \"\"}')),
    CategformodelStruct.fromSerializableMap(jsonDecode(
        '{\"id\": \"55\", \"image\": \"assets/images/menu_cafe/dessert/Bakery/Muffin.png\", \"name\": \"มัฟฟิน\", \"price\": \"45\", \"description\": \"มัฟฟินเนื้อนุ่ม หอมหวานกำลังดี\", \"catetype\": \"เบเกอรี่\", \"isfav\": \"false\", \"iscart\": \"false\", \"size\": \"\", \"subtotal\": \"\", \"is_fruit\": \"false\", \"sale\": \"\"}')),
    CategformodelStruct.fromSerializableMap(jsonDecode(
        '{\"id\": \"56\", \"image\": \"assets/images/menu_cafe/dessert/Bakery/Oreo_Whipped_Cream_Croffle.png\", \"name\": \"ครอฟเฟิลโอริโอ้วิปครีม\", \"price\": \"60\", \"description\": \"ครอฟเฟิลกับโอริโอ้และวิปครีม\", \"catetype\": \"เบเกอรี่\", \"isfav\": \"false\", \"iscart\": \"false\", \"size\": \"\", \"subtotal\": \"\", \"is_fruit\": \"false\", \"sale\": \"\"}')),
    CategformodelStruct.fromSerializableMap(jsonDecode(
        '{\"id\": \"57\", \"image\": \"assets/images/menu_cafe/dessert/Bakery/Strawberry_Banana_Whipped_Cream_Croffle.png\", \"name\": \"ครอฟเฟิลสตรอว์เบอร์รีกล้วยวิปครีม\", \"price\": \"65\", \"description\": \"ครอฟเฟิลสตรอว์เบอร์รีกล้วยกับวิปครีม\", \"catetype\": \"เบเกอรี่\", \"isfav\": \"false\", \"iscart\": \"false\", \"size\": \"\", \"subtotal\": \"\", \"is_fruit\": \"true\", \"sale\": \"\"}')),
    CategformodelStruct.fromSerializableMap(jsonDecode(
        '{\"id\": \"58\", \"image\": \"assets/images/menu_cafe/dessert/Thai_Desserts/Coconut_Jelly.png\", \"name\": \"วุ้นกะทิ\", \"price\": \"35\", \"description\": \"วุ้นกะทิหอมมัน เนื้อนุ่มเย็นชื่นใจ\", \"catetype\": \"ขนมไทย\", \"isfav\": \"false\", \"iscart\": \"false\", \"size\": \"\", \"subtotal\": \"\", \"is_fruit\": \"false\", \"sale\": \"\"}')),
    CategformodelStruct.fromSerializableMap(jsonDecode(
        '{\"id\": \"59\", \"image\": \"assets/images/menu_cafe/dessert/Thai_Desserts/Khanom_Chan.png\", \"name\": \"ขนมชั้น\", \"price\": \"35\", \"description\": \"ขนมชั้นหอมหวาน เนื้อเหนียวนุ่ม\", \"catetype\": \"ขนมไทย\", \"isfav\": \"false\", \"iscart\": \"false\", \"size\": \"\", \"subtotal\": \"\", \"is_fruit\": \"false\", \"sale\": \"\"}')),
    CategformodelStruct.fromSerializableMap(jsonDecode(
        '{\"id\": \"60\", \"image\": \"assets/images/menu_cafe/dessert/Thai_Desserts/Khanom_Piak_Pun.png\", \"name\": \"ขนมเปียกปูน\", \"price\": \"35\", \"description\": \"ขนมเปียกปูนหอมกะทิ หวานละมุน\", \"catetype\": \"ขนมไทย\", \"isfav\": \"false\", \"iscart\": \"false\", \"size\": \"\", \"subtotal\": \"\", \"is_fruit\": \"false\", \"sale\": \"\"}'))
  ];
  List<CategformodelStruct> get coffee => _coffee;
  set coffee(List<CategformodelStruct> value) {
    _coffee = value;
  }

  void addToCoffee(CategformodelStruct value) {
    coffee.add(value);
  }

  void removeFromCoffee(CategformodelStruct value) {
    coffee.remove(value);
  }

  void removeAtIndexFromCoffee(int index) {
    coffee.removeAt(index);
  }

  void updateCoffeeAtIndex(
    int index,
    CategformodelStruct Function(CategformodelStruct) updateFn,
  ) {
    coffee[index] = updateFn(_coffee[index]);
  }

  void insertAtIndexInCoffee(int index, CategformodelStruct value) {
    coffee.insert(index, value);
  }

  List<CategformodelStruct> _productnew = [
    CategformodelStruct.fromSerializableMap(jsonDecode(
        '{\"id\": \"0\", \"image\": \"assets/images/menu_cafe/drink/Coffee/Iced_Yuzu_Americano.png\", \"name\": \"อเมริกาโน่ยูซุเย็น\", \"price\": \"55\", \"catetype\": \"new\", \"isfav\": \"false\", \"sale\": \"\"}')),
    CategformodelStruct.fromSerializableMap(jsonDecode(
        '{\"id\": \"1\", \"image\": \"assets/images/menu_cafe/dessert/Bakery/Blueberry_Cream_Cheese_Croffle.png\", \"name\": \"ครอฟเฟิลบลูเบอร์รีครีมชีส\", \"price\": \"65\", \"catetype\": \"new\", \"isfav\": \"false\", \"sale\": \"\"}')),
    CategformodelStruct.fromSerializableMap(jsonDecode(
        '{\"id\": \"2\", \"image\": \"assets/images/menu_cafe/drink/Soda/Rose_Soda.png\", \"name\": \"โซดากุหลาบ\", \"price\": \"50\", \"catetype\": \"new\", \"isfav\": \"false\", \"sale\": \"\"}')),
    CategformodelStruct.fromSerializableMap(jsonDecode(
        '{\"id\": \"3\", \"image\": \"assets/images/menu_cafe/drink/Milk/Sweet_Potato_Milk.png\", \"name\": \"นมมันม่วง\", \"price\": \"55\", \"catetype\": \"new\", \"isfav\": \"false\", \"sale\": \"\"}'))
  ];
  List<CategformodelStruct> get productnew => _productnew;
  set productnew(List<CategformodelStruct> value) {
    _productnew = value;
  }

  void addToProductnew(CategformodelStruct value) {
    productnew.add(value);
  }

  void removeFromProductnew(CategformodelStruct value) {
    productnew.remove(value);
  }

  void removeAtIndexFromProductnew(int index) {
    productnew.removeAt(index);
  }

  void updateProductnewAtIndex(
    int index,
    CategformodelStruct Function(CategformodelStruct) updateFn,
  ) {
    productnew[index] = updateFn(_productnew[index]);
  }

  void insertAtIndexInProductnew(int index, CategformodelStruct value) {
    productnew.insert(index, value);
  }

  List<CategformodelStruct> _productsale = [
    CategformodelStruct.fromSerializableMap(jsonDecode(
        '{\"id\": \"0\", \"image\": \"assets/images/menu_cafe/drink/Coffee/Iced_Latte.png\", \"name\": \"ลาเต้เย็น\", \"price\": \"45\", \"description\": \"ลาเต้เย็นนุ่มละมุน ราคาพิเศษ\", \"catetype\": \"sale\", \"isfav\": \"false\", \"iscart\": \"false\", \"size\": \"\", \"subtotal\": \"\", \"is_fruit\": \"false\", \"sale\": \"50\"}')),
    CategformodelStruct.fromSerializableMap(jsonDecode(
        '{\"id\": \"1\", \"image\": \"assets/images/menu_cafe/drink/Tea/Thai_Tea.png\", \"name\": \"ชาไทย\", \"price\": \"39\", \"description\": \"ชาไทยหอมมัน ลดพิเศษวันนี้\", \"catetype\": \"sale\", \"isfav\": \"false\", \"iscart\": \"false\", \"size\": \"\", \"subtotal\": \"\", \"is_fruit\": \"false\", \"sale\": \"45\"}')),
    CategformodelStruct.fromSerializableMap(jsonDecode(
        '{\"id\": \"2\", \"image\": \"assets/images/menu_cafe/drink/Tea/Pure_Matcha.png\", \"name\": \"มัทฉะแท้\", \"price\": \"49\", \"description\": \"มัทฉะเข้มข้น ลดวันนี้\", \"catetype\": \"sale\", \"isfav\": \"false\", \"iscart\": \"false\", \"size\": \"\", \"subtotal\": \"\", \"is_fruit\": \"false\", \"sale\": \"55\"}')),
    CategformodelStruct.fromSerializableMap(jsonDecode(
        '{\"id\": \"3\", \"image\": \"assets/images/menu_cafe/drink/Coffee/Iced_Caramel_Macchiato.png\", \"name\": \"คาราเมลมัคคิอาโต้เย็น\", \"price\": \"55\", \"description\": \"คาราเมลมัคคิอาโต้ ราคาพิเศษ\", \"catetype\": \"sale\", \"isfav\": \"false\", \"iscart\": \"false\", \"size\": \"\", \"subtotal\": \"\", \"is_fruit\": \"false\", \"sale\": \"60\"}')),
    CategformodelStruct.fromSerializableMap(jsonDecode(
        '{\"id\": \"4\", \"image\": \"assets/images/menu_cafe/dessert/Bakery/Blueberry_Croffle.png\", \"name\": \"ครอฟเฟิลบลูเบอร์รี\", \"price\": \"55\", \"description\": \"ครอฟเฟิลบลูเบอร์รี โปรพิเศษ\", \"catetype\": \"sale\", \"isfav\": \"false\", \"iscart\": \"false\", \"size\": \"\", \"subtotal\": \"\", \"is_fruit\": \"false\", \"sale\": \"65\"}'))
  ];
  List<CategformodelStruct> get productsale => _productsale;
  set productsale(List<CategformodelStruct> value) {
    _productsale = value;
  }

  void addToProductsale(CategformodelStruct value) {
    productsale.add(value);
  }

  void removeFromProductsale(CategformodelStruct value) {
    productsale.remove(value);
  }

  void removeAtIndexFromProductsale(int index) {
    productsale.removeAt(index);
  }

  void updateProductsaleAtIndex(
    int index,
    CategformodelStruct Function(CategformodelStruct) updateFn,
  ) {
    productsale[index] = updateFn(_productsale[index]);
  }

  void insertAtIndexInProductsale(int index, CategformodelStruct value) {
    productsale.insert(index, value);
  }

  List<SwipmodelStruct> _swiplist = [
    SwipmodelStruct.fromSerializableMap(jsonDecode(
        '{\"image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/bigbasket-app-dhruvika-ycmzrr/assets/hyyykf52n26b/masala1.png\",\"name\":\"Garam masala\",\"price\":\"\$16.00\"}')),
    SwipmodelStruct.fromSerializableMap(jsonDecode(
        '{\"image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/bigbasket-app-dhruvika-ycmzrr/assets/gdi3gc5lkm5n/veg4.png\",\"name\":\"Spinch\",\"price\":\"\$24.00\"}')),
    SwipmodelStruct.fromSerializableMap(jsonDecode(
        '{\"image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/bigbasket-app-dhruvika-ycmzrr/assets/dsb96yw1p9jb/deo4.png\",\"name\":\"Organic Stick\",\"price\":\"\$16.00\"}'))
  ];
  List<SwipmodelStruct> get swiplist => _swiplist;
  set swiplist(List<SwipmodelStruct> value) {
    _swiplist = value;
  }

  void addToSwiplist(SwipmodelStruct value) {
    swiplist.add(value);
  }

  void removeFromSwiplist(SwipmodelStruct value) {
    swiplist.remove(value);
  }

  void removeAtIndexFromSwiplist(int index) {
    swiplist.removeAt(index);
  }

  void updateSwiplistAtIndex(
    int index,
    SwipmodelStruct Function(SwipmodelStruct) updateFn,
  ) {
    swiplist[index] = updateFn(_swiplist[index]);
  }

  void insertAtIndexInSwiplist(int index, SwipmodelStruct value) {
    swiplist.insert(index, value);
  }

  List<SearchmodelStruct> _searchList = [
    SearchmodelStruct.fromSerializableMap(jsonDecode('{\"name\":\"ลาเต้\"}')),
    SearchmodelStruct.fromSerializableMap(jsonDecode('{\"name\":\"ชาไทย\"}')),
    SearchmodelStruct.fromSerializableMap(jsonDecode('{\"name\":\"มัทฉะ\"}')),
    SearchmodelStruct.fromSerializableMap(jsonDecode('{\"name\":\"อเมริกาโน่\"}')),
    SearchmodelStruct.fromSerializableMap(jsonDecode('{\"name\":\"สมูทตี้\"}')),
    SearchmodelStruct.fromSerializableMap(jsonDecode('{\"name\":\"บราวนี่\"}'))
  ];
  List<SearchmodelStruct> get searchList => _searchList;
  set searchList(List<SearchmodelStruct> value) {
    _searchList = value;
  }

  void addToSearchList(SearchmodelStruct value) {
    searchList.add(value);
  }

  void removeFromSearchList(SearchmodelStruct value) {
    searchList.remove(value);
  }

  void removeAtIndexFromSearchList(int index) {
    searchList.removeAt(index);
  }

  void updateSearchListAtIndex(
    int index,
    SearchmodelStruct Function(SearchmodelStruct) updateFn,
  ) {
    searchList[index] = updateFn(_searchList[index]);
  }

  void insertAtIndexInSearchList(int index, SearchmodelStruct value) {
    searchList.insert(index, value);
  }

  bool _isIntro = false;
  bool get isIntro => _isIntro;
  set isIntro(bool value) {
    _isIntro = value;
    prefs.setBool('ff_isIntro', value);
  }

  bool _islogin = false;
  bool get islogin => _islogin;
  set islogin(bool value) {
    _islogin = value;
    prefs.setBool('ff_islogin', value);
  }

  int _introIndex = 0;
  int get introIndex => _introIndex;
  set introIndex(int value) {
    _introIndex = value;
  }

  List<CategoriesStruct> _profile = [
    CategoriesStruct.fromSerializableMap(jsonDecode(
        '{\"image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/bigbasket-app-dhruvika-ycmzrr/assets/cy50r6tx18ui/profile1.png\",\"title\":\"My profile\"}')),
    CategoriesStruct.fromSerializableMap(jsonDecode(
        '{\"image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/bigbasket-app-dhruvika-ycmzrr/assets/p7z65cbetl9w/profile2.png\",\"title\":\"Security\"}')),
    CategoriesStruct.fromSerializableMap(jsonDecode(
        '{\"image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/bigbasket-app-dhruvika-ycmzrr/assets/18brr2rr7gzn/profile3.png\",\"title\":\"Settings\"}')),
    CategoriesStruct.fromSerializableMap(jsonDecode(
        '{\"image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/bigbasket-app-dhruvika-ycmzrr/assets/yyzh8oyy8j79/profile4.png\",\"title\":\"My favorite\"}')),
    CategoriesStruct.fromSerializableMap(jsonDecode(
        '{\"image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/bigbasket-app-dhruvika-ycmzrr/assets/adt4e4tntf6r/profile5.png\",\"title\":\"Privacy policy\"}')),
    CategoriesStruct.fromSerializableMap(jsonDecode(
        '{\"image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/bigbasket-app-dhruvika-ycmzrr/assets/vefx6evlyffv/security2.png\",\"title\":\"Notification\"}')),
    CategoriesStruct.fromSerializableMap(jsonDecode(
        '{\"image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/bigbasket-app-dhruvika-ycmzrr/assets/iv9m80msnxhe/profile6.png\",\"title\":\"Logout\"}'))
  ];
  List<CategoriesStruct> get profile => _profile;
  set profile(List<CategoriesStruct> value) {
    _profile = value;
  }

  void addToProfile(CategoriesStruct value) {
    profile.add(value);
  }

  void removeFromProfile(CategoriesStruct value) {
    profile.remove(value);
  }

  void removeAtIndexFromProfile(int index) {
    profile.removeAt(index);
  }

  void updateProfileAtIndex(
    int index,
    CategoriesStruct Function(CategoriesStruct) updateFn,
  ) {
    profile[index] = updateFn(_profile[index]);
  }

  void insertAtIndexInProfile(int index, CategoriesStruct value) {
    profile.insert(index, value);
  }

  List<CategoriesStruct> _setting = [
    CategoriesStruct.fromSerializableMap(jsonDecode(
        '{\"image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/bigbasket-app-dhruvika-ycmzrr/assets/he3ofgv7jyuo/setting1.png\",\"title\":\"About us\"}')),
    CategoriesStruct.fromSerializableMap(jsonDecode(
        '{\"image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/bigbasket-app-dhruvika-ycmzrr/assets/etv40ab78bl9/setting2.png\",\"title\":\"Help\"}')),
    CategoriesStruct.fromSerializableMap(jsonDecode(
        '{\"image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/bigbasket-app-dhruvika-ycmzrr/assets/m1duljp65v60/setting3.png\",\"title\":\"Feedback\"}'))
  ];
  List<CategoriesStruct> get setting => _setting;
  set setting(List<CategoriesStruct> value) {
    _setting = value;
  }

  void addToSetting(CategoriesStruct value) {
    setting.add(value);
  }

  void removeFromSetting(CategoriesStruct value) {
    setting.remove(value);
  }

  void removeAtIndexFromSetting(int index) {
    setting.removeAt(index);
  }

  void updateSettingAtIndex(
    int index,
    CategoriesStruct Function(CategoriesStruct) updateFn,
  ) {
    setting[index] = updateFn(_setting[index]);
  }

  void insertAtIndexInSetting(int index, CategoriesStruct value) {
    setting.insert(index, value);
  }

  List<String> _searchList1 = [];
  List<String> get searchList1 => _searchList1;
  set searchList1(List<String> value) {
    _searchList1 = value;
  }

  void addToSearchList1(String value) {
    searchList1.add(value);
  }

  void removeFromSearchList1(String value) {
    searchList1.remove(value);
  }

  void removeAtIndexFromSearchList1(int index) {
    searchList1.removeAt(index);
  }

  void updateSearchList1AtIndex(
    int index,
    String Function(String) updateFn,
  ) {
    searchList1[index] = updateFn(_searchList1[index]);
  }

  void insertAtIndexInSearchList1(int index, String value) {
    searchList1.insert(index, value);
  }

  String _firstName = '';
  String get firstName => _firstName;
  set firstName(String value) {
    _firstName = value;
    prefs.setString('ff_firstName', value);
  }

  String _lastName = '';
  String get lastName => _lastName;
  set lastName(String value) {
    _lastName = value;
    prefs.setString('ff_lastName', value);
  }

  String _email = '';
  String get email => _email;
  set email(String value) {
    _email = value;
    prefs.setString('ff_email', value);
  }

  int _addedaddress = 0;
  int get addedaddress => _addedaddress;
  set addedaddress(int value) {
    _addedaddress = value;
  }

  int _bottomIndex = 0;
  int get bottomIndex => _bottomIndex;
  set bottomIndex(int value) {
    _bottomIndex = value;
    prefs.setInt('ff_bottomIndex', value);
  }

  String _address = '4517 washington ave. manchester, kentucky 39495';
  String get address => _address;
  set address(String value) {
    _address = value;
    prefs.setString('ff_address', value);
  }

  List<CheckoutStruct> _checkoutList = [
    CheckoutStruct.fromSerializableMap(jsonDecode(
        '{\"id\":\"0\",\"image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/bigbasket-app-dhruvika-ycmzrr/assets/0umr74kco94a/gpay.png\",\"name\":\"Google pay\",\"number\":\"XXXX XXXX 125\",\"isselected\":\"0\"}')),
    CheckoutStruct.fromSerializableMap(jsonDecode(
        '{\"id\":\"1\",\"image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/bigbasket-app-dhruvika-ycmzrr/assets/7ie1q5i49fzv/papal.png\",\"name\":\"Paypal\",\"number\":\"XXXX XXXX 369\",\"isselected\":\"1\"}')),
    CheckoutStruct.fromSerializableMap(jsonDecode(
        '{\"id\":\"2\",\"image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/bigbasket-app-dhruvika-ycmzrr/assets/ymfyearrfngv/Group_1171275531.png\",\"name\":\"Visa\",\"number\":\"XXXX XXXX 158\",\"isselected\":\"2\"}'))
  ];
  List<CheckoutStruct> get checkoutList => _checkoutList;
  set checkoutList(List<CheckoutStruct> value) {
    _checkoutList = value;
  }

  void addToCheckoutList(CheckoutStruct value) {
    checkoutList.add(value);
  }

  void removeFromCheckoutList(CheckoutStruct value) {
    checkoutList.remove(value);
  }

  void removeAtIndexFromCheckoutList(int index) {
    checkoutList.removeAt(index);
  }

  void updateCheckoutListAtIndex(
    int index,
    CheckoutStruct Function(CheckoutStruct) updateFn,
  ) {
    checkoutList[index] = updateFn(_checkoutList[index]);
  }

  void insertAtIndexInCheckoutList(int index, CheckoutStruct value) {
    checkoutList.insert(index, value);
  }

  int _payment = 0;
  int get payment => _payment;
  set payment(int value) {
    _payment = value;
  }

  int _select = 0;
  int get select => _select;
  set select(int value) {
    _select = value;
  }

  String _type = 'Office';
  String get type => _type;
  set type(String value) {
    _type = value;
  }

  List<CategformodelStruct> _basketList = [
    CategformodelStruct.fromSerializableMap(jsonDecode(
        '{\"id\":\"0\",\"image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/menuorder-jw124a/assets/4j3bqlvb3y5g/coffee_2.png\",\"name\":\"คาเฟ่ลาเต้\",\"price\":\"55\",\"description\":\"เอสเพรสโซกับนมสตีมนุ่มละมุน\",\"catetype\":\"กาแฟ\",\"isfav\":\"false\",\"iscart\":\"false\",\"size\":\"กลาง\",\"subtotal\":\"1\",\"is_fruit\":\"false\"}'))
  ];
  List<CategformodelStruct> get basketList => _basketList;
  set basketList(List<CategformodelStruct> value) {
    _basketList = value;
  }

  void addToBasketList(CategformodelStruct value) {
    basketList.add(value);
  }

  void removeFromBasketList(CategformodelStruct value) {
    basketList.remove(value);
  }

  void removeAtIndexFromBasketList(int index) {
    basketList.removeAt(index);
  }

  void updateBasketListAtIndex(
    int index,
    CategformodelStruct Function(CategformodelStruct) updateFn,
  ) {
    basketList[index] = updateFn(_basketList[index]);
  }

  void insertAtIndexInBasketList(int index, CategformodelStruct value) {
    basketList.insert(index, value);
  }

  int _homeIndex = 0;
  int get homeIndex => _homeIndex;
  set homeIndex(int value) {
    _homeIndex = value;
    prefs.setInt('ff_homeIndex', value);
  }

  LoginModelStruct _userModel = LoginModelStruct();
  LoginModelStruct get userModel => _userModel;
  set userModel(LoginModelStruct value) {
    _userModel = value;
    prefs.setString('ff_userModel', value.serialize());
  }

  void updateUserModelStruct(Function(LoginModelStruct) updateFn) {
    updateFn(_userModel);
    prefs.setString('ff_userModel', _userModel.serialize());
  }

  bool _sweet = true;
  bool get sweet => _sweet;
  set sweet(bool value) {
    _sweet = value;
  }

  int _mon = 0;
  int get mon => _mon;
  set mon(int value) {
    _mon = value;
  }

  int _tue = 0;
  int get tue => _tue;
  set tue(int value) {
    _tue = value;
  }

  int _wed = 0;
  int get wed => _wed;
  set wed(int value) {
    _wed = value;
  }

  int _thu = 0;
  int get thu => _thu;
  set thu(int value) {
    _thu = value;
  }

  int _fri = 0;
  int get fri => _fri;
  set fri(int value) {
    _fri = value;
  }

  int _sat = 0;
  int get sat => _sat;
  set sat(int value) {
    _sat = value;
  }

  int _sun = 0;
  int get sun => _sun;
  set sun(int value) {
    _sun = value;
  }

  int _allday = 0;
  int get allday => _allday;
  set allday(int value) {
    _allday = value;
  }
}

void _safeInit(Function() initializeField) {
  try {
    initializeField();
  } catch (_) {}
}

Future _safeInitAsync(Function() initializeField) async {
  try {
    await initializeField();
  } catch (_) {}
}
