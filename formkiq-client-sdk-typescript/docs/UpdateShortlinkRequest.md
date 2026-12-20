# UpdateShortlinkRequest

Supply exactly one of targetUrl or document. The selected target fully replaces the previous target; document requires documentId and omitted artifactId or versionKey select the parent document or latest version. The slug and owning site cannot be changed.

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**targetUrl** | **string** | Replacement URL to redirect to anonymously. Mutually exclusive with document. | [optional] [default to undefined]
**document** | [**ShortlinkDocumentTarget**](ShortlinkDocumentTarget.md) |  | [optional] [default to undefined]

## Example

```typescript
import { UpdateShortlinkRequest } from '@formkiq/client-sdk-typescript';

const instance: UpdateShortlinkRequest = {
    targetUrl,
    document,
};
```

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)
