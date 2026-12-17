Class {
	#name : 'MyPawn',
	#superclass : 'MyPiece',
	#category : 'Myg-Chess-Core',
	#package : 'Myg-Chess-Core'
}

{ #category : 'accessing' }
MyPawn >> captures [

	| front squares |
	front := self isWhite
		         ifTrue: [ square up ]
		         ifFalse: [ square down ].
	front ifNil: [ ^ {  } ].
	squares := { front left. front right }.
	^ squares select: [ :s |
		  s notNil and: [ s hasPiece and: [ s contents color ~= color ] ] ]
]

{ #category : 'accessing' }
MyPawn >> forward [

	| front twoAhead |
	front := self isWhite
		         ifTrue: [ square up ]
		         ifFalse: [ square down ].
	(front notNil and: [ front hasPiece not ]) ifFalse: [ ^ {  } ].
	self isOnStartingRank ifFalse: [ ^ { front } ].

	twoAhead := self isWhite
		            ifTrue: [ front up ]
		            ifFalse: [ front down ].
		
	(twoAhead notNil and: [ twoAhead hasPiece not ]) ifFalse: [ ^ { front } ].
	^ { front. twoAhead }
]

{ #category : 'accessing' }
MyPawn >> id [

	^ 'P'
]

{ #category : 'testing' }
MyPawn >> isOnStartingRank [
	"est vrai si le pion est sur la deuxieme rangee de son camp"

	| behind |
	
	behind := self isWhite ifTrue: [ square down ] ifFalse: [ square up ].
	behind ifNil: [ ^ false ].
	
	^ (self isWhite ifTrue: [ behind down ] ifFalse: [ behind up ]) isNil
]

{ #category : 'rendering' }
MyPawn >> renderPieceOn: aSquare [ 
	
	^ aSquare renderPawn: self
]

{ #category : 'rendering' }
MyPawn >> targetSquaresLegal: aBoolean [

	^ self forward , self captures
]
