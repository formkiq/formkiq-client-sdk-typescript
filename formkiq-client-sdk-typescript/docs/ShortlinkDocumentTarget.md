# ShortlinkDocumentTarget

Document identity within the request\'s selected site, resolved after authentication. Mutually exclusive with targetUrl. An omitted or null versionKey resolves the latest version; a supplied versionKey pins an exact version.

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**documentId** | **string** | Document identifier. | [default to undefined]
**artifactId** | **string** | Optional artifact identifier. Omit or set to null to select the parent document. | [optional] [default to undefined]
**versionKey** | **string** | Optional document version key. Supply a key to resolve that exact version. Omit or set to null to resolve the latest version of the selected document or artifact. | [optional] [default to undefined]

## Example

```typescript
import { ShortlinkDocumentTarget } from '@formkiq/client-sdk-typescript';

const instance: ShortlinkDocumentTarget = {
    documentId,
    artifactId,
    versionKey,
};
```

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)
