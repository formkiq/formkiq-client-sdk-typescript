# IndexSearchResponse


## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**next** | **string** | Next page of results token | [optional] [default to undefined]
**previous** | **string** | Previous page of results token | [optional] [default to undefined]
**values** | [**Array&lt;IndexSearch&gt;**](IndexSearch.md) | List of search results | [optional] [default to undefined]

## Example

```typescript
import { IndexSearchResponse } from '@formkiq/client-sdk-typescript';

const instance: IndexSearchResponse = {
    next,
    previous,
    values,
};
```

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)
