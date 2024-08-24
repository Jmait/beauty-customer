abstract class ServicesAPiAbstract {
  Future getServiceCategories();
  Future getVendorServiceDetails(String categoryId);
  Future getServiceByCategory(String categoryId);
  Future getServiceByBusiness();
  Future getAllBusiness(
      Map<String, bool>? param, bool sponsored, List<String?> similarStores);
}
