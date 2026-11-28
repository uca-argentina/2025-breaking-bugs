Class {
	#name : 'MoonWalkTest',
	#superclass : 'TestCase',
	#category : 'IngSoft2-Tests',
	#package : 'IngSoft2-Tests'
}

{ #category : 'tests' }
MoonWalkTest >> testMoonWalkDoesNotMoveSpaceshipBelowStartWhenInFirstLap [

	| aSpaceship aSpaceship2 aSpaceship3 aGameBuilder finishLine aGame aBoard aTileBuilder aTileCollection |
	aGameBuilder := GameBuilder new.
	aSpaceship := Spaceship new.
	aSpaceship2 := Spaceship new.
	aSpaceship3 := Spaceship new.
	finishLine := 20.
	aTileBuilder := TilesBuilder with: finishLine.
	aTileBuilder with: (MoonWalk for: 6) at: 4.
	aTileCollection := aTileBuilder build.
	aBoard := Board
		          withSize: finishLine
		          andWormholeFrom: 8
		          to: 15
		          and: aTileCollection.
	aGame := aGameBuilder
		         addSpaceship: aSpaceship;
		         addSpaceship: aSpaceship2;
		         addBoard: aBoard;
		         addDice: (SequentialFixedDice onFaces: #( 2 4 ));
		         build.
	aGame playRound.

	self assert: (aGame getPositionOf: aSpaceship) equals: 0.
	self assert: (aGame getPositionOf: aSpaceship2) equals: 4
]

{ #category : 'tests' }
MoonWalkTest >> testMoonWalkWrapsToPreviousLapOnBoardInLightYears [

	| aSpaceship aSpaceship2 aGame aBoard aTileBuilder |
	aSpaceship := Spaceship new.
	aSpaceship2 := Spaceship new.
	aTileBuilder := TilesBuilder forLength: (Distance inLightYears: 60).
	aTileBuilder with: (MoonWalk for: 6) atDistance: (Distance inLightYears: 12).
	aBoard := Board
		          withSizeInLightYears: 60
		          andWormholeFrom: 24
		          to: 45
		          and: aTileBuilder build.
	aGame := GameBuilder new
		         addSpaceship: aSpaceship;
		         addSpaceship: aSpaceship2;
		         addBoard: aBoard;
		         setLapsToWinTo: 2;
		         addDice: (SequentialFixedDice onFaces: #( 25 24 ));
		         build.
	aGame playRound.

	self assert: (aGame getPositionOf: aSpaceship) equals: 19.
	self assert: (aGame getLapsCompletedOf: aSpaceship) equals: 0
]

{ #category : 'tests' }
MoonWalkTest >> testWhenMoonWalkPushesSpaceshipBackPastZeroThenItWrapsToPreviousLap [

	| aSpaceship aSpaceship2 aSpaceship3 aGameBuilder finishLine aGame aBoard aTileBuilder aTileCollection |
	aGameBuilder := GameBuilder new.
	aSpaceship := Spaceship new.
	aSpaceship2 := Spaceship new.
	aSpaceship3 := Spaceship new.
	finishLine := 20.
	aTileBuilder := TilesBuilder with: finishLine.
	aTileBuilder with: (MoonWalk for: 6) at: 4.
	aTileCollection := aTileBuilder build.
	aBoard := Board withSize: finishLine andWormholeFrom: 8 to: 15 and: aTileCollection.
	aGame := aGameBuilder
		         addSpaceship: aSpaceship;
		         addSpaceship: aSpaceship2;
		         addBoard: aBoard;
					setLapsToWinTo: 2;
		         addDice: (SequentialFixedDice onFaces: #( 25 24 ));
		         build.
	aGame playRound.

	self assert: (aGame getPositionOf: aSpaceship) equals: 19.
	self assert: (aGame getPositionOf: aSpaceship2) equals: 4.
	self assert: (aGame getLapsCompletedOf: aSpaceship) equals: 0.
	self assert: (aGame getLapsCompletedOf: aSpaceship2) equals: 1.
	
]

{ #category : 'tests' }
MoonWalkTest >> testWhenSpaceshipLandsOnMoonWalkThenOtherSpaceshipMovesBack [

	| aSpaceship aSpaceship2 aGameBuilder finishLine aGame aBoard aTileBuilder aTileCollection |
	aGameBuilder := GameBuilder new.
	aSpaceship := Spaceship new.
	aSpaceship2 := Spaceship new.
	finishLine := 20.
	aTileBuilder := TilesBuilder with: finishLine.
	aTileBuilder with: (MoonWalk for: 2) at: 6.
	aTileCollection := aTileBuilder build.
	aBoard := Board
		          withSize: finishLine
		          andWormholeFrom: 5
		          to: 15
		          and: aTileCollection.
	aGame := aGameBuilder
		         addSpaceship: aSpaceship;
		         addSpaceship: aSpaceship2;
		         addBoard: aBoard;
		         setLapsToWinTo: 2;
		         addDice: (SequentialFixedDice onFaces: #( 2 9 4 4 ));
		         build.
	aGame playRound.
	aGame playRound.

	self assert: (aGame getPositionOf: aSpaceship) equals: 6.
	self assert: (aGame getPositionOf: aSpaceship2) equals: 11.
]
