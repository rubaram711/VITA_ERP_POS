

const String baseUrl='https://backoffice.vita-erp.com/vita_erp_backend_test/public/api'; //test version
const String baseImage='https://backoffice.vita-erp.com/vita_erp_backend_test/storage/app/public/';
// const String baseImage='https://backoffice.vita-erp.com/vita_erp_backend/public/';
const String staticImage='https://backoffice.vita-erp.com/vita_erp_backend/public/storage/default.jpeg';

const kUsersUrl='$baseUrl/users';
const kLoginUrl='$baseUrl/auth/login';
const kClientUrl='$baseUrl/clients';
const kGetFieldsForCreateClientUrl='$baseUrl/clients/create';
const kGetAllQuotationsUrl='$baseUrl/quotations';
const kStoreQuotationUrl='$baseUrl/quotations';
const kDeleteQuotationUrl='$baseUrl/quotations';
const kGetFieldsForCreateQuotationUrl='$baseUrl/quotations/create';
const kGetAllProductsUrl='$baseUrl/items';
const kAddProductUrl='$baseUrl/items/store';
const kDeleteProductUrl='$baseUrl/items';
const kGetFieldsForCreateProductUrl='$baseUrl/items/create';
const kPosUrl='$baseUrl/pos-terminals';
const kCurrenciesUrl='$baseUrl/currencies';
const kConvertCurrenciesUrl='$baseUrl/currencies/convert';
const kGetRateUrl='$baseUrl/currencies/get-rate';
const kCompanyCurrenciesUrl='$baseUrl/company-currencies';
const kDeleteManualRateUrl='$baseUrl/currencies/exchange/manual/delete';
const kUpdateManualRateUrl='$baseUrl/currencies/exchange/manual/update';
const kAddManualRateUrl='$baseUrl/company-currencies/manual-rates';
const kCompanyRatesUrl='$baseUrl/currencies/exchange/company';
const kPriceListUrl='$baseUrl/price-lists';


const kCategoriesUrl='$baseUrl/categories';

const kGetCurrenciesUrl='$baseUrl/config/currencies';
const kSendOrderUrl='$baseUrl/orders';
const kDeleteOrdersUrl='$baseUrl/orders/delete';
const kCreateWarehouseUrl='$baseUrl/warehouses';
const kGetWarehouseUrl='$baseUrl/warehouses';
const kDeleteWarehouseUrl='$baseUrl/warehouses';
const kUpdateWarehouseUrl='$baseUrl/warehouses'; //id
const kGetReplenishmentsDataForCreateUrl='$baseUrl/replenishments/create';
const kGetQTyOfItemInWarehouseUrl='$baseUrl/items/warehouseQty';
const kAddReplenishmentsUrl='$baseUrl/replenishments';
const kGetReplenishmentsUrl='$baseUrl/replenishments';
const kCreateTransferOutUrl='$baseUrl/transfers/create';
const kAddTransferOutUrl='$baseUrl/transfers';
const kGetTransfersUrl='$baseUrl/transfers';
const kTransferInUrl='$baseUrl/transfers/transfer-in';
const kSessionsUrl='$baseUrl/pos-sessions';
const kCloseSessionsUrl='$baseUrl/pos-sessions/close';
const kGetOpenSessionIdUrl='$baseUrl/pos-sessions/get-open-session';
const kOrdersUrl='$baseUrl/pos-invoices';
const kUpdateOrdersUrl='$baseUrl/orders/update';//id
const kShowOrdersUrl='$baseUrl/pos-invoices/show';//id

const kFinishOrderUrl='$baseUrl/pos-invoices/make-payment';//{id}
// const kAddOrderUrl='$baseUrl/orders';
const kCashingMethodUrl='$baseUrl/cashing-methods';
const kDiscountsUrl='$baseUrl/discounts';

const kCashTrayUrl='$baseUrl/cash-trays';
const kGetCurrentCashTrayUrl='$baseUrl/cash-trays/get-open-tray';
const kCloseCashTrayUrl='$baseUrl/cash-trays/close';//id
const kReportCashTrayUrl='$baseUrl/cash-trays/report';//id
const kCreateCashTrayUrl='$baseUrl/cash-trays/create';
const kSelectRoleUrl='$baseUrl/users/selectRole';
const kRetrieveUrl='$baseUrl/orders/retrieve';
const kCheckIfCanSellZeroUrl='$baseUrl/items/can-sell-minus';
const kWasteUrl='$baseUrl/waste';

const kGetCompanySettingsUrl='$baseUrl/settings';//id

const kGetComboUrl='$baseUrl/combos';// pass isPaginated as query parameters
const kHeadersUrl='$baseUrl/company-headers';

const kCarColorsTermsUrl = '$baseUrl/car-colors';
const kUpdateCarColorsUrl = '$baseUrl/car-colors/update';
const kCarBrandsTermsUrl = '$baseUrl/car-brands';
const kUpdateCarBrandsUrl = '$baseUrl/car-brands/update';
const kCarModelsTermsUrl = '$baseUrl/car-models';
const kUpdateCarModelsUrl = '$baseUrl/car-models/update';
const kCarTechniciansTermsUrl = '$baseUrl/car-techs';
const kUpdateCarTechniciansUrl = '$baseUrl/car-techs/update';
const kGetAllCarsAttributesUrl = '$baseUrl/cars/create';

const kGetCountriesUrl='https://countriesnow.space/api/v0.1/countries/population';
const kGetCitiesOfASpecifiedCountryUrl='https://countriesnow.space/api/v0.1/countries/cities';
