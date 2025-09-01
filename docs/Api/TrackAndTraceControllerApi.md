# kruegge82\glsTrackTrace\TrackAndTraceControllerApi

All URIs are relative to https://api-sandbox.gls-group.net/track-and-trace-v1, except if the operation defines another base path.

| Method | HTTP request | Description |
| ------------- | ------------- | ------------- |
| [**getEventsByParcelNumber()**](TrackAndTraceControllerApi.md#getEventsByParcelNumber) | **GET** /tracking/simple/trackids/{unitnos} | Gets parcel status and events by the given parcel numbers |
| [**getEventsByReferences()**](TrackAndTraceControllerApi.md#getEventsByReferences) | **GET** /tracking/simple/references/{references} | Gets parcel status and events by the given references |


## `getEventsByParcelNumber()`

```php
getEventsByParcelNumber($unitnos, $show_links, $show_events, $accept_language): \kruegge82\glsTrackTrace\Model\ParcelsResponseDTO
```

Gets parcel status and events by the given parcel numbers

The function provides the ability to retrieve the status and detailed event history of parcels by using the provided parcel numbers, with a maximum limit of 10 parcel IDs per request. GLS employs different formats for parcel numbers, depending on the country of origin and the destination. These parcel numbers, also known as Transport Unit Numbers (Unito Nos), serve as unique identifiers for tracking the parcel throughout the delivery process.<br><br>In particular, GLS uses varying parcel number formats across different countries. One of the most commonly recognized formats is the 11- or 12-digit parcel number, which is widely used in Germany and other regions. Additionally, an 8-characters parcel number format is frequently employed by certain countries, such as Denmark. These format differences are important when handling cross-border shipments to ensure accurate tracking and status updates.<br><br>By understanding the distinctions in these parcel number formats, users can effectively track their shipments across multiple countries and ensure that the provided parcel IDs align with the country-specific requirements.

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure OAuth2 access token for authorization: OAuthProd
$config = kruegge82\glsTrackTrace\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new kruegge82\glsTrackTrace\Api\TrackAndTraceControllerApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$unitnos = 93835368025; // string
$show_links = true; // bool
$show_events = true; // bool
$accept_language = EN; // string

try {
    $result = $apiInstance->getEventsByParcelNumber($unitnos, $show_links, $show_events, $accept_language);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling TrackAndTraceControllerApi->getEventsByParcelNumber: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **unitnos** | **string**|  | |
| **show_links** | **bool**|  | [optional] [default to false] |
| **show_events** | **bool**|  | [optional] [default to true] |
| **accept_language** | **string**|  | [optional] [default to &#39;EN&#39;] |

### Return type

[**\kruegge82\glsTrackTrace\Model\ParcelsResponseDTO**](../Model/ParcelsResponseDTO.md)

### Authorization

[OAuthProd](../../README.md#OAuthProd)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)

## `getEventsByReferences()`

```php
getEventsByReferences($references, $show_links, $show_events, $accept_language): \kruegge82\glsTrackTrace\Model\ParcelsResponseDTO
```

Gets parcel status and events by the given references

The function allows retrieval of parcel event histories by providing parcel references, with a maximum limit of 10 references per request. It is important to note that a single reference may correspond to multiple parcels, which can result in multiple event records being returned (as illustrated in the examples below).<br><br>Currently, the following reference types are supported:  - **Parcel Number**: 11- or 12-digit format.  - **Track ID**: 8-characters format.  - **Notification Card ID**: 6-characters format.  - **Digital Notification Card ID**: 14-characters format.  By leveraging these reference types, users can efficiently obtain event information for parcels, while being mindful that certain references may retrieve data for more than one parcel, depending on the logistics context.

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure OAuth2 access token for authorization: OAuthProd
$config = kruegge82\glsTrackTrace\Configuration::getDefaultConfiguration()->setAccessToken('YOUR_ACCESS_TOKEN');


$apiInstance = new kruegge82\glsTrackTrace\Api\TrackAndTraceControllerApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$references = 93835368025; // string
$show_links = true; // bool
$show_events = true; // bool
$accept_language = EN; // string

try {
    $result = $apiInstance->getEventsByReferences($references, $show_links, $show_events, $accept_language);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling TrackAndTraceControllerApi->getEventsByReferences: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **references** | **string**|  | |
| **show_links** | **bool**|  | [optional] [default to false] |
| **show_events** | **bool**|  | [optional] [default to true] |
| **accept_language** | **string**|  | [optional] [default to &#39;EN&#39;] |

### Return type

[**\kruegge82\glsTrackTrace\Model\ParcelsResponseDTO**](../Model/ParcelsResponseDTO.md)

### Authorization

[OAuthProd](../../README.md#OAuthProd)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)
