# AdditionalDocusignConfig

A self-contained additional DocuSign account configuration. Credentials may match another configuration when that identity can access both accounts. Optional HMAC and callback settings apply only to this account.

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**accountId** | **string** | Account identifier used to match an explicitly supplied accountId query parameter. It is optional for the default docusign configuration and required for each additionalDocusignAccounts entry. Setting this field alone does not override provider account discovery. Requests omitting accountId retain the default configuration and first-account behavior. | [default to undefined]
**environment** | [**DocusignEnvironment**](DocusignEnvironment.md) |  | [default to undefined]
**userId** | **string** | Docusign UserId | [default to undefined]
**integrationKey** | **string** | Docusign Integration Key or ClientId | [default to undefined]
**rsaPrivateKey** | **string** | Docusign Rsa Private Key | [default to undefined]
**hmacSignature** | **string** | Optional HMAC secret used to validate Docusign Connect event notifications. When configured, callbacks must include a matching Docusign HMAC signature. When omitted or empty, callbacks are processed without HMAC validation, including when connectUrl is configured. | [optional] [default to undefined]
**connectUrl** | **string** | Public HTTPS URL that receives Docusign Connect event notifications. May be configured with or without hmacSignature. | [optional] [default to undefined]

## Example

```typescript
import { AdditionalDocusignConfig } from '@formkiq/client-sdk-typescript';

const instance: AdditionalDocusignConfig = {
    accountId,
    environment,
    userId,
    integrationKey,
    rsaPrivateKey,
    hmacSignature,
    connectUrl,
};
```

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)
