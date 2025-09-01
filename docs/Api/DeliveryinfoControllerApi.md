# kruegge82\glsTrackTrace\DeliveryinfoControllerApi

All URIs are relative to https://api-sandbox.gls-group.net/track-and-trace-v1, except if the operation defines another base path.

| Method | HTTP request | Description |
| ------------- | ------------- | ------------- |
| [**getEventsByParcelNumber()**](DeliveryinfoControllerApi.md#getEventsByParcelNumber) | **GET** /tracking/deliveryinfo/parcelid/{unitno} | Gets delivery information for parcel by the given parcel number |


## `getEventsByParcelNumber()`

```php
getEventsByParcelNumber($unitno, $originaldestinationpostalcode): \kruegge82\glsTrackTrace\Model\DeliveryInfoResponseDTO
```

Gets delivery information for parcel by the given parcel number

The function provides the ability to retrieve available delivery information for a specific parcel like Parcel Shop.<br>The query parameter parcelid (unitno) must be the unitno from the Track and Track API (see above).<br> Notice that other APIs (for example the Parcelshop Management API) might need other credentials or they need to be added to the current App in the GLS Developer Portal to be able to use the same credentials.

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure OAuth2 access token for authorization: OAuthProd
$config = kruegge82\glsTrackTrace\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new kruegge82\glsTrackTrace\Api\DeliveryinfoControllerApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$unitno = 93835368025; // string
$originaldestinationpostalcode = 65760; // string

try {
    $result = $apiInstance->getEventsByParcelNumber($unitno, $originaldestinationpostalcode);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling DeliveryinfoControllerApi->getEventsByParcelNumber: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **unitno** | **string**|  | |
| **originaldestinationpostalcode** | **string**|  | |

### Return type

[**\kruegge82\glsTrackTrace\Model\DeliveryInfoResponseDTO**](../Model/DeliveryInfoResponseDTO.md)

### Authorization

[OAuthProd](../../README.md#OAuthProd)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)
