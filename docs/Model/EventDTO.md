# # EventDTO

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**code** | **string** | These are specific combinations that identify the type of the Event. As an example, a delivery to a parcel shop will have the event DELIVD.PARCELSHOP | [optional]
**city** | **string** | The city name where this event had occurred. Examples: Berlin, Paris and Copenhagen | [optional]
**postal_code** | **string** | The postal code of the city where this event had occurred. Examples: 10437, 75004 and 1055 | [optional]
**country** | **string** | The country code where this event had occurred in ISO 3166-1 alpha-2 format. Examples: DE, FR and DK | [optional]
**description** | **string** | A detailed description of the event in the request language. Example: The parcel was handed over to GLS | [optional]
**event_date_time** | **string** | Event occurrence date and time in ISO 8601 format. Example: 2024-10-07T10:46:14+0200 | [optional]

[[Back to Model list]](../../README.md#models) [[Back to API list]](../../README.md#endpoints) [[Back to README]](../../README.md)
