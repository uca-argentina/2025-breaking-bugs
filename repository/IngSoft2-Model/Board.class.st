Class {
	#name : 'Board',
	#superclass : 'Object',
	#instVars : [
		'wormholeEntry',
		'wormholeExit',
		'tiles',
		'isInParcecs',
		'length'
	],
	#category : 'IngSoft2-Model',
	#package : 'IngSoft2-Model'
}

{ #category : 'accessing' }
Board class >> validate: aSize [

	aSize <= 0 ifTrue: [
		Error signal: 'The length of the board should be positive' ]
]

{ #category : 'validation' }
Board class >> validate: wormholeEntry and: wormholeExit within: aBoardSize [

	(wormholeEntry > aBoardSize or: wormholeExit > aBoardSize) ifTrue: [
		Error signal: 'The wormhole cannot be outside of the board' ]
]

{ #category : 'validation' }
Board class >> validate: wormholeEntry isLowerThan: wormholeExit [

	wormholeEntry >= wormholeExit ifTrue: [
		Error signal:
			'Wormhole entry position value has to be lower than the exit position value' ]
]

{ #category : 'validation' }
Board class >> validate: wormholeEntry notEqualTo: wormholeExit [

	wormholeEntry = wormholeExit ifTrue: [
		Error signal:
			'The entry and the exit of the wormhole cannot be at the same position' ]
]

{ #category : 'validation' }
Board class >> validateAreNotNegative: wormholeEntry and: wormholeExit [

	(wormholeEntry <= 0 or: wormholeExit <= 0) ifTrue: [
		Error signal: 'The wormhole cannot have negative entry or exit' ]
]

{ #category : 'as yet unclassified' }
Board class >> validateSize: aSize andWormholeFrom: wormholeEntry to: wormholeExit [

	self validate: aSize.
	self validateAreNotNegative: wormholeEntry and: wormholeExit.
	self validate: wormholeEntry and: wormholeExit within: aSize.
	self validate: wormholeEntry notEqualTo: wormholeExit.
	self validate: wormholeEntry isLowerThan: wormholeExit
]

{ #category : 'as yet unclassified' }
Board class >> withLength: aLength andWormholeFrom: anEntry to: anExit and: tiles valueIsInParcecs: ifItIsInParcecs [

	self
		validateSize: aLength asWholeParsecs
		andWormholeFrom: anEntry asWholeParsecs
		to: anExit asWholeParsecs.
	^ self new
		  initializeWith: tiles
		  andLength: aLength
		  andWormholeFrom: anEntry
		  to: anExit
		  valueIsInParcecs: ifItIsInParcecs
]

{ #category : 'as yet unclassified' }
Board class >> withSize: aSize andWormholeFrom: wormholeEntry to: wormholeExit [

	^ self
		  withSize: aSize
		  andWormholeFrom: wormholeEntry
		  to: wormholeExit
		  and: ((1 to: aSize + 1) collect: [ :i | Tile with: NoEffect new ])
]

{ #category : 'as yet unclassified' }
Board class >> withSize: aSize andWormholeFrom: wormholeEntry to: wormholeExit and: tiles [

	^ self
		  withSize: aSize
		  andWormholeFrom: wormholeEntry
		  to: wormholeExit
		  and: tiles
		  valueIsInParcecs: true
]

{ #category : 'as yet unclassified' }
Board class >> withSize: aSize andWormholeFrom: wormholeEntry to: wormholeExit and: tiles valueIsInParcecs: ifItIsInParcecs [

	^ self
		  withLength: (Distance inParsecs: aSize)
		  andWormholeFrom: (Distance inParsecs: wormholeEntry)
		  to: (Distance inParsecs: wormholeExit)
		  and: tiles
		  valueIsInParcecs: ifItIsInParcecs
]

{ #category : 'as yet unclassified' }
Board class >> withSizeInLightYears: aSize andWormholeFrom: wormholeEntry to: wormholeExit [

	| tiles |
	tiles := (1 to: (Distance inLightYears: aSize) asWholeParsecs + 1)
		         collect: [ :i | Tile with: NoEffect new ].
	^ self
		  withSizeInLightYears: aSize
		  andWormholeFrom: wormholeEntry
		  to: wormholeExit
		  and: tiles
]

{ #category : 'as yet unclassified' }
Board class >> withSizeInLightYears: aSize andWormholeFrom: wormholeEntry to: wormholeExit and: tiles [

	^ self
		  withLength: (Distance inLightYears: aSize)
		  andWormholeFrom: (Distance inLightYears: wormholeEntry)
		  to: (Distance inLightYears: wormholeExit)
		  and: tiles
		  valueIsInParcecs: false
]

{ #category : 'initialization' }
Board >> applyTileEffectTo: aSpaceship in: aGame [

	| position tile |
	position := aSpaceship getPosition.
	tile := tiles at: (position+1).
	tile applyEffectTo: aSpaceship in: aGame
]

{ #category : 'initialization' }
Board >> checkSize: size [
	isInParcecs ifTrue: [ ^ self sizeInTiles = size ].
	^ self sizeInTiles = (size // 3)
]

{ #category : 'initialization' }
Board >> correctPositionAfterWormholeIfNeeded: aSpaceshipPosition [
	aSpaceshipPosition = self wormholeEntryTile ifTrue: [ ^ self wormholeExitTile ].
	aSpaceshipPosition = self wormholeExitTile ifTrue: [ ^ self wormholeEntryTile ].
	^ aSpaceshipPosition
]

{ #category : 'initialization' }
Board >> correctPositionIf: aSpaceship passTheLine: aSpaceshipPosition withLapLimit: lapLimit [
	| lapsCompleted newPosition |
	lapsCompleted := aSpaceshipPosition // self sizeInTiles.
	newPosition := aSpaceshipPosition \\ self sizeInTiles.
	aSpaceship incrementLapsBy: lapsCompleted.
	aSpaceship getLapsCompleted >= lapLimit ifTrue: [ ^ self sizeInTiles ].
	^ newPosition
]

{ #category : 'initialization' }
Board >> createPositionTable: spaceships [
	^ PositionTable with: spaceships and: self sizeInTiles
]

{ #category : 'initialization' }
Board >> getSize [
	isInParcecs ifTrue: [ ^ self sizeInTiles ].
	^ self sizeInTiles * 3

]

{ #category : 'as yet unclassified' }
Board >> getTiles [
	^ tiles 
]

{ #category : 'initialization' }
Board >> hasWormholeFrom: aWormholeEntry to: aWormholeExit [
	isInParcecs ifTrue: [
		^ self wormholeEntryTile = aWormholeEntry and: [ self wormholeExitTile = aWormholeExit ] ].
	^ self wormholeEntryTile = (aWormholeEntry // 3) and: [ self wormholeExitTile = (aWormholeExit // 3) ]
]

{ #category : 'initialization' }
Board >> initializeWith: aTileCollection andLength: aLength andWormholeFrom: anEntry to: anExit valueIsInParcecs: ifItIsInParcecs [
	length := aLength.
	tiles := aTileCollection.
	wormholeEntry := anEntry.
	wormholeExit := anExit.
	isInParcecs := ifItIsInParcecs
]

{ #category : 'initialization' }
Board >> sizeInTiles [
	^ length asWholeParsecs
]

{ #category : 'initialization' }
Board >> wormholeEntryTile [
	^ wormholeEntry asWholeParsecs
]

{ #category : 'initialization' }
Board >> wormholeExitTile [
	^ wormholeExit asWholeParsecs
]
