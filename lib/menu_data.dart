import 'package:flutter/material.dart';

class MenuCategory {
  final String title;
  final IconData icon;
  final Color color;
  final List<String> subMenus;

  const MenuCategory({
    required this.title,
    required this.icon,
    required this.color,
    required this.subMenus,
  });
}

//メニューまとめ
const List<MenuCategory> menuCategories = [
  MenuCategory(
    title: '麺類',
    icon: Icons.ramen_dining,
    color: Color(0xFFFFA000),
    subMenus: [
      'ラーメン',
      'うどん',
      'そば',
      'まぜそば',
      'つけ麺',
      '油そば',
      'カレーうどん',
      '焼きそば',
      'ナポリタン',
    ],
  ),
  MenuCategory(
    title: '定食',
    icon: Icons.rice_bowl,
    color: Color(0xFF795548),
    subMenus: [
      '唐揚げ定食',
      '刺身定食',
      '生姜焼き定食',
      '餃子定食',
      '焼き魚定食',
      '炒め定食',
      'ハンバーグ定食',
      'すき焼き定食',
      'フライ定食',
    ],
  ),
  MenuCategory(
    title: '洋食',
    icon: Icons.local_dining,
    color: Color(0xFFD32F2F),
    subMenus: [
      'ステーキ',
      'ピザ',
      'パスタ',
      'ハンバーガー',
      'オムライス',
      'ソテー',
      'エビフライ',
      'ローストビーフ',
      'ロールキャベツ',
    ],
  ),

  MenuCategory(
    title: '中華',
    icon: Icons.soup_kitchen_rounded,
    color: Color(0xFFE57373),
    subMenus: [
      '中華そば',
      '担々麺',
      'チャーハン',
      '天津飯',
      '小籠包',
      'エビチリ',
      '酢豚',
      '麻婆豆腐',
      '回鍋肉',
    ],
  ),
  MenuCategory(
    title: '韓国',
    icon: Icons.whatshot,
    color: Color(0xFF00897B),
    subMenus: [
      'ビビンバ',
      'クッパ',
      'トッポキ',
      'キンパ',
      'サムギョプサル',
      'プルコギ',
      'カムジャタン',
      'スンドゥブチゲ',
      'タッカンマリ',
    ],
  ),
  MenuCategory(
    title: 'アジアン',
    icon: Icons.dinner_dining,
    color: Color(0xFFFF5722),
    subMenus: [
      'ガパオライス',
      'トムヤムクン',
      'フォー',
      'パッタイ',
      'バインミー',
      'バインセオ',
      'カオマンガイ',
      'バターチキンカレー',
      'タンドリーチキン',
    ],
  ),
  MenuCategory(
    title: '海鮮',
    icon: Icons.set_meal,
    color: Color(0xFFFFB300),
    subMenus: [
      '回転寿司',
      '塩焼き',
      'あら煮',
      'あら汁',
      '味噌煮',
      'なめろう',
      '刺身',
      '海鮮丼',
      '照り焼き'
    ],
  ),
  MenuCategory(
    title: '揚げ物',
    icon: Icons.hot_tub_outlined,
    color: Color(0xFFEC407A),
    subMenus: [
      'とんかつ',
      '牛かつ',
      'アジフライ',
      'カキフライ',
      'メンチカツ',
      '天ぷら',
      'フライドチキン',
      'コロッケ',
      'チキン南蛮',
    ],
  ),
  MenuCategory(
    title: 'デザート',
    icon: Icons.cake,
    color: Color(0xFF8D6E63),
    subMenus: [
      'アイスクリーム',
      'ケーキ',
      'パンケーキ',
      'パイ',
      'プリン',
      'パン',
      'ドーナツ',
      'パフェ',
      'カフェ',
    ],
  ),
];
