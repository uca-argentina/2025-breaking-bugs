Class {
	#name : 'DistanceTest',
	#superclass : 'TestCase',
	#category : 'IngSoft2-Tests',
	#package : 'IngSoft2-Tests'
}

{ #category : 'tests' }
DistanceTest >> testAddingDistancesInDifferentUnits [
	self
		assert: (Distance inParsecs: 1) + (Distance inLightYears: 2)
		equals: (Distance inLightYears: 5)
		
]

{ #category : 'tests' }
DistanceTest >> testOneParsecEqualsThreeLightYears [
	self
		assert: (Distance inParsecs: 1)
		equals: (Distance inLightYears: 3)
]

{ #category : 'tests' }
DistanceTest >> testSmallerDistanceIsLessThanBiggerOne [
	self assert: (Distance inLightYears: 2) < (Distance inParsecs: 1)
]

{ #category : 'tests' }
DistanceTest >> testSubtractingDistancesInDifferentUnits [
	self
		assert: (Distance inParsecs: 2) - (Distance inLightYears: 2)
		equals: (Distance inLightYears: 4)
]
