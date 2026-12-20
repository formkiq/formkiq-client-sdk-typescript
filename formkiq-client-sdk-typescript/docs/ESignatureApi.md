# ESignatureApi

All URIs are relative to *http://localhost*

|Method | HTTP request | Description|
|------------- | ------------- | -------------|
|[**addDocusignEnvelopeReminders**](#adddocusignenvelopereminders) | **POST** /esignature/docusign/{documentId}/envelopes/{envelopeId}/reminders | Request DocuSign signing reminders|
|[**addDocusignEnvelopes**](#adddocusignenvelopes) | **POST** /esignature/docusign/{documentId}/envelopes | Create Docusign Envelope request|
|[**addDocusignRecipientView**](#adddocusignrecipientview) | **POST** /esignature/docusign/{documentId}/envelopes/{envelopeId}/views/recipient | Create Docusign Recipient View request|
|[**addDocusignSenderView**](#adddocusignsenderview) | **POST** /esignature/docusign/{documentId}/envelopes/{envelopeId}/views/sender | Create Docusign Sender View request|
|[**addEsignatureDocusignEvents**](#addesignaturedocusignevents) | **POST** /esignature/docusign/events | Add E-signature event|
|[**getDocusignEnvelope**](#getdocusignenvelope) | **GET** /esignature/docusign/{documentId}/envelopes/{envelopeId} | Get Docusign envelope and recipient status|
|[**getDocusignEnvelopeAuditEvents**](#getdocusignenvelopeauditevents) | **GET** /esignature/docusign/{documentId}/envelopes/{envelopeId}/auditEvents | Get DocuSign envelope audit events|
|[**voidDocusignEnvelope**](#voiddocusignenvelope) | **POST** /esignature/docusign/{documentId}/envelopes/{envelopeId}/void | Void a DocuSign envelope|

# **addDocusignEnvelopeReminders**
> AddDocusignEnvelopeRemindersResponse addDocusignEnvelopeReminders()

Resends signing notifications for an in-progress DocuSign envelope; available as an Add-On Module. With no request body, an empty object, or an omitted or null recipientIds property, DocuSign reminds all eligible recipients at the current routing step. Unknown properties, including singular recipientId, name, and email, are ignored. For example, {\"recipientId\":\"1\"} requests an envelope-wide reminder, not a reminder for signer \"1\". Supply a nonempty recipientIds array to remind only the selected eligible signers. Strings are the recommended ID format; numeric and boolean array entries are converted to strings before validation. Obtain IDs from recipients.signers[].recipientId in GET /esignature/docusign/{documentId}/envelopes/{envelopeId}. Every selected signer must still be awaiting action at the current routing step when this request is processed. Validate the entire selection before issuing a resend. Completed and future-step signers cannot be targeted. Invalid non-null recipientIds selections never fall back to reminding all recipients. Recipient notification settings are respected; this operation does not send FormKiQ notifications to embedded-only or email-suppressed signers. Requires write access to the selected document or artifact and a matching stored envelope ID. The operation resends the existing invitation without changing recipients, documents, routing, or automatic reminder settings. Targeted responses report each selected recipient\'s acceptance or failure, with no overall status. Acceptance does not confirm notification delivery. Do not automatically retry after a timeout because the reminder may already have been requested. An explicit accountId selects the matching docusign or additionalDocusignAccounts configuration, its credentials, and the provider account for this request only. When omitted, uses the existing default docusign configuration and the first account returned for that identity. Use the account that owns the envelope; DocuSign validates envelope access within the selected account.

### Example

```typescript
import {
    ESignatureApi,
    Configuration,
    AddDocusignEnvelopeRemindersRequest
} from '@formkiq/client-sdk-typescript';

const configuration = new Configuration();
const apiInstance = new ESignatureApi(configuration);

let documentId: string; //Document Identifier (default to undefined)
let envelopeId: string; //Docusign Envelope Id (default to undefined)
let siteId: string; //Site Identifier (optional) (default to undefined)
let artifactId: string; //Artifact Document Identifier (optional) (default to undefined)
let accountId: string; //Optional DocuSign account override for this request. When supplied, selects the matching docusign or additionalDocusignAccounts configuration, authenticates with its credentials, and uses the exact provider account and matching API base URI returned by DocuSign. When omitted, retains existing behavior: use the default docusign configuration and the first account returned for its identity. A configured docusign.accountId does not implicitly set this parameter. Supply accountId separately on each supported request that needs an override. Blank, unconfigured, or inaccessible selections fail without falling back to another account. (optional) (default to undefined)
let environment: DocusignEnvironment; //DocuSign environment. When omitted, defaults to the matching account\'s configuration when accountId is supplied, otherwise to the default docusign configuration. Required when the selected configuration has no default environment. Use the environment in which the envelope was created. (optional) (default to undefined)
let addDocusignEnvelopeRemindersRequest: AddDocusignEnvelopeRemindersRequest; // (optional)

const { status, data } = await apiInstance.addDocusignEnvelopeReminders(
    documentId,
    envelopeId,
    siteId,
    artifactId,
    accountId,
    environment,
    addDocusignEnvelopeRemindersRequest
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **addDocusignEnvelopeRemindersRequest** | **AddDocusignEnvelopeRemindersRequest**|  | |
| **documentId** | [**string**] | Document Identifier | defaults to undefined|
| **envelopeId** | [**string**] | Docusign Envelope Id | defaults to undefined|
| **siteId** | [**string**] | Site Identifier | (optional) defaults to undefined|
| **artifactId** | [**string**] | Artifact Document Identifier | (optional) defaults to undefined|
| **accountId** | [**string**] | Optional DocuSign account override for this request. When supplied, selects the matching docusign or additionalDocusignAccounts configuration, authenticates with its credentials, and uses the exact provider account and matching API base URI returned by DocuSign. When omitted, retains existing behavior: use the default docusign configuration and the first account returned for its identity. A configured docusign.accountId does not implicitly set this parameter. Supply accountId separately on each supported request that needs an override. Blank, unconfigured, or inaccessible selections fail without falling back to another account. | (optional) defaults to undefined|
| **environment** | **DocusignEnvironment** | DocuSign environment. When omitted, defaults to the matching account\&#39;s configuration when accountId is supplied, otherwise to the default docusign configuration. Required when the selected configuration has no default environment. Use the environment in which the envelope was created. | (optional) defaults to undefined|


### Return type

**AddDocusignEnvelopeRemindersResponse**

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
|**200** | Reminder request processed. For targeted requests, inspect each entry in recipients for acceptance or failure; HTTP 200 does not mean all selected recipients succeeded. An envelope-wide request returns an empty object when DocuSign accepts it, because individual recipient outcomes are not returned. Acceptance does not confirm delivery. |  * Access-Control-Allow-Origin -  <br>  * Access-Control-Allow-Methods -  <br>  * Access-Control-Allow-Headers -  <br>  |
|**400** | Invalid parameters, missing DocuSign configuration, ineligible envelope state, or unknown or ineligible signers. Non-null, non-array recipientIds selections, empty arrays, duplicate IDs after string conversion, and null, blank, object, or array entries are rejected. Numeric and boolean entries are converted to strings before validation. An omitted or null recipientIds property requests an envelope-wide reminder; unknown properties such as singular recipientId are ignored. Draft and terminal envelopes cannot be reminded. Blank, unconfigured, or inaccessible accountId selections are rejected without falling back to another account. |  -  |
|**401** | Authentication required |  -  |
|**403** | Write access to the selected document or artifact is denied |  -  |
|**404** | Document, artifact, or associated DocuSign envelope not found |  -  |
|**429** | DocuSign rate limit exceeded |  -  |
|**502** | DocuSign authentication failure, upstream error, or invalid response |  -  |
|**504** | DocuSign request timed out; reminder delivery outcome is unknown |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **addDocusignEnvelopes**
> AddDocusignEnvelopesResponse addDocusignEnvelopes(addDocusignEnvelopesRequest)

Create a DocuSign envelope for the selected document or artifact; available as an Add-On Module. Recipient tabs support signatures, initials, automatic signing dates, recipient-entered dates, and single-line or multiline text. See DocusignSigningTabs for the supported collections and validation rules. An explicit accountId query parameter selects the matching site configuration and provider account for this request. When omitted, uses the existing default docusign configuration and the first account returned for that identity. The selected account\'s settings control automatic Date Signed formatting. Supply accountId separately on each supported request that needs the same override. For example, POST /esignature/docusign/{documentId}/envelopes?siteId=contracts&accountId=a1111111-b222-4333-8444-e55555555555 selects that configured account.

### Example

```typescript
import {
    ESignatureApi,
    Configuration,
    AddDocusignEnvelopesRequest
} from '@formkiq/client-sdk-typescript';

const configuration = new Configuration();
const apiInstance = new ESignatureApi(configuration);

let documentId: string; //Document Identifier (default to undefined)
let addDocusignEnvelopesRequest: AddDocusignEnvelopesRequest; //
let siteId: string; //Site Identifier (optional) (default to undefined)
let artifactId: string; //Artifact Document Identifier (optional) (default to undefined)
let accountId: string; //Optional DocuSign account override for this request. When supplied, selects the matching docusign or additionalDocusignAccounts configuration, authenticates with its credentials, and uses the exact provider account and matching API base URI returned by DocuSign. When omitted, retains existing behavior: use the default docusign configuration and the first account returned for its identity. A configured docusign.accountId does not implicitly set this parameter. Supply accountId separately on each supported request that needs an override. Blank, unconfigured, or inaccessible selections fail without falling back to another account. (optional) (default to undefined)

const { status, data } = await apiInstance.addDocusignEnvelopes(
    documentId,
    addDocusignEnvelopesRequest,
    siteId,
    artifactId,
    accountId
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **addDocusignEnvelopesRequest** | **AddDocusignEnvelopesRequest**|  | |
| **documentId** | [**string**] | Document Identifier | defaults to undefined|
| **siteId** | [**string**] | Site Identifier | (optional) defaults to undefined|
| **artifactId** | [**string**] | Artifact Document Identifier | (optional) defaults to undefined|
| **accountId** | [**string**] | Optional DocuSign account override for this request. When supplied, selects the matching docusign or additionalDocusignAccounts configuration, authenticates with its credentials, and uses the exact provider account and matching API base URI returned by DocuSign. When omitted, retains existing behavior: use the default docusign configuration and the first account returned for its identity. A configured docusign.accountId does not implicitly set this parameter. Supply accountId separately on each supported request that needs an override. Blank, unconfigured, or inaccessible selections fail without falling back to another account. | (optional) defaults to undefined|


### Return type

**AddDocusignEnvelopesResponse**

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
|**200** | 200 OK |  * Access-Control-Allow-Origin -  <br>  * Access-Control-Allow-Methods -  <br>  * Access-Control-Allow-Headers -  <br>  |
|**400** | Invalid envelope request or blank, unconfigured, or inaccessible accountId. |  -  |
|**403** | Access to the selected document, artifact, or configured DocuSign account is denied |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **addDocusignRecipientView**
> AddDocusignRecipientViewResponse addDocusignRecipientView(addDocusignRecipientViewRequest)

Creates a DocuSign recipient view for the selected document or artifact; available as an Add-On Module. An explicit accountId selects the matching site configuration and provider account for this request. When omitted, retains the default docusign configuration and first-account behavior. Supply the account that owns the envelope; DocuSign validates envelope access within that account. The returned view URL is not modified to switch accounts.

### Example

```typescript
import {
    ESignatureApi,
    Configuration,
    AddDocusignRecipientViewRequest
} from '@formkiq/client-sdk-typescript';

const configuration = new Configuration();
const apiInstance = new ESignatureApi(configuration);

let documentId: string; //Document Identifier (default to undefined)
let envelopeId: string; //Docusign Envelope Id (default to undefined)
let addDocusignRecipientViewRequest: AddDocusignRecipientViewRequest; //
let siteId: string; //Site Identifier (optional) (default to undefined)
let artifactId: string; //Artifact Document Identifier (optional) (default to undefined)
let accountId: string; //Optional DocuSign account override for this request. When supplied, selects the matching docusign or additionalDocusignAccounts configuration, authenticates with its credentials, and uses the exact provider account and matching API base URI returned by DocuSign. When omitted, retains existing behavior: use the default docusign configuration and the first account returned for its identity. A configured docusign.accountId does not implicitly set this parameter. Supply accountId separately on each supported request that needs an override. Blank, unconfigured, or inaccessible selections fail without falling back to another account. (optional) (default to undefined)

const { status, data } = await apiInstance.addDocusignRecipientView(
    documentId,
    envelopeId,
    addDocusignRecipientViewRequest,
    siteId,
    artifactId,
    accountId
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **addDocusignRecipientViewRequest** | **AddDocusignRecipientViewRequest**|  | |
| **documentId** | [**string**] | Document Identifier | defaults to undefined|
| **envelopeId** | [**string**] | Docusign Envelope Id | defaults to undefined|
| **siteId** | [**string**] | Site Identifier | (optional) defaults to undefined|
| **artifactId** | [**string**] | Artifact Document Identifier | (optional) defaults to undefined|
| **accountId** | [**string**] | Optional DocuSign account override for this request. When supplied, selects the matching docusign or additionalDocusignAccounts configuration, authenticates with its credentials, and uses the exact provider account and matching API base URI returned by DocuSign. When omitted, retains existing behavior: use the default docusign configuration and the first account returned for its identity. A configured docusign.accountId does not implicitly set this parameter. Supply accountId separately on each supported request that needs an override. Blank, unconfigured, or inaccessible selections fail without falling back to another account. | (optional) defaults to undefined|


### Return type

**AddDocusignRecipientViewResponse**

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
|**200** | 200 OK |  * Access-Control-Allow-Origin -  <br>  * Access-Control-Allow-Methods -  <br>  * Access-Control-Allow-Headers -  <br>  |
|**400** | Invalid view request, blank, unconfigured, or inaccessible accountId, missing configuration, or a provider rejection of envelope access. |  -  |
|**403** | Access to the selected document, artifact, or configured DocuSign account is denied |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **addDocusignSenderView**
> AddDocusignSenderViewResponse addDocusignSenderView(addDocusignSenderViewRequest)

Creates a DocuSign sender view for the selected document or artifact; available as an Add-On Module. An explicit accountId selects the matching site configuration and provider account for this request. When omitted, retains the default docusign configuration and first-account behavior. Supply the account that owns the envelope; DocuSign validates envelope access within that account. The returned view URL is not modified to switch accounts.

### Example

```typescript
import {
    ESignatureApi,
    Configuration,
    AddDocusignSenderViewRequest
} from '@formkiq/client-sdk-typescript';

const configuration = new Configuration();
const apiInstance = new ESignatureApi(configuration);

let documentId: string; //Document Identifier (default to undefined)
let envelopeId: string; //Docusign Envelope Id (default to undefined)
let addDocusignSenderViewRequest: AddDocusignSenderViewRequest; //
let siteId: string; //Site Identifier (optional) (default to undefined)
let artifactId: string; //Artifact Document Identifier (optional) (default to undefined)
let accountId: string; //Optional DocuSign account override for this request. When supplied, selects the matching docusign or additionalDocusignAccounts configuration, authenticates with its credentials, and uses the exact provider account and matching API base URI returned by DocuSign. When omitted, retains existing behavior: use the default docusign configuration and the first account returned for its identity. A configured docusign.accountId does not implicitly set this parameter. Supply accountId separately on each supported request that needs an override. Blank, unconfigured, or inaccessible selections fail without falling back to another account. (optional) (default to undefined)

const { status, data } = await apiInstance.addDocusignSenderView(
    documentId,
    envelopeId,
    addDocusignSenderViewRequest,
    siteId,
    artifactId,
    accountId
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **addDocusignSenderViewRequest** | **AddDocusignSenderViewRequest**|  | |
| **documentId** | [**string**] | Document Identifier | defaults to undefined|
| **envelopeId** | [**string**] | Docusign Envelope Id | defaults to undefined|
| **siteId** | [**string**] | Site Identifier | (optional) defaults to undefined|
| **artifactId** | [**string**] | Artifact Document Identifier | (optional) defaults to undefined|
| **accountId** | [**string**] | Optional DocuSign account override for this request. When supplied, selects the matching docusign or additionalDocusignAccounts configuration, authenticates with its credentials, and uses the exact provider account and matching API base URI returned by DocuSign. When omitted, retains existing behavior: use the default docusign configuration and the first account returned for its identity. A configured docusign.accountId does not implicitly set this parameter. Supply accountId separately on each supported request that needs an override. Blank, unconfigured, or inaccessible selections fail without falling back to another account. | (optional) defaults to undefined|


### Return type

**AddDocusignSenderViewResponse**

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
|**200** | 200 OK |  * Access-Control-Allow-Origin -  <br>  * Access-Control-Allow-Methods -  <br>  * Access-Control-Allow-Headers -  <br>  |
|**400** | Invalid view request, blank, unconfigured, or inaccessible accountId, missing configuration, or a provider rejection of envelope access. |  -  |
|**403** | Access to the selected document, artifact, or configured DocuSign account is denied |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **addEsignatureDocusignEvents**
> AddResponse addEsignatureDocusignEvents()

DocuSign callback URL handler; available as an Add-On Module. Uses the site\'s existing docusign configuration and HMAC verification behavior.

### Example

```typescript
import {
    ESignatureApi,
    Configuration
} from '@formkiq/client-sdk-typescript';

const configuration = new Configuration();
const apiInstance = new ESignatureApi(configuration);

const { status, data } = await apiInstance.addEsignatureDocusignEvents();
```

### Parameters
This endpoint does not have any parameters.


### Return type

**AddResponse**

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
|**200** | 200 OK |  * Access-Control-Allow-Origin -  <br>  * Access-Control-Allow-Methods -  <br>  * Access-Control-Allow-Headers -  <br>  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getDocusignEnvelope**
> GetDocusignEnvelopeResponse getDocusignEnvelope()

Retrieves the DocuSign envelope using include=recipients and returns the DocuSign response directly, including envelope status and recipient routing information. No FormKiQ fields or wrapper are added. The envelope must be associated with the selected document or artifact. This read-only operation does not update document attributes or download the signed document. Available as an Add-On Module. Repeated status polling must be at least 15 minutes apart. Use recipients.signers[].recipientId from this response as entries in the optional recipientIds array in POST /esignature/docusign/{documentId}/envelopes/{envelopeId}/reminders to request reminders for selected signers. An explicit accountId selects the matching docusign or additionalDocusignAccounts configuration, its credentials, and the provider account for this request only. When omitted, uses the existing default docusign configuration and the first account returned for that identity. Use the account that owns the envelope; DocuSign validates envelope access within the selected account.

### Example

```typescript
import {
    ESignatureApi,
    Configuration
} from '@formkiq/client-sdk-typescript';

const configuration = new Configuration();
const apiInstance = new ESignatureApi(configuration);

let documentId: string; //Document Identifier (default to undefined)
let envelopeId: string; //Docusign Envelope Id (default to undefined)
let siteId: string; //Site Identifier (optional) (default to undefined)
let artifactId: string; //Artifact Document Identifier (optional) (default to undefined)
let accountId: string; //Optional DocuSign account override for this request. When supplied, selects the matching docusign or additionalDocusignAccounts configuration, authenticates with its credentials, and uses the exact provider account and matching API base URI returned by DocuSign. When omitted, retains existing behavior: use the default docusign configuration and the first account returned for its identity. A configured docusign.accountId does not implicitly set this parameter. Supply accountId separately on each supported request that needs an override. Blank, unconfigured, or inaccessible selections fail without falling back to another account. (optional) (default to undefined)
let environment: DocusignEnvironment; //DocuSign environment. When omitted, defaults to the matching account\'s configuration when accountId is supplied, otherwise to the default docusign configuration. Required when the selected configuration has no default environment. Use the environment in which the envelope was created. (optional) (default to undefined)

const { status, data } = await apiInstance.getDocusignEnvelope(
    documentId,
    envelopeId,
    siteId,
    artifactId,
    accountId,
    environment
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **documentId** | [**string**] | Document Identifier | defaults to undefined|
| **envelopeId** | [**string**] | Docusign Envelope Id | defaults to undefined|
| **siteId** | [**string**] | Site Identifier | (optional) defaults to undefined|
| **artifactId** | [**string**] | Artifact Document Identifier | (optional) defaults to undefined|
| **accountId** | [**string**] | Optional DocuSign account override for this request. When supplied, selects the matching docusign or additionalDocusignAccounts configuration, authenticates with its credentials, and uses the exact provider account and matching API base URI returned by DocuSign. When omitted, retains existing behavior: use the default docusign configuration and the first account returned for its identity. A configured docusign.accountId does not implicitly set this parameter. Supply accountId separately on each supported request that needs an override. Blank, unconfigured, or inaccessible selections fail without falling back to another account. | (optional) defaults to undefined|
| **environment** | **DocusignEnvironment** | DocuSign environment. When omitted, defaults to the matching account\&#39;s configuration when accountId is supplied, otherwise to the default docusign configuration. Required when the selected configuration has no default environment. Use the environment in which the envelope was created. | (optional) defaults to undefined|


### Return type

**GetDocusignEnvelopeResponse**

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
|**200** | DocuSign envelope with recipients |  * Access-Control-Allow-Origin -  <br>  * Access-Control-Allow-Methods -  <br>  * Access-Control-Allow-Headers -  <br>  |
|**400** | Invalid parameters, missing DocuSign configuration, or blank, unconfigured, or inaccessible accountId. |  -  |
|**401** | Authentication required |  -  |
|**403** | Access to the selected document or artifact is denied |  -  |
|**404** | Document, artifact, or associated DocuSign envelope not found |  -  |
|**429** | Envelope polling or DocuSign rate limit exceeded |  * Retry-After - Seconds to wait before another lookup <br>  |
|**502** | DocuSign authentication failure, upstream error, or invalid response |  -  |
|**504** | DocuSign request timed out |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getDocusignEnvelopeAuditEvents**
> GetDocusignEnvelopeAuditEventsResponse getDocusignEnvelopeAuditEvents()

Retrieves the audit history recorded by DocuSign for an associated envelope; available as an Add-On Module. Requires read access to the selected document or artifact and validates its stored envelope association before contacting DocuSign. Calls GET /restapi/v2.1/accounts/{accountId}/envelopes/{envelopeId}/audit_events, resolving the account, API base URI, and OAuth token through the site\'s selected DocuSign configuration. Returns DocuSign\'s JSON unchanged, including auditEvents, paymentEvents, and any additional fields, without a FormKiQ wrapper. Includes reminder and resend events when recorded by DocuSign; this history does not guarantee that every reminder is recorded or confirm inbox delivery. Reminder and resend webhook subscriptions are separate from this operation. An explicit accountId selects the matching docusign or additionalDocusignAccounts configuration, its credentials, and the provider account for this request only. When omitted, uses the existing default docusign configuration and the first account returned for that identity. Use the account that owns the envelope; DocuSign validates envelope access within the selected account.

### Example

```typescript
import {
    ESignatureApi,
    Configuration
} from '@formkiq/client-sdk-typescript';

const configuration = new Configuration();
const apiInstance = new ESignatureApi(configuration);

let documentId: string; //Document Identifier (default to undefined)
let envelopeId: string; //Docusign Envelope Id (default to undefined)
let siteId: string; //Site Identifier (optional) (default to undefined)
let artifactId: string; //Artifact Document Identifier (optional) (default to undefined)
let accountId: string; //Optional DocuSign account override for this request. When supplied, selects the matching docusign or additionalDocusignAccounts configuration, authenticates with its credentials, and uses the exact provider account and matching API base URI returned by DocuSign. When omitted, retains existing behavior: use the default docusign configuration and the first account returned for its identity. A configured docusign.accountId does not implicitly set this parameter. Supply accountId separately on each supported request that needs an override. Blank, unconfigured, or inaccessible selections fail without falling back to another account. (optional) (default to undefined)
let environment: DocusignEnvironment; //DocuSign environment. When omitted, defaults to the matching account\'s configuration when accountId is supplied, otherwise to the default docusign configuration. Required when the selected configuration has no default environment. Use the environment in which the envelope was created. (optional) (default to undefined)

const { status, data } = await apiInstance.getDocusignEnvelopeAuditEvents(
    documentId,
    envelopeId,
    siteId,
    artifactId,
    accountId,
    environment
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **documentId** | [**string**] | Document Identifier | defaults to undefined|
| **envelopeId** | [**string**] | Docusign Envelope Id | defaults to undefined|
| **siteId** | [**string**] | Site Identifier | (optional) defaults to undefined|
| **artifactId** | [**string**] | Artifact Document Identifier | (optional) defaults to undefined|
| **accountId** | [**string**] | Optional DocuSign account override for this request. When supplied, selects the matching docusign or additionalDocusignAccounts configuration, authenticates with its credentials, and uses the exact provider account and matching API base URI returned by DocuSign. When omitted, retains existing behavior: use the default docusign configuration and the first account returned for its identity. A configured docusign.accountId does not implicitly set this parameter. Supply accountId separately on each supported request that needs an override. Blank, unconfigured, or inaccessible selections fail without falling back to another account. | (optional) defaults to undefined|
| **environment** | **DocusignEnvironment** | DocuSign environment. When omitted, defaults to the matching account\&#39;s configuration when accountId is supplied, otherwise to the default docusign configuration. Required when the selected configuration has no default environment. Use the environment in which the envelope was created. | (optional) defaults to undefined|


### Return type

**GetDocusignEnvelopeAuditEventsResponse**

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
|**200** | DocuSign envelope audit history returned unchanged |  * Access-Control-Allow-Origin -  <br>  * Access-Control-Allow-Methods -  <br>  * Access-Control-Allow-Headers -  <br>  * Cache-Control - Prevents caching of the envelope audit history <br>  |
|**400** | Invalid parameters, missing DocuSign configuration, or blank, unconfigured, or inaccessible accountId. |  -  |
|**401** | Authentication required |  -  |
|**403** | Read access to the selected document or artifact is denied |  -  |
|**404** | Document, artifact, or associated DocuSign envelope not found |  -  |
|**429** | DocuSign rate limit exceeded |  * Retry-After - Seconds to wait before another lookup <br>  |
|**502** | DocuSign authentication failure, upstream error, or invalid response |  -  |
|**504** | DocuSign request timed out |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **voidDocusignEnvelope**
> VoidDocusignEnvelopeResponse voidDocusignEnvelope(voidDocusignEnvelopeRequest)

Cancels an in-progress DocuSign envelope; available as an Add-On Module. Requires write access to the selected document or artifact and a matching stored envelope ID. Calls DocuSign\'s envelope update API, PUT /restapi/v2.1/accounts/{accountId}/envelopes/{envelopeId}, with status set to voided and the supplied voidedReason. DocuSign notifies recipients that the envelope was voided, including the supplied reason. Only sent or delivered envelopes can be voided. If the envelope is already voided, returns its current state without another update or changing its original reason. Voiding cannot be undone. The existing envelope-voided callback updates the stored FormKiQ status. After a timeout, the outcome is unknown; check the existing GET envelope status endpoint before attempting the operation again. An explicit accountId selects the matching docusign or additionalDocusignAccounts configuration, its credentials, and the provider account for this request only. When omitted, uses the existing default docusign configuration and the first account returned for that identity. Use the account that owns the envelope; DocuSign validates envelope access within the selected account.

### Example

```typescript
import {
    ESignatureApi,
    Configuration,
    VoidDocusignEnvelopeRequest
} from '@formkiq/client-sdk-typescript';

const configuration = new Configuration();
const apiInstance = new ESignatureApi(configuration);

let documentId: string; //Document Identifier (default to undefined)
let envelopeId: string; //Docusign Envelope Id (default to undefined)
let voidDocusignEnvelopeRequest: VoidDocusignEnvelopeRequest; //
let siteId: string; //Site Identifier (optional) (default to undefined)
let artifactId: string; //Artifact Document Identifier (optional) (default to undefined)
let accountId: string; //Optional DocuSign account override for this request. When supplied, selects the matching docusign or additionalDocusignAccounts configuration, authenticates with its credentials, and uses the exact provider account and matching API base URI returned by DocuSign. When omitted, retains existing behavior: use the default docusign configuration and the first account returned for its identity. A configured docusign.accountId does not implicitly set this parameter. Supply accountId separately on each supported request that needs an override. Blank, unconfigured, or inaccessible selections fail without falling back to another account. (optional) (default to undefined)
let environment: DocusignEnvironment; //DocuSign environment. When omitted, defaults to the matching account\'s configuration when accountId is supplied, otherwise to the default docusign configuration. Required when the selected configuration has no default environment. Use the environment in which the envelope was created. (optional) (default to undefined)

const { status, data } = await apiInstance.voidDocusignEnvelope(
    documentId,
    envelopeId,
    voidDocusignEnvelopeRequest,
    siteId,
    artifactId,
    accountId,
    environment
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **voidDocusignEnvelopeRequest** | **VoidDocusignEnvelopeRequest**|  | |
| **documentId** | [**string**] | Document Identifier | defaults to undefined|
| **envelopeId** | [**string**] | Docusign Envelope Id | defaults to undefined|
| **siteId** | [**string**] | Site Identifier | (optional) defaults to undefined|
| **artifactId** | [**string**] | Artifact Document Identifier | (optional) defaults to undefined|
| **accountId** | [**string**] | Optional DocuSign account override for this request. When supplied, selects the matching docusign or additionalDocusignAccounts configuration, authenticates with its credentials, and uses the exact provider account and matching API base URI returned by DocuSign. When omitted, retains existing behavior: use the default docusign configuration and the first account returned for its identity. A configured docusign.accountId does not implicitly set this parameter. Supply accountId separately on each supported request that needs an override. Blank, unconfigured, or inaccessible selections fail without falling back to another account. | (optional) defaults to undefined|
| **environment** | **DocusignEnvironment** | DocuSign environment. When omitted, defaults to the matching account\&#39;s configuration when accountId is supplied, otherwise to the default docusign configuration. Required when the selected configuration has no default environment. Use the environment in which the envelope was created. | (optional) defaults to undefined|


### Return type

**VoidDocusignEnvelopeResponse**

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
|**200** | DocuSign envelope voided successfully |  * Access-Control-Allow-Origin -  <br>  * Access-Control-Allow-Methods -  <br>  * Access-Control-Allow-Headers -  <br>  |
|**400** | Invalid parameters, missing, blank, or overlong voidedReason, missing DocuSign configuration, blank, unconfigured, or inaccessible accountId, or an envelope that is not eligible to be voided. |  -  |
|**401** | Authentication required |  -  |
|**403** | Write access to the selected document or artifact is denied |  -  |
|**404** | Document, artifact, or associated DocuSign envelope not found |  -  |
|**429** | DocuSign rate limit exceeded |  -  |
|**502** | DocuSign authentication failure, upstream error, or invalid response |  -  |
|**504** | DocuSign request timed out; the void operation outcome is unknown |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

