# ResourceItem


## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**itemType** | [**LocaleResourceType**](LocaleResourceType.md) |  | [optional] [default to undefined]
**localizedValue** | **string** | Localized Value | [optional] [default to undefined]
**interfaceKey** | **string** | Interface Key | [optional] [default to undefined]
**itemKey** | **string** | Item Key | [optional] [default to undefined]
**attributeKey** | **string** | Attribute Key | [optional] [default to undefined]
**allowedValue** | **string** | Resource value | [optional] [default to undefined]
**classificationId** | **string** | Classification Id | [optional] [default to undefined]

## Example

```typescript
import { ResourceItem } from '@formkiq/client-sdk-typescript';

const instance: ResourceItem = {
    itemType,
    localizedValue,
    interfaceKey,
    itemKey,
    attributeKey,
    allowedValue,
    classificationId,
};
```

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)
