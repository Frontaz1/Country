Class {
	#name : 'EarthMap',
	#superclass : 'Object',
	#instVars : [
		'countries'
	],
	#category : 'Country',
	#package : 'Country'
}

{ #category : 'as yet unclassified' }
EarthMap >> importCountriesFrom: aFileReference [
  | xmlTree countryNodes |
  
  "On construit l’arbre XML depuis le fichier"
  xmlTree := self xmlTreeFromFile: aFileReference.
  
  "On récupère tous les noeuds qui correspondent à des pays.
   Dans un fichier SVG, ce sont souvent des <path>."
  countryNodes := xmlTree allElementsSelect: [ :each | each name = 'path' ].
  
  "Pour chaque noeud pays, on appelle importCountryFromXMLNode:"
  countryNodes do: [ :node |
    self importCountryFromXMLNode: node ].
]

{ #category : 'as yet unclassified' }
EarthMap >> importCountryFromXMLNode: aXMLElement [
countries add: (Country new fromXML: aXMLElement)
]

{ #category : 'initialization' }
EarthMap >> initialize [
super initialize.
countries := OrderedCollection new
]

{ #category : 'as yet unclassified' }
EarthMap >> openPopulatedCanvas [
self populatedCanvas open
]

{ #category : 'as yet unclassified' }
EarthMap >> populatedCanvas [
^ RSCanvas new
addAll: (countries collect: [ :country | country asRSShape ]);
@ RSCanvasController;
yourself
]

{ #category : 'as yet unclassified' }
EarthMap >> xmlTreeFromFile: aFileName [
^ aFileName asFileReference readStreamDo: [ :stream |
(XMLDOMParser parse: stream) document ]
]
