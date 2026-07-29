enum Flavor {
  admin,
  user,
}

class F {
  static late final Flavor appFlavor;

  static String get name => appFlavor.name;

  static String get title {
    switch (appFlavor) {
      case Flavor.admin:
        return 'Yala Match Admin';
      case Flavor.user:
        return 'Yala Match';
    }
  }

}
