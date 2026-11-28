Class {
	#name : 'RedoCard',
	#superclass : 'InstantCard',
	#category : 'IngSoft2-Model',
	#package : 'IngSoft2-Model'
}

{ #category : 'comparing' }
RedoCard >> = anotherCard [

^ (anotherCard compareID: id).
]

{ #category : 'behavior' }
RedoCard >> checkIfEffectCanBeApplyToTarget: aTargetSpaceship [
]

{ #category : 'comparing' }
RedoCard >> compareID: anId [ 
	^ id = anId.
]

{ #category : 'behavior' }
RedoCard >> implementEfectBy: aSpaceship on: aTargetSpaceship in: aGame [
	aGame lastCardThrown deepCopy
		redoAsPermanentBy: aSpaceship
		on: aTargetSpaceship
		in: aGame
]

{ #category : 'behavior' }
RedoCard >> implementEffect: aPermanentCard by: aSpaceship to: aTargetSpaceship in: aGame [
	aGame lastCardThrown deepCopy
		redoAsInstantBy: aSpaceship
		to: aTargetSpaceship
		in: aGame
]

{ #category : 'initialization' }
RedoCard >> initialize [
	id := 'RedoCard-' , (0 to: 9999) atRandom asString.
]
