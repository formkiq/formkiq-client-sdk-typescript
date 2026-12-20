# EntityApi

All URIs are relative to *http://localhost*

|Method | HTTP request | Description|
|------------- | ------------- | -------------|
|[**addEntity**](#addentity) | **POST** /entities/{entityTypeId} | Add New Entity|
|[**addEntityType**](#addentitytype) | **POST** /entityTypes | Add New EntityType|
|[**deleteEntity**](#deleteentity) | **DELETE** /entities/{entityTypeId}/{entityId} | Deletes Entity|
|[**deleteEntityAttribute**](#deleteentityattribute) | **DELETE** /entities/{entityTypeId}/{entityId}/attributes/{attributeKey} | Deletes Entity Attribute|
|[**deleteEntityType**](#deleteentitytype) | **DELETE** /entityTypes/{entityTypeId} | Deletes Entity Type|
|[**getEntities**](#getentities) | **GET** /entities/{entityTypeId} | Get Entities|
|[**getEntity**](#getentity) | **GET** /entities/{entityTypeId}/{entityId} | Get Entity|
|[**getEntityType**](#getentitytype) | **GET** /entityTypes/{entityTypeId} | Get EntityType|
|[**getEntityTypes**](#getentitytypes) | **GET** /entityTypes | Get EntityTypes|
|[**setEntity**](#setentity) | **PUT** /entities/{entityTypeId}/{entityId} | Set Entity|
|[**setEntityType**](#setentitytype) | **PUT** /entityTypes/{entityTypeId} | Set EntityType|
|[**updateEntity**](#updateentity) | **PATCH** /entities/{entityTypeId}/{entityId} | Update Entity|

# **addEntity**
> AddEntityResponse addEntity(addEntityRequest)

Creates an entity.  Requires WRITE_RETENTION_POLICY for the PRESET RetentionPolicy type, WRITE_REMINDER_POLICY for the PRESET ReminderPolicy type, or WRITE_ENTITY for other types. The dedicated preset permission replaces the generic entity permission; WRITE_ENTITY alone does not authorize either dedicated preset. The preset is identified by its stored namespace and name, whether the request identifies the entity type by name or UUID. A CUSTOM type with the same name continues to use the generic entity permission.

### Example

```typescript
import {
    EntityApi,
    Configuration,
    AddEntityRequest
} from '@formkiq/client-sdk-typescript';

const configuration = new Configuration();
const apiInstance = new EntityApi(configuration);

let entityTypeId: string; //EntityType Identifier (default to undefined)
let addEntityRequest: AddEntityRequest; //
let siteId: string; //Site Identifier (optional) (default to undefined)
let namespace: 'PRESET' | 'CUSTOM'; //Namespace Identifier (optional) (default to undefined)

const { status, data } = await apiInstance.addEntity(
    entityTypeId,
    addEntityRequest,
    siteId,
    namespace
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **addEntityRequest** | **AddEntityRequest**|  | |
| **entityTypeId** | [**string**] | EntityType Identifier | defaults to undefined|
| **siteId** | [**string**] | Site Identifier | (optional) defaults to undefined|
| **namespace** | [**&#39;PRESET&#39; | &#39;CUSTOM&#39;**]**Array<&#39;PRESET&#39; &#124; &#39;CUSTOM&#39;>** | Namespace Identifier | (optional) defaults to undefined|


### Return type

**AddEntityResponse**

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
|**201** | 201 CREATED |  * Access-Control-Allow-Origin -  <br>  * Access-Control-Allow-Methods -  <br>  * Access-Control-Allow-Headers -  <br>  |
|**400** | 400 OK |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **addEntityType**
> AddEntityTypeResponse addEntityType(addEntityTypeRequest)

Creates an entity type.  Requires WRITE_RETENTION_POLICY for the PRESET RetentionPolicy type, WRITE_REMINDER_POLICY for the PRESET ReminderPolicy type, or WRITE_ENTITY for other types. The dedicated preset permission replaces the generic entity permission; WRITE_ENTITY alone does not authorize either dedicated preset. The preset is identified by the namespace and name in the request body.

### Example

```typescript
import {
    EntityApi,
    Configuration,
    AddEntityTypeRequest
} from '@formkiq/client-sdk-typescript';

const configuration = new Configuration();
const apiInstance = new EntityApi(configuration);

let addEntityTypeRequest: AddEntityTypeRequest; //
let siteId: string; //Site Identifier (optional) (default to undefined)

const { status, data } = await apiInstance.addEntityType(
    addEntityTypeRequest,
    siteId
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **addEntityTypeRequest** | **AddEntityTypeRequest**|  | |
| **siteId** | [**string**] | Site Identifier | (optional) defaults to undefined|


### Return type

**AddEntityTypeResponse**

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
|**201** | 201 CREATED |  * Access-Control-Allow-Origin -  <br>  * Access-Control-Allow-Methods -  <br>  * Access-Control-Allow-Headers -  <br>  |
|**400** | 400 OK |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **deleteEntity**
> DeleteResponse deleteEntity()

Deletes an entity.  Requires DELETE_RETENTION_POLICY for the PRESET RetentionPolicy type, DELETE_REMINDER_POLICY for the PRESET ReminderPolicy type, or DELETE_ENTITY for other types. The dedicated preset permission replaces the generic entity permission; DELETE_ENTITY alone does not authorize either dedicated preset. The preset is identified by its stored namespace and name, whether the request identifies the entity type by name or UUID. A CUSTOM type with the same name continues to use the generic entity permission.

### Example

```typescript
import {
    EntityApi,
    Configuration
} from '@formkiq/client-sdk-typescript';

const configuration = new Configuration();
const apiInstance = new EntityApi(configuration);

let entityTypeId: string; //EntityType Identifier (default to undefined)
let entityId: string; //Entity Identifier (default to undefined)
let siteId: string; //Site Identifier (optional) (default to undefined)

const { status, data } = await apiInstance.deleteEntity(
    entityTypeId,
    entityId,
    siteId
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **entityTypeId** | [**string**] | EntityType Identifier | defaults to undefined|
| **entityId** | [**string**] | Entity Identifier | defaults to undefined|
| **siteId** | [**string**] | Site Identifier | (optional) defaults to undefined|


### Return type

**DeleteResponse**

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

# **deleteEntityAttribute**
> DeleteResponse deleteEntityAttribute()

Deletes an entity attribute. Requires DELETE_ENTITY. Attributes cannot be removed from PRESET entities, including RetentionPolicy and ReminderPolicy.

### Example

```typescript
import {
    EntityApi,
    Configuration
} from '@formkiq/client-sdk-typescript';

const configuration = new Configuration();
const apiInstance = new EntityApi(configuration);

let entityTypeId: string; //EntityType Identifier (default to undefined)
let entityId: string; //Entity Identifier (default to undefined)
let attributeKey: string; //Attribute Key (default to undefined)
let siteId: string; //Site Identifier (optional) (default to undefined)

const { status, data } = await apiInstance.deleteEntityAttribute(
    entityTypeId,
    entityId,
    attributeKey,
    siteId
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **entityTypeId** | [**string**] | EntityType Identifier | defaults to undefined|
| **entityId** | [**string**] | Entity Identifier | defaults to undefined|
| **attributeKey** | [**string**] | Attribute Key | defaults to undefined|
| **siteId** | [**string**] | Site Identifier | (optional) defaults to undefined|


### Return type

**DeleteResponse**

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

# **deleteEntityType**
> DeleteResponse deleteEntityType()

Deletes an entity type.  Requires DELETE_RETENTION_POLICY for the PRESET RetentionPolicy type, DELETE_REMINDER_POLICY for the PRESET ReminderPolicy type, or DELETE_ENTITY for other types. The dedicated preset permission replaces the generic entity permission; DELETE_ENTITY alone does not authorize either dedicated preset. The preset is identified by its stored namespace and name, whether the request identifies the entity type by name or UUID. A CUSTOM type with the same name continues to use the generic entity permission.

### Example

```typescript
import {
    EntityApi,
    Configuration
} from '@formkiq/client-sdk-typescript';

const configuration = new Configuration();
const apiInstance = new EntityApi(configuration);

let entityTypeId: string; //EntityType Identifier (default to undefined)
let siteId: string; //Site Identifier (optional) (default to undefined)

const { status, data } = await apiInstance.deleteEntityType(
    entityTypeId,
    siteId
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **entityTypeId** | [**string**] | EntityType Identifier | defaults to undefined|
| **siteId** | [**string**] | Site Identifier | (optional) defaults to undefined|


### Return type

**DeleteResponse**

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

# **getEntities**
> GetEntitiesResponse getEntities()

Returns a list of entities.  Requires READ_RETENTION_POLICY for the PRESET RetentionPolicy type, READ_REMINDER_POLICY for the PRESET ReminderPolicy type, or READ_ENTITY for other types. The dedicated preset permission replaces the generic entity permission; READ_ENTITY alone does not authorize either dedicated preset. The preset is identified by its stored namespace and name, whether the request identifies the entity type by name or UUID. A CUSTOM type with the same name continues to use the generic entity permission.

### Example

```typescript
import {
    EntityApi,
    Configuration
} from '@formkiq/client-sdk-typescript';

const configuration = new Configuration();
const apiInstance = new EntityApi(configuration);

let entityTypeId: string; //EntityType Identifier (default to undefined)
let siteId: string; //Site Identifier (optional) (default to undefined)
let namespace: 'PRESET' | 'CUSTOM'; //Namespace Identifier (optional) (default to undefined)
let next: string; //Next page of results token (optional) (default to undefined)
let limit: string; //Limit Results (optional) (default to '10')

const { status, data } = await apiInstance.getEntities(
    entityTypeId,
    siteId,
    namespace,
    next,
    limit
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **entityTypeId** | [**string**] | EntityType Identifier | defaults to undefined|
| **siteId** | [**string**] | Site Identifier | (optional) defaults to undefined|
| **namespace** | [**&#39;PRESET&#39; | &#39;CUSTOM&#39;**]**Array<&#39;PRESET&#39; &#124; &#39;CUSTOM&#39;>** | Namespace Identifier | (optional) defaults to undefined|
| **next** | [**string**] | Next page of results token | (optional) defaults to undefined|
| **limit** | [**string**] | Limit Results | (optional) defaults to '10'|


### Return type

**GetEntitiesResponse**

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

# **getEntity**
> GetEntityResponse getEntity()

Returns an entity.  Requires READ_RETENTION_POLICY for the PRESET RetentionPolicy type, READ_REMINDER_POLICY for the PRESET ReminderPolicy type, or READ_ENTITY for other types. The dedicated preset permission replaces the generic entity permission; READ_ENTITY alone does not authorize either dedicated preset. The preset is identified by its stored namespace and name, whether the request identifies the entity type by name or UUID. A CUSTOM type with the same name continues to use the generic entity permission.

### Example

```typescript
import {
    EntityApi,
    Configuration
} from '@formkiq/client-sdk-typescript';

const configuration = new Configuration();
const apiInstance = new EntityApi(configuration);

let entityTypeId: string; //EntityType Identifier (default to undefined)
let entityId: string; //Entity Identifier (default to undefined)
let siteId: string; //Site Identifier (optional) (default to undefined)
let namespace: 'PRESET' | 'CUSTOM'; //Namespace Identifier (optional) (default to undefined)

const { status, data } = await apiInstance.getEntity(
    entityTypeId,
    entityId,
    siteId,
    namespace
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **entityTypeId** | [**string**] | EntityType Identifier | defaults to undefined|
| **entityId** | [**string**] | Entity Identifier | defaults to undefined|
| **siteId** | [**string**] | Site Identifier | (optional) defaults to undefined|
| **namespace** | [**&#39;PRESET&#39; | &#39;CUSTOM&#39;**]**Array<&#39;PRESET&#39; &#124; &#39;CUSTOM&#39;>** | Namespace Identifier | (optional) defaults to undefined|


### Return type

**GetEntityResponse**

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

# **getEntityType**
> GetEntityTypeResponse getEntityType()

Returns an entity type.  Requires READ_RETENTION_POLICY for the PRESET RetentionPolicy type, READ_REMINDER_POLICY for the PRESET ReminderPolicy type, or READ_ENTITY for other types. The dedicated preset permission replaces the generic entity permission; READ_ENTITY alone does not authorize either dedicated preset. The preset is identified by its stored namespace and name, whether the request identifies the entity type by name or UUID. A CUSTOM type with the same name continues to use the generic entity permission.

### Example

```typescript
import {
    EntityApi,
    Configuration
} from '@formkiq/client-sdk-typescript';

const configuration = new Configuration();
const apiInstance = new EntityApi(configuration);

let entityTypeId: string; //EntityType Identifier (default to undefined)
let siteId: string; //Site Identifier (optional) (default to undefined)
let namespace: 'PRESET' | 'CUSTOM'; //Namespace Identifier (optional) (default to undefined)

const { status, data } = await apiInstance.getEntityType(
    entityTypeId,
    siteId,
    namespace
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **entityTypeId** | [**string**] | EntityType Identifier | defaults to undefined|
| **siteId** | [**string**] | Site Identifier | (optional) defaults to undefined|
| **namespace** | [**&#39;PRESET&#39; | &#39;CUSTOM&#39;**]**Array<&#39;PRESET&#39; &#124; &#39;CUSTOM&#39;>** | Namespace Identifier | (optional) defaults to undefined|


### Return type

**GetEntityTypeResponse**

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

# **getEntityTypes**
> GetEntityTypesResponse getEntityTypes()

Returns a list of entity types.  Requires READ_ENTITY for both CUSTOM and PRESET namespaces.

### Example

```typescript
import {
    EntityApi,
    Configuration
} from '@formkiq/client-sdk-typescript';

const configuration = new Configuration();
const apiInstance = new EntityApi(configuration);

let siteId: string; //Site Identifier (optional) (default to undefined)
let namespace: 'PRESET' | 'CUSTOM'; //Namespace Identifier (optional) (default to undefined)
let next: string; //Next page of results token (optional) (default to undefined)
let limit: string; //Limit Results (optional) (default to '10')

const { status, data } = await apiInstance.getEntityTypes(
    siteId,
    namespace,
    next,
    limit
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **siteId** | [**string**] | Site Identifier | (optional) defaults to undefined|
| **namespace** | [**&#39;PRESET&#39; | &#39;CUSTOM&#39;**]**Array<&#39;PRESET&#39; &#124; &#39;CUSTOM&#39;>** | Namespace Identifier | (optional) defaults to undefined|
| **next** | [**string**] | Next page of results token | (optional) defaults to undefined|
| **limit** | [**string**] | Limit Results | (optional) defaults to '10'|


### Return type

**GetEntityTypesResponse**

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

# **setEntity**
> SetResponse setEntity(setEntityRequest)

Sets an entity.  Requires WRITE_RETENTION_POLICY for the PRESET RetentionPolicy type, WRITE_REMINDER_POLICY for the PRESET ReminderPolicy type, or WRITE_ENTITY for other types. The dedicated preset permission replaces the generic entity permission; WRITE_ENTITY alone does not authorize either dedicated preset. The preset is identified by its stored namespace and name, whether the request identifies the entity type by name or UUID. A CUSTOM type with the same name continues to use the generic entity permission.

### Example

```typescript
import {
    EntityApi,
    Configuration,
    SetEntityRequest
} from '@formkiq/client-sdk-typescript';

const configuration = new Configuration();
const apiInstance = new EntityApi(configuration);

let entityTypeId: string; //EntityType Identifier (default to undefined)
let entityId: string; //Entity Identifier (default to undefined)
let setEntityRequest: SetEntityRequest; //
let siteId: string; //Site Identifier (optional) (default to undefined)
let namespace: 'PRESET' | 'CUSTOM'; //Namespace Identifier (optional) (default to undefined)
let createIfMissing: boolean; //When true, skip checking whether the resource exists before setting it (optional) (default to false)

const { status, data } = await apiInstance.setEntity(
    entityTypeId,
    entityId,
    setEntityRequest,
    siteId,
    namespace,
    createIfMissing
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **setEntityRequest** | **SetEntityRequest**|  | |
| **entityTypeId** | [**string**] | EntityType Identifier | defaults to undefined|
| **entityId** | [**string**] | Entity Identifier | defaults to undefined|
| **siteId** | [**string**] | Site Identifier | (optional) defaults to undefined|
| **namespace** | [**&#39;PRESET&#39; | &#39;CUSTOM&#39;**]**Array<&#39;PRESET&#39; &#124; &#39;CUSTOM&#39;>** | Namespace Identifier | (optional) defaults to undefined|
| **createIfMissing** | [**boolean**] | When true, skip checking whether the resource exists before setting it | (optional) defaults to false|


### Return type

**SetResponse**

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
|**200** | 200 OK |  * Access-Control-Allow-Origin -  <br>  * Access-Control-Allow-Methods -  <br>  * Access-Control-Allow-Headers -  <br>  |
|**400** | 400 OK |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **setEntityType**
> SetResponse setEntityType(setEntityTypeRequest)

Sets an entity type.  Existing PRESET entity type names cannot be changed, including when createIfMissing=true. CUSTOM entity types can be renamed.  Requires WRITE_RETENTION_POLICY for the PRESET RetentionPolicy type, WRITE_REMINDER_POLICY for the PRESET ReminderPolicy type, or WRITE_ENTITY for other types. The dedicated preset permission replaces the generic entity permission; WRITE_ENTITY alone does not authorize either dedicated preset. Existing types use their stored namespace and name. When creating a missing type, the namespace and name in the request body determine the permission. Updating an existing type must not bypass its current permission requirement.

### Example

```typescript
import {
    EntityApi,
    Configuration,
    SetEntityTypeRequest
} from '@formkiq/client-sdk-typescript';

const configuration = new Configuration();
const apiInstance = new EntityApi(configuration);

let entityTypeId: string; //EntityType Identifier (default to undefined)
let setEntityTypeRequest: SetEntityTypeRequest; //
let siteId: string; //Site Identifier (optional) (default to undefined)
let createIfMissing: boolean; //When true, skip checking whether the resource exists before setting it (optional) (default to false)

const { status, data } = await apiInstance.setEntityType(
    entityTypeId,
    setEntityTypeRequest,
    siteId,
    createIfMissing
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **setEntityTypeRequest** | **SetEntityTypeRequest**|  | |
| **entityTypeId** | [**string**] | EntityType Identifier | defaults to undefined|
| **siteId** | [**string**] | Site Identifier | (optional) defaults to undefined|
| **createIfMissing** | [**boolean**] | When true, skip checking whether the resource exists before setting it | (optional) defaults to false|


### Return type

**SetResponse**

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
|**200** | 200 OK |  * Access-Control-Allow-Origin -  <br>  * Access-Control-Allow-Methods -  <br>  * Access-Control-Allow-Headers -  <br>  |
|**400** | 400 OK |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **updateEntity**
> UpdateResponse updateEntity(updateEntityRequest)

Updates an entity.  Requires WRITE_RETENTION_POLICY for the PRESET RetentionPolicy type, WRITE_REMINDER_POLICY for the PRESET ReminderPolicy type, or WRITE_ENTITY for other types. The dedicated preset permission replaces the generic entity permission; WRITE_ENTITY alone does not authorize either dedicated preset. The preset is identified by its stored namespace and name, whether the request identifies the entity type by name or UUID. A CUSTOM type with the same name continues to use the generic entity permission.

### Example

```typescript
import {
    EntityApi,
    Configuration,
    UpdateEntityRequest
} from '@formkiq/client-sdk-typescript';

const configuration = new Configuration();
const apiInstance = new EntityApi(configuration);

let entityTypeId: string; //EntityType Identifier (default to undefined)
let entityId: string; //Entity Identifier (default to undefined)
let updateEntityRequest: UpdateEntityRequest; //
let siteId: string; //Site Identifier (optional) (default to undefined)
let namespace: 'PRESET' | 'CUSTOM'; //Namespace Identifier (optional) (default to undefined)

const { status, data } = await apiInstance.updateEntity(
    entityTypeId,
    entityId,
    updateEntityRequest,
    siteId,
    namespace
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **updateEntityRequest** | **UpdateEntityRequest**|  | |
| **entityTypeId** | [**string**] | EntityType Identifier | defaults to undefined|
| **entityId** | [**string**] | Entity Identifier | defaults to undefined|
| **siteId** | [**string**] | Site Identifier | (optional) defaults to undefined|
| **namespace** | [**&#39;PRESET&#39; | &#39;CUSTOM&#39;**]**Array<&#39;PRESET&#39; &#124; &#39;CUSTOM&#39;>** | Namespace Identifier | (optional) defaults to undefined|


### Return type

**UpdateResponse**

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
|**200** | 200 OK |  * Access-Control-Allow-Origin -  <br>  * Access-Control-Allow-Methods -  <br>  * Access-Control-Allow-Headers -  <br>  |
|**400** | 400 OK |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

