# GetDocumentUrlResponse


## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**documentId** | **string** | Document Identifier | [optional] [default to undefined]
**artifactId** | **string** | Artifact Identifier | [optional] [default to undefined]
**url** | **string** | Document content url | [optional] [default to undefined]
**expiresAt** | **string** | UTC timestamp of the configured expiration of the returned URL. | [optional] [default to undefined]
**shortlink** | [**DocumentShortlink**](DocumentShortlink.md) |  | [optional] [default to undefined]
**headers** | **{ [key: string]: object; }** |  | [optional] [default to undefined]

## Example

```typescript
import { GetDocumentUrlResponse } from '@formkiq/client-sdk-typescript';

const instance: GetDocumentUrlResponse = {
    documentId,
    artifactId,
    url,
    expiresAt,
    shortlink,
    headers,
};
```

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)
