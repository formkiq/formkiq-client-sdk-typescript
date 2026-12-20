# UpdateConfigurationRequest


## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**branding** | [**BrandingConfig**](BrandingConfig.md) |  | [optional] [default to undefined]
**chatGptApiKey** | **string** | ChatGPT Api Key | [optional] [default to undefined]
**maxContentLengthBytes** | **string** | Set Maximum Document Content Length in Bytes | [optional] [default to undefined]
**maxDocuments** | **string** | Set Maximum number of Documents allowed | [optional] [default to undefined]
**maxWebhooks** | **string** | Set Maximum number of Webhooks allowed | [optional] [default to undefined]
**notificationEmail** | **string** | Deprecated. Use notification.email instead. Email address to use for SES notifications. | [optional] [default to undefined]
**notification** | [**NotificationConfig**](NotificationConfig.md) |  | [optional] [default to undefined]
**document** | [**DocumentConfig**](DocumentConfig.md) |  | [optional] [default to undefined]
**ocr** | [**OcrConfig**](OcrConfig.md) |  | [optional] [default to undefined]
**google** | [**GoogleConfig**](GoogleConfig.md) |  | [optional] [default to undefined]
**docusign** | [**DocusignConfig**](DocusignConfig.md) |  | [optional] [default to undefined]
**additionalDocusignAccounts** | [**Array&lt;AdditionalDocusignConfig&gt;**](AdditionalDocusignConfig.md) | Additional DocuSign accounts available to this site through the accountId query parameter. The docusign configuration remains the default for new envelopes when accountId is omitted. Each entry is self-contained and does not inherit environment, credentials, or callback settings from docusign. Accounts sharing an authorized identity may use the same credentials. Account IDs must be unique across the default and additional accounts. Omit this property or set it to null to leave the additional accounts unchanged; supply an empty array to clear them. Account overrides apply only when accountId is explicitly supplied on a supported request. | [optional] [default to undefined]

## Example

```typescript
import { UpdateConfigurationRequest } from '@formkiq/client-sdk-typescript';

const instance: UpdateConfigurationRequest = {
    branding,
    chatGptApiKey,
    maxContentLengthBytes,
    maxDocuments,
    maxWebhooks,
    notificationEmail,
    notification,
    document,
    ocr,
    google,
    docusign,
    additionalDocusignAccounts,
};
```

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)
