Class {
	#name : 'Card',
	#superclass : 'Object',
	#instVars : [
		'id'
	],
	#category : 'IngSoft2-Model',
	#package : 'IngSoft2-Model'
}

{ #category : 'adding' }
Card >> addToActiveCardsOf: aGame [
]

{ #category : 'comparing' }
Card >> compareID: anId [ 

	self subclassResponsibility
]

{ #category : 'adding' }
Card >> playAsInstantBy: aSpaceship to: aTargetSpaceship on: aPermanentCard in: aGame [
]

{ #category : 'adding' }
Card >> redoAsInstantBy: aSpaceship to: aTargetSpaceship in: aGame [
	Error signal: 'The way the redo card was implemented is not correct'
]

{ #category : 'adding' }
Card >> redoAsPermanentBy: aSpaceship on: aTargetSpaceship in: aGame [
	Error signal: 'The way the redo card was implemented is not correct'
]
