# 開発TODO

```Plain text
lib
├─ themedata
│   ├─ app_color.dart
│   └─ app_text.dart
├─ components/
├─ screens/
├─ model/
├─ services/ 
└─ providers/
main.dart
test/
└─ widget_test.dart
中略
.gitignore
pubspec.lock
pubspec.yaml
README.md
```

1. お店を準備する
  * flutter createコマンドを打つ
  * GitHubと連携させる
  * 使うパッケージを入れる
  
  ```shell
  flutter pub add flutter_riverpod firebase_ai image_picker shared_preferences flutter_chat_ui
  ```

2. お店に棚を並べる
 * テーマの色を決める
    ```Dart
    /*
    Flutterのバージョンが3.50.1でflutter/material.dartが非推奨になったため、package: material_ui/material_ui.dartにしております。

    参考url: 
    ・https://docs.flutter.dev/release/breaking-changes/material-ui-and-cupertino-ui
    ・https://flutter.dev/blog/whats-new-in-flutter-3-50?_gl=1*1vy307p*_gcl_au*NzE3MjMxNzYwLjE3OTU3ODM3MzA.*_ga*MTg4OTc5MDE4Ny4xNzc4NzMwMTA2*_ga_04YGWK0175*czE3OTYxOTE2NTkkbzU2JGcxJHQxNzk2MTkxNzUwJGo2MCRsMCRoMA..

    */

    import 'package:material_ui/material_ui.dart';

    class AppColorTheme {
        static const Color mainColor = Color(0xFFF2E3D5);
        static const Color greenColor = Color(0xFF4CAF50);
        static const Color orangeColor = Color(0xFFF3722C);
        static const Color messageBackColor = Color(0xFFD9D9D9);
        static const Color white = Color(0xFFFFFFFF);
        static const Color black = Color(0xFF1A1A1A);

        static ThemeData get light => ThemeData(
            useMaterial3: true,
            scaffoldBackgroundColor: mainColor,
            colorScheme: const ColorScheme.light(
                primary: mainColor,
                onPrimary: white,
                secondary: greenColor,
                onSecondary: white,
                tertiary: orangeColor,
                onTertiary: white,
                surface: white,
                onSurface: black,
            )
        );
    }
    ```

    ---
  ```Dart
  import 'package:material_ui/material_ui.dart';
  import 'package:google_fonts/google_fonts.dart';

  class AppText {
    static TextTheme get appTextFonts => GoogleFonts.kiwiMaruTextTheme(
      Get.textTheme,
    );
  }


  ```

 * 下のバー(NavigationBar)を設定する(チャットアイコン/カートアイコン)

 ```Dart
  //Scaffoldより上は省略
  NavigationBar(
    onDestinationSelected: (int index) {
      setState(() {
        currentPageIndex = index;
      });
    },
    
    destinations: const <Widget> [
      NavigationDestination(
        icon: Icon(Icons.chat_bubble_outlined),
        selectedIcon: Icon(Icons.chat_bubble)
      ),
      NavigationDestination(
        icon: Icon(Icons.shopping_bag_outlined),
        selectedIcon: Icon(Icons.shopping_bag)
      )
    ]
  )
 


 ```
 * ボタンを押したらそれぞれの画面に移動できるようにする
 
  ### チャット画面
  * チャット画面の下に入力画面(TextField)を配置

3. レジと冷蔵庫を動かす
 * レシピデータを作る(Recipeクラス)
 * Riverpodを使い、ダミーレシピを作り、登録・削除ができるようにする
 * SharedPreferencesAsyncを使ってスマホに保存できるようにする

4. カメラをつける
 * image_pickerパッケージを使いカメラ撮影・写真選択ができるようにする

5. 専属シェフを呼ぶ(Gemini API連携/チャットUI)
 * Firebase初期設定
 * firebase_ai 🤝 flutter_chat_ui → 写真 + 文字から15分レシピを作ってもらう
 * AIの返答の中にある+ボタンでお気に入りの料理をリストに登録できる

6. 仕上げ
 * テストする
 * わざとエラーを起こしてみる(Assert？)
 * エラーメッセージを出す
 * 母親に触ってもらう→修正
     
___

## 後でやること
  - 新規チャットを立ち上げられるようにする
  - フィルター機能を実装
  - SwiftのLiquid GlassをNavigationBarのところに置く
  - お気に入り画面を作る 