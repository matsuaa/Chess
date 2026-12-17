Class {
	#name : 'MyChessSquareTests',
	#superclass : 'TestCase',
	#category : 'Myg-Chess-Tests',
	#package : 'Myg-Chess-Tests'
}

{ #category : 'tests' }
MyChessSquareTests >> testHasEnemy [

	| board pawn |
	board := MyChessBoard empty.
	board at: 'e4' put: MyPawn black.
	pawn := MyPawn white.
	self assert: ((board at: 'e4') hasEnemyOf: pawn)
]

{ #category : 'tests' }
MyChessSquareTests >> testIsEmpty [

	| board |
	board := MyChessBoard empty.
	self assert: (board at: 'e4') isEmpty.
	board at: 'e4' put: MyPawn white.
	self deny: (board at: 'e4') isEmpty
]
