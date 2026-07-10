# ArtifactListEnvelope

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Artifacts** | [**[]ArtifactDto**](ArtifactDto.md) |  | 
**Total** | **int32** |  | 

## Methods

### NewArtifactListEnvelope

`func NewArtifactListEnvelope(artifacts []ArtifactDto, total int32, ) *ArtifactListEnvelope`

NewArtifactListEnvelope instantiates a new ArtifactListEnvelope object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewArtifactListEnvelopeWithDefaults

`func NewArtifactListEnvelopeWithDefaults() *ArtifactListEnvelope`

NewArtifactListEnvelopeWithDefaults instantiates a new ArtifactListEnvelope object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetArtifacts

`func (o *ArtifactListEnvelope) GetArtifacts() []ArtifactDto`

GetArtifacts returns the Artifacts field if non-nil, zero value otherwise.

### GetArtifactsOk

`func (o *ArtifactListEnvelope) GetArtifactsOk() (*[]ArtifactDto, bool)`

GetArtifactsOk returns a tuple with the Artifacts field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetArtifacts

`func (o *ArtifactListEnvelope) SetArtifacts(v []ArtifactDto)`

SetArtifacts sets Artifacts field to given value.


### GetTotal

`func (o *ArtifactListEnvelope) GetTotal() int32`

GetTotal returns the Total field if non-nil, zero value otherwise.

### GetTotalOk

`func (o *ArtifactListEnvelope) GetTotalOk() (*int32, bool)`

GetTotalOk returns a tuple with the Total field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetTotal

`func (o *ArtifactListEnvelope) SetTotal(v int32)`

SetTotal sets Total field to given value.



[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


