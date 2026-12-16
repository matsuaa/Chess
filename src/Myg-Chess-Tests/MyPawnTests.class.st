Class {
	#name : 'MyPawnTests',
	#superclass : 'TestCase',
	#category : 'Myg-Chess-Tests',
	#package : 'Myg-Chess-Tests'
}

{ #category : 'tests' }
MyPawnTests >> testBlocked [

	| pawn board |
	board := MyChessBoard empty.
	board at: 'e2' put: (pawn := MyPawn white).
	board at: 'e3' put: MyPawn black.
	self assert: pawn targetSquares isEmpty
]

{ #category : 'tests' }
MyPawnTests >> testDoubleStep [

	| pawn board squares |
	board := MyChessBoard empty.
	board at: 'e2' put: (pawn := MyPawn white).
	squares := pawn targetSquares.
	
	self assert: (squares includes: (board at: 'e3')).
	self assert: (squares includes: (board at: 'e4'))
]
