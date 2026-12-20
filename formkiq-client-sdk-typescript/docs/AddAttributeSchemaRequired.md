# AddAttributeSchemaRequired


## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**defaultEntityTypeId** | **string** |  | [optional] [default to undefined]
**defaultEntityId** | **string** |  | [optional] [default to undefined]
**minNumberOfValues** | **number** | The minimum number of attribute values | [optional] [default to undefined]
**maxNumberOfValues** | **number** | The maximum number of attribute values | [optional] [default to undefined]
**attributeKey** | **string** |  | [optional] [default to undefined]
**defaultValue** | **string** | Default value | [optional] [default to undefined]
**defaultValues** | **Array&lt;string&gt;** | Default values | [optional] [default to undefined]
**allowedValues** | **Array&lt;string&gt;** | Only valid string values | [optional] [default to undefined]

## Example

```typescript
import { AddAttributeSchemaRequired } from '@formkiq/client-sdk-typescript';

const instance: AddAttributeSchemaRequired = {
    defaultEntityTypeId,
    defaultEntityId,
    minNumberOfValues,
    maxNumberOfValues,
    attributeKey,
    defaultValue,
    defaultValues,
    allowedValues,
};
```

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)
