Class {
	#name : 'Country',
	#superclass : 'Object',
	#instVars : [
		'svgPath',
		'name',
		'code'
	],
	#category : 'Country',
	#package : 'Country'
}

{ #category : 'converting' }
Country >> asRSShape [
^ RSSVGPath new svgPath: svgPath
]

{ #category : 'instance creation' }
Country >> fromXML: aXMLElement [
	svgPath := aXMLElement attributeAt: 'd'.
	name := aXMLElement attributeAt: 'title'.
	code := aXMLElement attributeAt: 'id'.
]

{ #category : 'as yet unclassified' }
Country >> inspectorShape: abBuilder [
<inspectorPresentationOrder: 0 title: 'Shape'>
| canvas |
canvas := RSCanvas new.
canvas add: self asRSShape.
canvas @ RSCanvasController.
^ SpRoassalInspectorPresenter new canvas: canvas; yourself
]

{ #category : 'printing' }
Country >> printOn: aStream [
super printOn: aStream.
aStream nextPutAll: ' ', name
]
