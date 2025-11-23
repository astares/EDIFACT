"
An abstract for EDI Segments
"
Class {
	#name : 'EDISegment',
	#superclass : 'Object',
	#category : 'EDIFACT-Core-Segments',
	#package : 'EDIFACT-Core',
	#tag : 'Segments'
}

{ #category : 'testing' }
EDISegment class >> isAbstract [

	^ self == EDISegment
]

{ #category : 'testing' }
EDISegment class >> tag [
	"Return the tag identifying the segment"

	^ self subclassResponsibility 
]

{ #category : 'testing' }
EDISegment >> isFixedLength [ 

	^ false
]

{ #category : 'accessing' }
EDISegment >> tag [
	"Return the tag representing the receiver"

	^ self class tag
	
]
