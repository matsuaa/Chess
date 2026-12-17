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
MyPawnTests >> testCapture [

	| pawn board squares |
	board := MyChessBoard empty.
	board at:'e2' put: (pawn := MyPawn white).
	board at: 'd3' put: MyPawn black.
	squares := pawn targetSquares.
	self assert: (squares includes: (board at: 'd3'))
]

{ #category : 'tests' }
MyPawnTests >> testDoubleStep [

	| pawn board squares|
	board := MyChessBoard empty.
	board at: 'e2' put: (pawn := MyPawn white).
	squares := pawn targetSquares.
	
	self assert: (squares includes: (board at: 'e3')).
	self assert: (squares includes: (board at: 'e4'))
]

{ #category : 'tests' }
MyPawnTests >> testNoCaptureSameColor [

	| pawn board squares |
	board := MyChessBoard empty.
	board at: 'e2' put: (pawn := MyPawn white).
	board at: 'd3' put: MyPawn white.
	squares := pawn targetSquares.
	self deny: (squares includes: (board at: 'd3'))
]
