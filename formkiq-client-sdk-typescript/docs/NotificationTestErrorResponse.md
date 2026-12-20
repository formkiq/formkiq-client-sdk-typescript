# NotificationTestErrorResponse


## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**status** | **string** | FAILED indicates a known failure. UNKNOWN means submission could not be confirmed. | [default to undefined]
**errorCode** | **string** | Machine-readable failure code | [default to undefined]
**message** | **string** | Diagnostic information suitable for a site administrator | [default to undefined]
**smtpResponseCode** | **number** | Numeric SMTP rejection code when available | [optional] [default to undefined]

## Example

```typescript
import { NotificationTestErrorResponse } from '@formkiq/client-sdk-typescript';

const instance: NotificationTestErrorResponse = {
    status,
    errorCode,
    message,
    smtpResponseCode,
};
```

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)
