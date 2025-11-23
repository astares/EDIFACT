"
Reader for an EDIFACT stream
"
Class {
	#name : 'EDIStreamReader',
	#superclass : 'Object',
	#instVars : [
		'stream'
	],
	#category : 'EDIFACT-Core-Reading',
	#package : 'EDIFACT-Core',
	#tag : 'Reading'
}

{ #category : 'instance creation' }
EDIStreamReader class >> on: aStringOrStream [

	^ (self new)
			onStream: aStringOrStream readStream;
			yourself
]

{ #category : 'testing' }
EDIStreamReader >> next: x equalTo: aString [
	"Return true if the next x digits are equal to the given string"

	^ (stream next: x) = aString
]

{ #category : 'reading' }
EDIStreamReader >> nextChar [ 

	^ stream next 
]

{ #category : 'testing' }
EDIStreamReader >> onStream: aStream [

	stream := aStream
]
