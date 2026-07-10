# ArtifactDto

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Id** | **string** |  | 
**Name** | **string** |  | 
**Path** | **string** | Physical storage location (node-local; prefer &#x60;downloadUrl&#x60;). | 
**Type** | **string** |  | 
**Size** | **int64** | Size in bytes. | 
**DownloadUrl** | **string** | URL to download the artifact content. | 
**Previewable** | **bool** |  | 
**StorageKey** | Pointer to **NullableString** | Backend-agnostic object key when using object storage. | [optional] 

## Methods

### NewArtifactDto

`func NewArtifactDto(id string, name string, path string, type_ string, size int64, downloadUrl string, previewable bool, ) *ArtifactDto`

NewArtifactDto instantiates a new ArtifactDto object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewArtifactDtoWithDefaults

`func NewArtifactDtoWithDefaults() *ArtifactDto`

NewArtifactDtoWithDefaults instantiates a new ArtifactDto object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetId

`func (o *ArtifactDto) GetId() string`

GetId returns the Id field if non-nil, zero value otherwise.

### GetIdOk

`func (o *ArtifactDto) GetIdOk() (*string, bool)`

GetIdOk returns a tuple with the Id field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetId

`func (o *ArtifactDto) SetId(v string)`

SetId sets Id field to given value.


### GetName

`func (o *ArtifactDto) GetName() string`

GetName returns the Name field if non-nil, zero value otherwise.

### GetNameOk

`func (o *ArtifactDto) GetNameOk() (*string, bool)`

GetNameOk returns a tuple with the Name field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetName

`func (o *ArtifactDto) SetName(v string)`

SetName sets Name field to given value.


### GetPath

`func (o *ArtifactDto) GetPath() string`

GetPath returns the Path field if non-nil, zero value otherwise.

### GetPathOk

`func (o *ArtifactDto) GetPathOk() (*string, bool)`

GetPathOk returns a tuple with the Path field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetPath

`func (o *ArtifactDto) SetPath(v string)`

SetPath sets Path field to given value.


### GetType

`func (o *ArtifactDto) GetType() string`

GetType returns the Type field if non-nil, zero value otherwise.

### GetTypeOk

`func (o *ArtifactDto) GetTypeOk() (*string, bool)`

GetTypeOk returns a tuple with the Type field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetType

`func (o *ArtifactDto) SetType(v string)`

SetType sets Type field to given value.


### GetSize

`func (o *ArtifactDto) GetSize() int64`

GetSize returns the Size field if non-nil, zero value otherwise.

### GetSizeOk

`func (o *ArtifactDto) GetSizeOk() (*int64, bool)`

GetSizeOk returns a tuple with the Size field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetSize

`func (o *ArtifactDto) SetSize(v int64)`

SetSize sets Size field to given value.


### GetDownloadUrl

`func (o *ArtifactDto) GetDownloadUrl() string`

GetDownloadUrl returns the DownloadUrl field if non-nil, zero value otherwise.

### GetDownloadUrlOk

`func (o *ArtifactDto) GetDownloadUrlOk() (*string, bool)`

GetDownloadUrlOk returns a tuple with the DownloadUrl field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetDownloadUrl

`func (o *ArtifactDto) SetDownloadUrl(v string)`

SetDownloadUrl sets DownloadUrl field to given value.


### GetPreviewable

`func (o *ArtifactDto) GetPreviewable() bool`

GetPreviewable returns the Previewable field if non-nil, zero value otherwise.

### GetPreviewableOk

`func (o *ArtifactDto) GetPreviewableOk() (*bool, bool)`

GetPreviewableOk returns a tuple with the Previewable field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetPreviewable

`func (o *ArtifactDto) SetPreviewable(v bool)`

SetPreviewable sets Previewable field to given value.


### GetStorageKey

`func (o *ArtifactDto) GetStorageKey() string`

GetStorageKey returns the StorageKey field if non-nil, zero value otherwise.

### GetStorageKeyOk

`func (o *ArtifactDto) GetStorageKeyOk() (*string, bool)`

GetStorageKeyOk returns a tuple with the StorageKey field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetStorageKey

`func (o *ArtifactDto) SetStorageKey(v string)`

SetStorageKey sets StorageKey field to given value.

### HasStorageKey

`func (o *ArtifactDto) HasStorageKey() bool`

HasStorageKey returns a boolean if a field has been set.

### SetStorageKeyNil

`func (o *ArtifactDto) SetStorageKeyNil(b bool)`

 SetStorageKeyNil sets the value for StorageKey to be an explicit nil

### UnsetStorageKey
`func (o *ArtifactDto) UnsetStorageKey()`

UnsetStorageKey ensures that no value is present for StorageKey, not even an explicit nil

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


