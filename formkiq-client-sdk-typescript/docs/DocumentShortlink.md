# DocumentShortlink

Slug and access mode returned when a short link is created. URL targets use public access and document targets require authentication.

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**slug** | **string** | Slug of the issued link. Use it to revoke the link. | [default to undefined]
**access** | **string** |  | [default to undefined]

## Example

```typescript
import { DocumentShortlink } from '@formkiq/client-sdk-typescript';

const instance: DocumentShortlink = {
    slug,
    access,
};
```

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)
