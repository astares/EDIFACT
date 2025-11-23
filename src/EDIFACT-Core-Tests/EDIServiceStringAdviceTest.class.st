"
An EDIServiceStringAdviceTest is a test class for testing the behavior of EDIServiceStringAdvice
"
Class {
	#name : 'EDIServiceStringAdviceTest',
	#superclass : 'TestCase',
	#category : 'EDIFACT-Core-Tests-Segments',
	#package : 'EDIFACT-Core-Tests',
	#tag : 'Segments'
}

{ #category : 'tests' }
EDIServiceStringAdviceTest >> testIsFixedLength [

	self assert: EDIServiceStringAdvice new isFixedLength 
]

{ #category : 'tests' }
EDIServiceStringAdviceTest >> testPrintString [

	self assert: EDIServiceStringAdvice new printString equals: 'UNA:+.?*'''
]

{ #category : 'tests' }
EDIServiceStringAdviceTest >> testReading [

	| instance |
	instance := EDIServiceStringAdvice readFrom: 'UNA123456'.
	self 
		assert: instance componentSeparator equals: $1;
		assert: instance elementSeparator equals: $2;
		assert: instance decimalMark equals: $3;
		assert: instance releaseIndicator equals: $4;
		assert: instance repetitionSeparator equals: $5;		
		assert: instance segmentTerminator equals: $6
]

{ #category : 'tests' }
EDIServiceStringAdviceTest >> testReadingDefault [

	| instance |
	instance := EDIServiceStringAdvice readFrom: 'UNA:+.?*'''.
	self 
		assert: instance componentSeparator equals: $:;
		assert: instance elementSeparator equals: $+;
		assert: instance decimalMark equals: $.;
		assert: instance releaseIndicator equals: $?;
		assert: instance repetitionSeparator equals: $*;		
		assert: instance segmentTerminator equals: $'
]

{ #category : 'tests' }
EDIServiceStringAdviceTest >> testTag [

	self assert: EDIServiceStringAdvice tag equals: 'UNA'
]

{ #category : 'tests' }
EDIServiceStringAdviceTest >> testTagOnInstanceSide [

	self assert: EDIServiceStringAdvice new tag equals: 'UNA'
]
