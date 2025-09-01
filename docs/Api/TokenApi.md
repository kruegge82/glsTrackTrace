# kruegge82\glsAuth\TokenApi

All URIs are relative to https://api-sandbox.gls-group.net/oauth2/v2, except if the operation defines another base path.

| Method | HTTP request | Description |
| ------------- | ------------- | ------------- |
| [**createToken()**](TokenApi.md#createToken) | **POST** /token | Generate access token |


## `createToken()`

```php
createToken($grant_type, $authorization, $client_id, $client_secret, $scope): \kruegge82\glsAuth\Model\TokenResponse
```

Generate access token

Generates an access token following OAuth 2.0 Authentication Framework as defined in RFC 6749 (https://tools.ietf.org/html/rfc6749). There are two ways of sending the request, either with a basic auth header (client_id, client_secret) and the grant_type as urlencoded form parameter, or with all parameters in the request body. Tokens are valid for up to four hours since issueing. Maximum of 100000 requests per App id are allowed per day.

### Example

```php
<?php
require_once(__DIR__ . '/vendor/autoload.php');


// Configure HTTP basic authorization: basicAuth
$config = kruegge82\glsAuth\Configuration::getDefaultConfiguration()
              ->setUsername('YOUR_USERNAME')
              ->setPassword('YOUR_PASSWORD');


$apiInstance = new kruegge82\glsAuth\Api\TokenApi(
    // If you want use custom http client, pass your client which implements `GuzzleHttp\ClientInterface`.
    // This is optional, `GuzzleHttp\Client` will be used as default.
    new GuzzleHttp\Client(),
    $config
);
$grant_type = 'grant_type_example'; // string | The desired type of Authentication grant as per RFC 6749.
$authorization = Basic e3t1c2VyfX06e3twd319; // string | Base64 encoded string of your apps client_key and client_secret
$client_id = 'client_id_example'; // string | If you don't use the Authorization Header, you can provide the client_id and client_secret in the body as urlencoded parameter
$client_secret = 'client_secret_example'; // string | If you don't use the Authorization Header, you can provide the client_id and client_secret in the body as urlencoded parameter
$scope = 'scope_example'; // string | The scopes the token should be valid for. If no scope is provided the token will contain all available scopes of the client app

try {
    $result = $apiInstance->createToken($grant_type, $authorization, $client_id, $client_secret, $scope);
    print_r($result);
} catch (Exception $e) {
    echo 'Exception when calling TokenApi->createToken: ', $e->getMessage(), PHP_EOL;
}
```

### Parameters

| Name | Type | Description  | Notes |
| ------------- | ------------- | ------------- | ------------- |
| **grant_type** | **string**| The desired type of Authentication grant as per RFC 6749. | |
| **authorization** | **string**| Base64 encoded string of your apps client_key and client_secret | [optional] |
| **client_id** | **string**| If you don&#39;t use the Authorization Header, you can provide the client_id and client_secret in the body as urlencoded parameter | [optional] |
| **client_secret** | **string**| If you don&#39;t use the Authorization Header, you can provide the client_id and client_secret in the body as urlencoded parameter | [optional] |
| **scope** | **string**| The scopes the token should be valid for. If no scope is provided the token will contain all available scopes of the client app | [optional] |

### Return type

[**\kruegge82\glsAuth\Model\TokenResponse**](../Model/TokenResponse.md)

### Authorization

[basicAuth](../../README.md#basicAuth)

### HTTP request headers

- **Content-Type**: `application/x-www-form-urlencoded`
- **Accept**: `application/json`

[[Back to top]](#) [[Back to API list]](../../README.md#endpoints)
[[Back to Model list]](../../README.md#models)
[[Back to README]](../../README.md)
