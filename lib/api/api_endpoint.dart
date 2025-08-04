class ApiEndpoint {
  // Auth URL
  static String get login => "auth/login";
  static String get register => "auth/register";
  static String get getprofile => "user/profile";

  static String get category => "category";
  static String serviceListByCategory(String categoryId) =>
      "service?categoryId=$categoryId";
  static String productListByCategory(
    String categoryId,
    String subCategoryId,
  ) => "product?categoryId=$categoryId&subCategoryId=$subCategoryId";

  static String get providerslist => "provider/list";
  static String portfolioListWithId(String id) =>
      "provider-portfolio/list?id=$id";

  // Bookings URL
  static String get createbooking => "booking/create";
  static String get bookingpreview => "booking/preview";
  static String get bookingverify => "booking/verify";
  static String get bookingslot => "booking/slot";
  static String get bookinghistory => "booking/History";
  static String get bookingassigned => "booking/assigned";
  static String get bookingupdatestatus => "booking/update-status";

  //Address URL
  static String get addresslist => "address";
   static String get addaddress => "address/create";
}
