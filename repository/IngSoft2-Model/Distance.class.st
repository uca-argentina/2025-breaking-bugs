Class {
	#name : 'Distance',
	#superclass : 'Object',
	#instVars : [
		'lightYears'
	],
	#category : 'IngSoft2-Model',
	#package : 'IngSoft2-Model'
}

{ #category : 'as yet unclassified' }
Distance class >> inLightYears: aNumber [
	^ self new initializeWithLightYears: aNumber
]

{ #category : 'as yet unclassified' }
Distance class >> inParsecs: aNumber [
	^ self inLightYears: aNumber * 3
]

{ #category : 'as yet unclassified' }
Distance >> + anotherDistance [
	^ self class inLightYears: lightYears + anotherDistance asLightYears
]

{ #category : 'as yet unclassified' }
Distance >> - aDistance [ 
	^ self class inLightYears: lightYears - aDistance asLightYears 
]

{ #category : 'as yet unclassified' }
Distance >> < anotherDistance [
	^ lightYears < anotherDistance asLightYears
]

{ #category : 'converting' }
Distance >> <= anotherDistance [
	^ lightYears <= anotherDistance asLightYears
]

{ #category : 'as yet unclassified' }
Distance >> = anotherDistance [
	^ (anotherDistance isKindOf: Distance)
		and: [ lightYears = anotherDistance asLightYears ]
]

{ #category : 'converting' }
Distance >> > anotherDistance [
	^ lightYears > anotherDistance asLightYears
]

{ #category : 'as yet unclassified' }
Distance >> asLightYears [
	^ lightYears
]

{ #category : 'converting' }
Distance >> asParsecs [
	^ lightYears / 3
]

{ #category : 'as yet unclassified' }
Distance >> asWholeParsecs [
	^ self asParsecs floor
]

{ #category : 'as yet unclassified' }
Distance >> hash [
	^ lightYears hash
]

{ #category : 'as yet unclassified' }
Distance >> initializeWithLightYears: aNumber [
	lightYears := aNumber
]
