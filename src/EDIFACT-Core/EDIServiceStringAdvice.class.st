"
Instances represent the UNA segement in an EDIFACT message
"
Class {
	#name : 'EDIServiceStringAdvice',
	#superclass : 'EDISegment',
	#instVars : [
		'componentSeparator',
		'elementSeparator',
		'decimalMark',
		'releaseIndicator',
		'repetitionSeparator',
		'segmentTerminator'
	],
	#category : 'EDIFACT-Core-Segments',
	#package : 'EDIFACT-Core',
	#tag : 'Segments'
}

{ #category : 'instance creation' }
EDIServiceStringAdvice class >> readFrom: aString [

	|instance reader |
	instance := self new.
	reader := EDIStreamReader on: aString.
	(aString size = (self tag size + 6)) 
		ifFalse: [ ^ nil ].
	(reader next: self tag size equalTo: self tag)
		ifFalse: [ ^ nil ].
	
	^ instance 
			componentSeparator: reader nextChar;	
			elementSeparator: reader nextChar;
			decimalMark: reader nextChar;
			releaseIndicator: reader nextChar;
			repetitionSeparator: reader nextChar;
			segmentTerminator: reader nextChar;
			yourself
	
]

{ #category : 'testing' }
EDIServiceStringAdvice class >> tag [

	^ 'UNA'
]

{ #category : 'accessing' }
EDIServiceStringAdvice >> componentSeparator [

	^ componentSeparator
]

{ #category : 'accessing' }
EDIServiceStringAdvice >> componentSeparator: anObject [

	componentSeparator := anObject
]

{ #category : 'accessing' }
EDIServiceStringAdvice >> decimalMark [

	^ decimalMark
]

{ #category : 'accessing' }
EDIServiceStringAdvice >> decimalMark: anObject [

	decimalMark := anObject
]

{ #category : 'accessing' }
EDIServiceStringAdvice >> elementSeparator [

	^ elementSeparator
]

{ #category : 'accessing' }
EDIServiceStringAdvice >> elementSeparator: anObject [

	elementSeparator := anObject
]

{ #category : 'initialization' }
EDIServiceStringAdvice >> initialize [

	super initialize.
	self 
		componentSeparator: $:;
		elementSeparator: $+;
		decimalMark: $.;
		releaseIndicator: $?;
		repetitionSeparator: $*;
		segmentTerminator: $' 
		
]

{ #category : 'testing' }
EDIServiceStringAdvice >> isFixedLength [ 

	^ true
]

{ #category : 'printing' }
EDIServiceStringAdvice >> printOn: aStream [
    aStream
        nextPutAll: 'UNA';
        nextPut: componentSeparator;
        nextPut: elementSeparator;
        nextPut: decimalMark;
        nextPut: releaseIndicator;
        nextPut: repetitionSeparator;
        nextPut: segmentTerminator.

]

{ #category : 'accessing' }
EDIServiceStringAdvice >> releaseIndicator [

	^ releaseIndicator
]

{ #category : 'accessing' }
EDIServiceStringAdvice >> releaseIndicator: anObject [

	releaseIndicator := anObject
]

{ #category : 'accessing' }
EDIServiceStringAdvice >> repetitionSeparator [

	^ repetitionSeparator
]

{ #category : 'accessing' }
EDIServiceStringAdvice >> repetitionSeparator: anObject [

	repetitionSeparator := anObject
]

{ #category : 'accessing' }
EDIServiceStringAdvice >> segmentTerminator [

	^ segmentTerminator
]

{ #category : 'accessing' }
EDIServiceStringAdvice >> segmentTerminator: anObject [

	segmentTerminator := anObject
]
