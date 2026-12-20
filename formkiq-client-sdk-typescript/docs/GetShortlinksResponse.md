# GetShortlinksResponse


## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**shortlinks** | [**Array&lt;Shortlink&gt;**](Shortlink.md) | Short links for the selected site. Empty when no results are available. | [default to undefined]
**next** | **string** | Next page of results token. Omitted when no further page is available. | [optional] [default to undefined]

## Example

```typescript
import { GetShortlinksResponse } from '@formkiq/client-sdk-typescript';

const instance: GetShortlinksResponse = {
    shortlinks,
    next,
};
```

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)
