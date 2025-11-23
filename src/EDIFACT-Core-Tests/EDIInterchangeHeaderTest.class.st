"
An EDIInterchangeHeaderTest is a test class for testing the behavior of EDIInterchangeHeader
"
Class {
	#name : 'EDIInterchangeHeaderTest',
	#superclass : 'TestCase',
	#category : 'EDIFACT-Core-Tests-Segments',
	#package : 'EDIFACT-Core-Tests',
	#tag : 'Segments'
}

{ #category : 'tests' }
EDIInterchangeHeaderTest >> testTag [

	self assert: EDIInterchangeHeader tag equals: 'UNB'
]
