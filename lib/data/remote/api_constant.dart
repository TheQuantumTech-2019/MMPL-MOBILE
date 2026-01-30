class ApiConstant {
  static const String baseUrl = 'https://app.manojmotors.com/api';
 // static const String baseUrl = 'https://projectdemosite.com/api';


  //static const String baseUrl800 = 'http://127.0.0.1:8000/api/';



  static const String login = '$baseUrl/employee/login';
  static const String productList = '$baseUrl/productList';
  static const String getCustomer = '$baseUrl/customerList';
  static const String addCart = '$baseUrl/addCart';
  static const String getCartCustomer = '$baseUrl/getCart/';
  static const String removeCartItem = '$baseUrl/removeCart/';
  static const String clearAllCartItem = '$baseUrl/AllCartRemove/';
  static const String addLeave = '$baseUrl/addLeave';
  static const String editLeave = '$baseUrl/editLeave';
  static const String cancelLeave1 = '$baseUrl/cancelLeave';
  static const String getLeaveList = '$baseUrl/getLeaveList';
  static const String addTour = '$baseUrl/addTourExpense';
  static const String getExpenseList = '$baseUrl/getTourItemList';
  static const String cartCustomerList = '$baseUrl/getCartCustomerList';
  static const String getProductById = '$baseUrl/getProductById/';
  static const String placeOrder = '$baseUrl/placeOrder';
  static const String downloadTourPdf = '$baseUrl/downloadTourPdf?date=';
  static const String downloadOrderPdf = '$baseUrl/downloadOrderPdf/';
    // static const String downloadOutstandingOrderPdf = '$baseUrl/downloadOrderPdf/';
  static const String uploadTourExpenseImage = '$baseUrl/uploadTourExpenseImage';
 // static const String orderItemList = '$baseUrl/orderItemList/2?offset=0&limit=20';

  static const String getProfile = '$baseUrl/employee/getProfile';
  static const String getTotalOrder = '$baseUrl/getTotalOrder';
  static const String updatePassword = '$baseUrl/employee/updatePassword';

  static const String updateQty = '$baseUrl/updateQty';
  static const String checkInAttendece = '$baseUrl/checkInAttendece';
  static const String checkOutAttendece = '$baseUrl/checkOutAttendece';
  static const String getAttendeceStatus = '$baseUrl/getAttendeceStatus';
  static const String addCurrentLocation = '$baseUrl/addCurrentLocation';
  static const String pendingOrderItemList = '$baseUrl/pendingOrderItemList/';
  static const String orderList = '$baseUrl/orderList';
  static const String getTourItemAndDate = '$baseUrl/getTourItemAndDate';
  static const String getOutStanding = '$baseUrl/getOutStanding/';
  static const String getPendingOrder = '$baseUrl/getPenddingOrder/';
}
