# AddShortlinkRequest

Supply exactly one of targetUrl or document.

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**targetUrl** | **string** | URL to redirect to anonymously. Mutually exclusive with document. | [optional] [default to undefined]
**document** | [**ShortlinkDocumentTarget**](ShortlinkDocumentTarget.md) |  | [optional] [default to undefined]
**slug** | **string** | Shortlink slug | [default to undefined]

## Example

```typescript
import { AddShortlinkRequest } from '@formkiq/client-sdk-typescript';

const instance: AddShortlinkRequest = {
    targetUrl,
    document,
    slug,
};
```

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)
