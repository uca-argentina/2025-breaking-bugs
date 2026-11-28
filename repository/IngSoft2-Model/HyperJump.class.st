Class {
	#name : 'HyperJump',
	#superclass : 'Effect',
	#instVars : [
		'currentIndex',
		'jumps'
	],
	#category : 'IngSoft2-Model',
	#package : 'IngSoft2-Model'
}

{ #category : 'as yet unclassified' }
HyperJump class >> withDescendingFrom: aMaxDistance step: aStepDistance [

	| jumpList current |
	jumpList := OrderedCollection new.
	current := aMaxDistance.
	[ current > (Distance inParsecs: 0) ] whileTrue: [
		jumpList add: current.
		current := current - aStepDistance ].
	^ self new initializeWithJumps: jumpList asArray
]

{ #category : 'as yet unclassified' }
HyperJump class >> withDescendingLightYearsFrom: maxLightYears step: stepSize [

	^ self
		  withDescendingFrom: (Distance inLightYears: maxLightYears)
		  step: (Distance inLightYears: stepSize)

]

{ #category : 'as yet unclassified' }
HyperJump class >> withDescendingParsecsFrom: maxParsecs step: stepSize [

	^ self
		  withDescendingFrom: (Distance inParsecs: maxParsecs)
		  step: (Distance inParsecs: stepSize)
]

{ #category : 'initialization' }
HyperJump >> applyTo: aSpaceship in: aGame [

	| jump tilesToAdvance |
	jumps size = currentIndex ifTrue: [ currentIndex := 0 ].
	currentIndex := currentIndex + 1.
	jump := jumps at: currentIndex.
	tilesToAdvance := jump asWholeParsecs // self parsecsPerTile.
	aSpaceship moveToPosition: aSpaceship getPosition + tilesToAdvance.
	aGame registerAppliedEffect: self
]

{ #category : 'initialization' }
HyperJump >> initializeWithJumps: aDistanceArray [

	jumps := aDistanceArray.
	currentIndex := 0
]

{ #category : 'initialization' }
HyperJump >> parsecsPerTile [
	^ 2
]
