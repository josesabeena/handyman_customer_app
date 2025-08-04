import 'api_endpoint.dart';
import 'api_provider.dart';

class APIRepository {
  static final _singleton = APIRepository();

  static APIRepository get instance => _singleton;

  Future<APIResponse> login(data) async {
    return await APIProvider.instance.post(
      "https://photograpyapi.firebridge.co.za/v1/auth/login",
      data,
    );
  }

  Future<APIResponse> register(data) async {
    return await APIProvider.instance.post(ApiEndpoint.register, data);
  }

  Future<APIResponse> getCategory() async {
    return await APIProvider.instance.get(ApiEndpoint.category);
  }

  Future<APIResponse> createCategory(data) async {
    return await APIProvider.instance.post(ApiEndpoint.category, data);
  }

  Future<APIResponse> getProviders() async {
    return await APIProvider.instance.get(ApiEndpoint.providerslist);
  }

  Future<APIResponse> getProfile() async {
    return await APIProvider.instance.get(ApiEndpoint.getprofile);
  }

  Future<APIResponse> getPortfolioList(prividerId) async {
    return await APIProvider.instance.get(
      ApiEndpoint.portfolioListWithId(prividerId),
    );
  }

  Future<APIResponse> bookingPreview(data) async {
    return await APIProvider.instance.post(ApiEndpoint.bookingpreview, data);
  }

  Future<APIResponse> createBooking(data) async {
    return await APIProvider.instance.post(ApiEndpoint.createbooking, data);
  }

  Future<APIResponse> verifyBooking(data) async {
    return await APIProvider.instance.post(ApiEndpoint.bookingverify, data);
  }

  Future getServiceListByCategory(categoryId) async {
    return await APIProvider.instance.get(
      ApiEndpoint.serviceListByCategory(categoryId),
    );
  }

  Future getProductListbyId(String categoryId, String subCategoryId) async {
    return await APIProvider.instance.get(
      ApiEndpoint.productListByCategory(categoryId, subCategoryId),
    );
  }

  Future createSlotBooking(data) async {
    return await APIProvider.instance.post(ApiEndpoint.bookingslot, data);
  }

  Future getBookingHistory() async {
    return await APIProvider.instance.get(ApiEndpoint.bookinghistory);
  }

  Future getBookingAssignedHistory() async {
    return await APIProvider.instance.get(ApiEndpoint.bookingassigned);
  }

  Future updateBookingStatus(data) async {
    return await APIProvider.instance.post(
      ApiEndpoint.bookingupdatestatus,
      data,
    );
  }

  Future getAddressList() async {
    return await APIProvider.instance.get(ApiEndpoint.addresslist);
  }

  Future createAddress(data) async {
    return await APIProvider.instance.post(ApiEndpoint.addaddress, data);
  }

  /*  Future<APIResponse> checkDriverStatus(data) async {
    return await APIProvider.instance.post(ApiEndpoint.driverstatus, data);
  }

  Future<APIResponse> updateBooking(data) async {
    return await APIProvider.instance.post(ApiEndpoint.updatebooking, data);
  }
   */
}
