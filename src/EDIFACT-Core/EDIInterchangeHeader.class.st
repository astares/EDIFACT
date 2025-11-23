"
A service segment indicating the beginning of the interchange. 
"
Class {
	#name : 'EDIInterchangeHeader',
	#superclass : 'EDISegment',
	#category : 'EDIFACT-Core-Segments',
	#package : 'EDIFACT-Core',
	#tag : 'Segments'
}

{ #category : 'testing' }
EDIInterchangeHeader class >> tag [
	"Return the tag identifying the segment"

	^ 'UNB'
]
