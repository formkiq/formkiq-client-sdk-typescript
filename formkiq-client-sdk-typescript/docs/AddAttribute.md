# AddAttribute


## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**key** | **string** | Attribute Key | [default to undefined]
**dataType** | [**AttributeDataType**](AttributeDataType.md) |  | [optional] [default to undefined]
**validationRegex** | **string** | Attribute Value Regex Validation | [optional] [default to undefined]
**type** | [**AttributeType**](AttributeType.md) |  | [optional] [default to undefined]
**watermark** | [**Watermark**](Watermark.md) |  | [optional] [default to undefined]

## Example

```typescript
import { AddAttribute } from '@formkiq/client-sdk-typescript';

const instance: AddAttribute = {
    key,
    dataType,
    validationRegex,
    type,
    watermark,
};
```

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)
