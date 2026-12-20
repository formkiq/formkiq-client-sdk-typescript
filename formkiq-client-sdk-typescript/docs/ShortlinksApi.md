# ShortlinksApi

All URIs are relative to *http://localhost*

|Method | HTTP request | Description|
|------------- | ------------- | -------------|
|[**addShortlink**](#addshortlink) | **POST** /shortlinks | Add shortlink|
|[**deleteShortlink**](#deleteshortlink) | **DELETE** /shortlinks/{slug} | Delete a short link|
|[**getShortlinks**](#getshortlinks) | **GET** /shortlinks | Get shortlinks|
|[**updateShortlink**](#updateshortlink) | **PATCH** /shortlinks/{slug} | Update a short link target|

# **addShortlink**
> AddShortlinkResponse addShortlink(addShortlinkRequest)

Create a short link for exactly one target, either `targetUrl` or `document`. URL targets redirect anonymously from `/s/{slug}` to the stored URL. Document targets redirect from `/s/{slug}` to the Shortlinks API\'s `/s/documents/{slug}/url` endpoint, where the caller must supply a valid JWT. Creating a document link also requires read access to the specified document. The optional siteId query parameter selects the site for the short link and its document. Set document.versionKey to pin a document link to an exact version. Omit it or set it to null to resolve the latest version each time the link is used. The short-link record has an independent lifecycle: changes to or deletion of document metadata do not update or revoke the short link. Content delivery still depends on the target content or version remaining available.

### Example

```typescript
import {
    ShortlinksApi,
    Configuration,
    AddShortlinkRequest
} from '@formkiq/client-sdk-typescript';

const configuration = new Configuration();
const apiInstance = new ShortlinksApi(configuration);

let addShortlinkRequest: AddShortlinkRequest; //
let siteId: string; //Site Identifier (optional) (default to undefined)

const { status, data } = await apiInstance.addShortlink(
    addShortlinkRequest,
    siteId
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **addShortlinkRequest** | **AddShortlinkRequest**|  | |
| **siteId** | [**string**] | Site Identifier | (optional) defaults to undefined|


### Return type

**AddShortlinkResponse**

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
|**201** | 201 CREATED |  * Access-Control-Allow-Origin -  <br>  * Access-Control-Allow-Methods -  <br>  * Access-Control-Allow-Headers -  <br>  |
|**400** | Invalid request. Supply exactly one of targetUrl or document. |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **deleteShortlink**
> deleteShortlink()

Delete a short link by slug, including URL and document targets. Requires the Shortlinks Add-On Module and `DELETE_SHORTLINKS` on the link\'s site.

### Example

```typescript
import {
    ShortlinksApi,
    Configuration
} from '@formkiq/client-sdk-typescript';

const configuration = new Configuration();
const apiInstance = new ShortlinksApi(configuration);

let slug: string; //Slug of the URL or document short link to delete. (default to undefined)
let siteId: string; //Site Identifier (optional) (default to undefined)

const { status, data } = await apiInstance.deleteShortlink(
    slug,
    siteId
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **slug** | [**string**] | Slug of the URL or document short link to delete. | defaults to undefined|
| **siteId** | [**string**] | Site Identifier | (optional) defaults to undefined|


### Return type

void (empty response body)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: Not defined


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
|**204** | The short-link record was deleted. Further resolution returns 404. |  * Access-Control-Allow-Origin -  <br>  * Access-Control-Allow-Methods -  <br>  * Access-Control-Allow-Headers -  <br>  |
|**403** | The caller lacks permission to delete short links for the specified site. |  -  |
|**404** | The short link was not found for the specified site. |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getShortlinks**
> GetShortlinksResponse getShortlinks()

Return a page of short-link metadata for the selected site. Requires the Shortlinks Add-On Module and READ_SYSTEM_MANAGEMENT on that site. The optional siteId query parameter selects the site; limit and next control pagination. The limit defaults to 10 when omitted, nonnumeric, outside the supported integer range, or less than 1. Unrecognized or expired public next tokens are ignored, returning the first page of results. Listing short links does not resolve their targets or consume any uses. Stored targetUrl values are returned unchanged, including already signed URLs; listing does not generate a new target URL. Internal download details, database keys, and separate authorization bookkeeping fields are not returned.

### Example

```typescript
import {
    ShortlinksApi,
    Configuration
} from '@formkiq/client-sdk-typescript';

const configuration = new Configuration();
const apiInstance = new ShortlinksApi(configuration);

let siteId: string; //Site Identifier (optional) (default to undefined)
let limit: string; //Limit Results (optional) (default to '10')
let next: string; //Next page of results token (optional) (default to undefined)

const { status, data } = await apiInstance.getShortlinks(
    siteId,
    limit,
    next
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **siteId** | [**string**] | Site Identifier | (optional) defaults to undefined|
| **limit** | [**string**] | Limit Results | (optional) defaults to '10'|
| **next** | [**string**] | Next page of results token | (optional) defaults to undefined|


### Return type

**GetShortlinksResponse**

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
|**200** | A page of short links for the selected site. |  * Access-Control-Allow-Origin -  <br>  * Access-Control-Allow-Methods -  <br>  * Access-Control-Allow-Headers -  <br>  * Cache-Control - Target update responses use no-store. <br>  |
|**401** | Authentication is required. |  -  |
|**403** | The caller lacks READ_SYSTEM_MANAGEMENT on the selected site. |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **updateShortlink**
> AddShortlinkResponse updateShortlink(updateShortlinkRequest)

Change the target of an existing short link without changing its slug or URL. Requires the Shortlinks Add-On Module and WRITE_SHORTLINKS on the link\'s site. Updating a document target also requires read access to the resulting document, artifact, and version on that site.  Supply exactly one of targetUrl or document. Supplying targetUrl replaces any document target and resolves anonymously. Supplying document updates an existing document target or replaces a URL target; document targets require a valid JWT at /s/documents/{slug}/url, as with POST /shortlinks.  Supplying document replaces the whole document target. Always include documentId, even when it is unchanged. Include artifactId to select an artifact; omit it or set it to null to select the parent document. Include versionKey to pin an exact version; omit it or set it to null to follow the latest version. Omitted fields do not retain values from the previous document target.  The owning site, expiry, usage limit, and redemption count are unchanged. Updating the target does not renew the link or restore exhausted uses. Short links and documents have independent lifecycles. This operation changes only the short-link target; it does not modify the source document. Document metadata changes or deletion do not update or revoke the short-link record. Content delivery still depends on the target content or version being available.

### Example

```typescript
import {
    ShortlinksApi,
    Configuration,
    UpdateShortlinkRequest
} from '@formkiq/client-sdk-typescript';

const configuration = new Configuration();
const apiInstance = new ShortlinksApi(configuration);

let slug: string; //Slug of the short link to update. (default to undefined)
let updateShortlinkRequest: UpdateShortlinkRequest; //
let siteId: string; //Site Identifier (optional) (default to undefined)

const { status, data } = await apiInstance.updateShortlink(
    slug,
    updateShortlinkRequest,
    siteId
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **updateShortlinkRequest** | **UpdateShortlinkRequest**|  | |
| **slug** | [**string**] | Slug of the short link to update. | defaults to undefined|
| **siteId** | [**string**] | Site Identifier | (optional) defaults to undefined|


### Return type

**AddShortlinkResponse**

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
|**200** | The target was updated. The response contains the unchanged short URL and its resulting access mode. |  * Access-Control-Allow-Origin -  <br>  * Access-Control-Allow-Methods -  <br>  * Access-Control-Allow-Headers -  <br>  * Cache-Control - Target update responses use no-store. <br>  |
|**400** | Invalid update. Supply exactly one of targetUrl or a complete document target containing documentId. |  -  |
|**401** | Authentication is required. |  -  |
|**403** | The caller lacks permission to update the link or access the resulting document target. |  -  |
|**404** | The short link was not found for the specified site, or the resulting document, artifact, or version was not found. |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

