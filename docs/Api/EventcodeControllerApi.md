# kruegge82\glsTrackTrace\EventcodeControllerApi

All URIs are relative to https://api-sandbox.gls-group.net/track-and-trace-v1, except if the operation defines another base path.

| Method | HTTP request | Description |
| ------------- | ------------- | ------------- |
| [**getEventsCodes()**](EventcodeControllerApi.md#getEventsCodes) | **GET** /tracking/events/codes | Gets all relevant track and trace events with their description |


## `getEventsCodes()`

```php
getEventsCodes($accept_language): \kruegge82\glsTrackTrace\Model\EventsCodesDTO
```

Gets all relevant track and trace events with their description

The function provides the ability to retrieve all relevant track and trace events with their description.

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure OAuth2 access token for authorization: OAuthProd
$config = kruegge82\glsTrackTrace\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new kruegge82\glsTrackTrace\Api\EventcodeControllerApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$accept_language = EN; // string

try {
    $result = $apiInstance->getEventsCodes($accept_language);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling EventcodeControllerApi->getEventsCodes: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **accept_language** | **string**|  | [optional] [default to &#39;EN&#39;] |

### Return type

[**\kruegge82\glsTrackTrace\Model\EventsCodesDTO**](../Model/EventsCodesDTO.md)

### Authorization

[OAuthProd](../../README.md#OAuthProd)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)
