enum VillageItemType {
  house,
  tree,
  snowman,
  streetLamp,
  road,
  bakery,
  church,
  christmasMarket,
  christmasTree,
  iceRink,
  santaHouse,
}

extension VillageItemTypeExtension on VillageItemType {
  String get title => switch (this) {
    VillageItemType.house => 'Wohnhaus',
    VillageItemType.tree => 'Tanne',
    VillageItemType.snowman => 'Schneemann',
    VillageItemType.streetLamp => 'Straßenlaterne',
    VillageItemType.road => 'Straße',
    VillageItemType.bakery => 'Bäckerei',
    VillageItemType.church => 'Kirche',
    VillageItemType.christmasMarket => 'Weihnachtsmarkt',
    VillageItemType.christmasTree => 'Weihnachtsbaum',
    VillageItemType.iceRink => 'Eislaufbahn',
    VillageItemType.santaHouse => 'Nikolaushaus',
  };

  int get cost => switch (this) {
    VillageItemType.house => 100,
    VillageItemType.tree => 25,
    VillageItemType.snowman => 50,
    VillageItemType.streetLamp => 40,
    VillageItemType.road => 10,
    VillageItemType.bakery => 200,
    VillageItemType.church => 300,
    VillageItemType.christmasMarket => 350,
    VillageItemType.christmasTree => 150,
    VillageItemType.iceRink => 250,
    VillageItemType.santaHouse => 200,
  };

  bool get catchesSnow => switch (this) {
    VillageItemType.road => false,
    VillageItemType.iceRink => false,
    _ => true,
  };

  bool get supportsLighting => switch (this) {
    VillageItemType.house => true,
    VillageItemType.bakery => true,
    VillageItemType.church => true,
    VillageItemType.streetLamp => true,
    VillageItemType.christmasMarket => true,
    VillageItemType.christmasTree => true,
    VillageItemType.santaHouse => true,
    _ => false,
  };

  String get assetPath => switch (this) {
    VillageItemType.house => 'assets/images/buildings/house.png',

    VillageItemType.tree => 'assets/images/decorations/tree.png',

    VillageItemType.snowman => 'assets/images/decorations/snowman.png',

    VillageItemType.streetLamp => 'assets/images/decorations/street_lamp.png',

    VillageItemType.road => 'assets/images/terrain/road_tile.png',

    VillageItemType.bakery => 'assets/images/buildings/bakery.png',

    VillageItemType.church => 'assets/images/buildings/church.png',

    VillageItemType.christmasMarket =>
      'assets/images/buildings/christmas_market.png',

    VillageItemType.christmasTree =>
      'assets/images/decorations/christmas_tree.png',

    VillageItemType.iceRink => 'assets/images/buildings/ice_rink.png',

    VillageItemType.santaHouse => 'assets/images/buildings/santa_house.png',
  };

  String get illuminatedAssetPath {
    if (!supportsLighting) return assetPath;

    return assetPath.replaceFirst('.png', '_lit.png');
  }
}
