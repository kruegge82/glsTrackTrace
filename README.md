# OpenAPIClient-php

This API allows users to retrieve parcel status and event information by providing parcel identifiers or references. It supports querying parcel data based on different formats and types of references, which may vary depending on the country of origin and destination.<br><br>Parcel numbers, also known as Transport Unit Numbers (Unito Nos), are used to track the status and history of parcels across various regions. Different countries may employ distinct formats for these numbers. Additionally, some references may correspond to multiple parcels, resulting in multiple event records for a single query.<br><br>Users can provide a set of parcel numbers or other valid reference types such as tracking IDs or notification card IDs to obtain the status and event history for parcels. The API is designed to return detailed information for each parcel, including current status, history of events, and relevant tracking details, ensuring accurate and up-to-date parcel tracking across regions.<br><br>The API utilizes the <a href='https://en.wikipedia.org/wiki/HATEOAS'>HATEOAS</a> paradigm. Additional data is made available through other APIs. Depending on the case and situation, the T&T API provides an appropriate URL (links) for further use.<h3><br><b>Production Access</b></h3>By default, clients are limited to 500 requests per day.<br>If a higher request limit is required, please contact GLS Field-IT, Sales or Partner Management.<br> 

 <br><h3><b>Notice:</b></h3><ul><li>The production and sandbox environments are identical. Please always use the production environment.</li><li>The Try-it feature is currently unavailable due to an underlying service disruption.</li></ul> 

<br><h3><b>Changelog</b></h3> <table style= 'margin:0; padding:0'><tr><td>1.0.6</td><td>30.07.2025</td><td>Added the showEvents parameter (defaulting to true) to enable clients to retrieve basic status information without including events. Additionally, parts of the documentation were revised for clarity.</td></tr><tr><td>1.0.5</td><td>02.06.2025</td><td>The parameter showErrors has been removed and the response always show the errors if parcels do not exist.</td></tr><tr><td>1.0.4</td><td>14.05.2025</td><td>Changed user group to public with quota rules.</td></tr><tr><td>1.0.3</td><td>09.04.2025</td><td>Added Events Codes API</td></tr><tr><td>1.0.2</td><td>13.02.2025</td><td>Enhanced response by adding <a href='https://en.wikipedia.org/wiki/HATEOAS'>HATEOAS</a> links with a new query parameter <i>showLinks</i></td></tr><tr><td>1.0.1</td><td>23.10.2024</td><td>Enhanced response with a new query parameter <i>showErrors</i></td></tr><tr><td>1.0.0</td><td>13.09.2023</td><td>Initial release</td></tr></table>


## Installation & Usage

### Requirements

PHP 8.1 and later.

### Composer

To install the bindings via [Composer](https://getcomposer.org/), add the following to `composer.json`:

```json
{
  "repositories": [
    {
      "type": "vcs",
      "url": "https://github.com/GIT_USER_ID/GIT_REPO_ID.git"
    }
  ],
  "require": {
    "GIT_USER_ID/GIT_REPO_ID": "*@dev"
  }
}
```

Then run `composer install`

### Manual Installation

Download the files and include `autoload.php`:

```php
<?php
require_once('/path/to/OpenAPIClient-php/vendor/autoload.php');
```

## Getting Started

Please follow the [installation procedure](#installation--usage) and then run the following:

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

## API Endpoints

All URIs are relative to *https://api-sandbox.gls-group.net/track-and-trace-v1*

Class | Method | HTTP request | Description
------------ | ------------- | ------------- | -------------
*DeliveryinfoControllerApi* | [**getEventsByParcelNumber**](docs/Api/DeliveryinfoControllerApi.md#geteventsbyparcelnumber) | **GET** /tracking/deliveryinfo/parcelid/{unitno} | Gets delivery information for parcel by the given parcel number
*EventcodeControllerApi* | [**getEventsCodes**](docs/Api/EventcodeControllerApi.md#geteventscodes) | **GET** /tracking/events/codes | Gets all relevant track and trace events with their description
*TrackAndTraceControllerApi* | [**getEventsByParcelNumber**](docs/Api/TrackAndTraceControllerApi.md#geteventsbyparcelnumber) | **GET** /tracking/simple/trackids/{unitnos} | Gets parcel status and events by the given parcel numbers
*TrackAndTraceControllerApi* | [**getEventsByReferences**](docs/Api/TrackAndTraceControllerApi.md#geteventsbyreferences) | **GET** /tracking/simple/references/{references} | Gets parcel status and events by the given references

## Models

- [DeliveryInfoResponseDTO](docs/Model/DeliveryInfoResponseDTO.md)
- [DeliveryInfoResponseDTOParcelshopDelivery](docs/Model/DeliveryInfoResponseDTOParcelshopDelivery.md)
- [DeliveryInfoResponseDTOParcelshopDeliveryLinks](docs/Model/DeliveryInfoResponseDTOParcelshopDeliveryLinks.md)
- [ErrorResponseApigeeDTO](docs/Model/ErrorResponseApigeeDTO.md)
- [ErrorResponseApigeeDTOFault](docs/Model/ErrorResponseApigeeDTOFault.md)
- [ErrorResponseApigeeDTOFaultDetail](docs/Model/ErrorResponseApigeeDTOFaultDetail.md)
- [ErrorResponseDTO](docs/Model/ErrorResponseDTO.md)
- [EventCodeDTO](docs/Model/EventCodeDTO.md)
- [EventDTO](docs/Model/EventDTO.md)
- [EventsCodesDTO](docs/Model/EventsCodesDTO.md)
- [LinksDeliveryInfoDTO](docs/Model/LinksDeliveryInfoDTO.md)
- [LinksParcelShopManagementDTO](docs/Model/LinksParcelShopManagementDTO.md)
- [ParcelDTO](docs/Model/ParcelDTO.md)
- [ParcelDTOLinks](docs/Model/ParcelDTOLinks.md)
- [ParcelErrorCodeDTO](docs/Model/ParcelErrorCodeDTO.md)
- [ParcelsResponseDTO](docs/Model/ParcelsResponseDTO.md)

## Authorization

Authentication schemes defined for the API:
### OAuthProd

- **Type**: `OAuth`
- **Flow**: `application`
- **Authorization URL**: ``
- **Scopes**: N/A

## Tests

To run the tests, use:

```bash
composer install
vendor/bin/phpunit
```

## Author



## About this package

This PHP package is automatically generated by the [OpenAPI Generator](https://openapi-generator.tech) project:

- API version: `1.0.6`
    - Generator version: `7.15.0`
- Build package: `org.openapitools.codegen.languages.PhpClientCodegen`
