abstract class ServicesAPiAbstract {
  Future getServiceCategories();
  Future getVendorServiceDetails(String categoryId);
  Future getServiceByCategory(String categoryId);
  Future getServiceByBusiness();
}
