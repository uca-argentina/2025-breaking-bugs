Class {
	#name : 'InstantCard',
	#superclass : 'Card',
	#category : 'IngSoft2-Model',
	#package : 'IngSoft2-Model'
}

{ #category : 'behavior' }
InstantCard >> implementEffect: aPermanentCard by: aSpaceship to: aTargetSpaceship in: aGame [
self subclassResponsibility
]

{ #category : 'behavior' }
InstantCard >> playAsInstantBy: aSpaceship to: aTargetSpaceship on: aPermanentCard in: aGame [
	self implementEffect: aPermanentCard by: aSpaceship to: aTargetSpaceship in: aGame.
	aGame removeActivePermanentCard: aPermanentCard
]

{ #category : 'behavior' }
InstantCard >> redoAsInstantBy: aSpaceship to: aTargetSpaceship in: aGame [
	self implementEffect: NoEffectCard new by: aSpaceship to: aTargetSpaceship in: aGame

]
