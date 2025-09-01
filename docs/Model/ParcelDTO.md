# # ParcelDTO

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**requested** | **string** | The originally requested parcel id or reference | [optional]
**unitno** | **string** | The GLS Parcel Number (Unit No) that relate to the requested parcel id or reference | [optional]
**status** | **string** | The current status of the parcel. They are a limited number of statuses as can be seen below:&lt;br&gt;PLANNEDPICKUP: Parcel is planned to be picked up&lt;br&gt;INPICKUP: Parcel will be picked up by a driver&lt;br&gt;NOTPICKEDUP: Parcel was not picked up&lt;br&gt;PREADVICE: GLS has received the parceldata but not the physical parcel&lt;br&gt;INTRANSIT: Parcel is on its way to the final depot&lt;br&gt;INDELIVERY: Parcel in in delivey by a driver&lt;br&gt;DELIVEREDPS: Parcel delivered to a parcel shop&lt;br&gt;DELIVERED: Parcel was delivered&lt;br&gt;INWAREHOUSE: Parcel is in warehouse&lt;br&gt;NOTDELIVERED: Parcel was not delivered&lt;br&gt;CANCELED: Parcel was cancelled&lt;br&gt;FINAL: Parcel history closed | [optional]
**status_date_time** | **string** | Status change occurrence date and time in ISO 8601 format. Example: 2024-10-07T10:46:14+0200 | [optional]
**_links** | [**\kruegge82\glsTrackTrace\Model\ParcelDTOLinks**](ParcelDTOLinks.md) |  | [optional]
**events** | [**\kruegge82\glsTrackTrace\Model\EventDTO[]**](EventDTO.md) |  | [optional]
**error_code** | [**\kruegge82\glsTrackTrace\Model\ParcelErrorCodeDTO**](ParcelErrorCodeDTO.md) |  | [optional]
**error_message** | **string** | Error description related to the requested parcel id or reference. This only available in English. | [optional]

[[Back to Model list]](../../README.md#models) [[Back to API list]](../../README.md#endpoints) [[Back to README]](../../README.md)
