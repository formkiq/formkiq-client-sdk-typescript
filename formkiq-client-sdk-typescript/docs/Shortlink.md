# Shortlink

Short-link management metadata. Stored targetUrl values may be signed and are returned unchanged. Internal download details, database keys, and separate authorization bookkeeping fields are not returned.

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**slug** | **string** | Short-link slug. | [default to undefined]
**url** | **string** | Short URL used to resolve this link. | [default to undefined]
**targetUrl** | **string** | Stored target URL, returned unchanged even when already signed. Omitted when no target URL is stored. | [optional] [default to undefined]
**document** | [**ShortlinkDocumentTarget**](ShortlinkDocumentTarget.md) |  | [optional] [default to undefined]
**access** | **string** | Whether redemption is public or requires authentication. | [default to undefined]
**insertedDate** | **string** | UTC timestamp when the short link was created. | [default to undefined]
**expiresAt** | **string** | UTC expiration timestamp. Omitted when the link has no configured expiration. | [optional] [default to undefined]
**maxUses** | **number** | Maximum number of successful redemptions. Omitted when uses are unlimited. | [optional] [default to undefined]
**useCount** | **number** | Number of successful redemptions recorded for a usage-limited link. Omitted when no usage counter is maintained. | [optional] [default to undefined]

## Example

```typescript
import { Shortlink } from '@formkiq/client-sdk-typescript';

const instance: Shortlink = {
    slug,
    url,
    targetUrl,
    document,
    access,
    insertedDate,
    expiresAt,
    maxUses,
    useCount,
};
```

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)
