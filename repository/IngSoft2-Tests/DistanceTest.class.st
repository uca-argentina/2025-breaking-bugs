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
DistanceTest >> testComparesDistancesInDifferentUnits [
	self assert: (Distance inParsecs: 1) <= (Distance inLightYears: 3).
	self assert: (Distance inParsecs: 2) > (Distance inLightYears: 3).
	self deny: (Distance inLightYears: 3) > (Distance inParsecs: 1)
]

{ #category : 'tests' }
DistanceTest >> testConvertsLightYearsToParsecs [
	self assert: (Distance inLightYears: 12) asParsecs equals: 4
]

{ #category : 'tests' }
DistanceTest >> testConvertsToWholeParsecs [
	self assert: (Distance inLightYears: 14) asWholeParsecs equals: 4
]

{ #category : 'tests' }
DistanceTest >> testOneParsecEqualsThreeLightYears [
	self
		assert: (Distance inParsecs: 1)
		equals: (Distance inLightYears: 3)
]

{ #category : 'tests' }
DistanceTest >> testParsecsAndLightYearsAreEquivalent [
	self assert: (Distance inParsecs: 4) equals: (Distance inLightYears: 12)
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
