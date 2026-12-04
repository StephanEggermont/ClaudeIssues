Class {
	#name : 'CIPresentation',
	#superclass : 'Object',
	#instVars : [
		'model',
		'times',
		'openByMonth'
	],
	#category : 'ClaudeIssues-Model',
	#package : 'ClaudeIssues',
	#tag : 'Model'
}

{ #category : 'as yet unclassified' }
CIPresentation >> addIssue: issue [ 
	|month group resolution resolutionGroup|
	month := issue creationYearMonth.
	group := times at: month ifAbsentPut: [CILabeledIssueGroup new label: month].
	resolution := issue resolutionTimeWeeks.
	resolutionGroup := group issueGroups at: resolution ifAbsentPut: (CILabeledIssueGroupLeaf new label: resolution).
	resolutionGroup issueGroups add: issue.
	issue calculateInactiveClosed.
]

{ #category : 'as yet unclassified' }
CIPresentation >> addOpenIssue: issue [ 
	| month group resolution resolutionGroup |
	month := issue closedYearMonth.
	group := openByMonth at: month ifAbsentPut: [CILabeledIssueGroup new label: month].
	resolution := issue resolutionTimeWeeks.
	resolutionGroup := group issueGroups at: resolution ifAbsentPut: (CILabeledIssueGroupLeaf new label: resolution).
	resolutionGroup issueGroups add: issue.
]

{ #category : 'as yet unclassified' }
CIPresentation >> fill [
	self model issues do: [:issue |
		self addIssue: issue.
		self addOpenIssue: issue].
	times do: [:lig | |sorted|
		sorted := lig issueGroups associations sorted: [:a :b | a key < b key].
		lig issueGroups: OrderedDictionary new.
		sorted do: [:gr |
			lig issueGroups  at: gr key put: gr value]].
	openByMonth do: [:lig | |sorted|
		sorted := lig issueGroups associations sorted: [:a :b | a key < b key].
		lig issueGroups: OrderedDictionary new.
		sorted do: [:gr |
			lig issueGroups  at: gr key put: gr value]]
]

{ #category : 'as yet unclassified' }
CIPresentation >> gtActiveOpenTimeOn: aView [
	<gtView>
	^ aView mondrian
		title: 'Active Open Time';
		priority: 90;
		painting: [ :aMondrian | 
			aMondrian nodes
				stencil: [ :month | 
					GtMondrianUMLClassElement withDefaultContainer
						label: month label;
						border: (BlBorder paint: (Color black alpha: 0.5) width: 1) ];
				with: self openByMonth;
				forEach: [ :month | 
					aMondrian nodes
						stencil: [ :resolvedGroup | 
							BlElement new
		      				height: (resolvedGroup issueGroups size - resolvedGroup inactiveClosed) sqrt;
		      				width: (resolvedGroup issueGroups size - resolvedGroup inactiveClosed) sqrt;
								margin: (BlInsets all: 1);
								background: (self timeColorFor: resolvedGroup) ];
						with: month issueGroups.
					aMondrian layout grid ].
			aMondrian layout grid.
			aMondrian ]
]

{ #category : 'as yet unclassified' }
CIPresentation >> gtInactiveTimeOn: aView [
	<gtView>
	^ aView mondrian
		title: 'Inactive ResolvedTime';
		priority: 70;
		painting: [ :aMondrian | 
			aMondrian nodes
			stencil: [ :month | 
				GtMondrianUMLClassElement withDefaultContainer 
					label: (month label);
					border: (BlBorder 
						paint: (Color black alpha: 0.5) width: 1)];
		      with: self times;
		      forEach: [ :month |
		      	aMondrian nodes
		      		stencil: [ :resolvedGroup |
		      			BlElement new
		      				height: (resolvedGroup inactiveClosed) sqrt;
		      				width: (resolvedGroup inactiveClosed) sqrt;
		      				margin: (BlInsets all: 1);
		      				background: (self timeColorFor:  resolvedGroup )];
		      		with: (month issueGroups) .
		      		aMondrian layout grid].
		aMondrian layout grid.
		aMondrian]
]

{ #category : 'as yet unclassified' }
CIPresentation >> gtOpenTimeOn: aView [
	<gtView>
	^ aView mondrian
		title: 'OpenTime';
		priority: 80;
		painting: [ :aMondrian | 
			aMondrian nodes
				stencil: [ :month | 
					GtMondrianUMLClassElement withDefaultContainer
						label: month label;
						border: (BlBorder paint: (Color black alpha: 0.5) width: 1) ];
				with: self openByMonth;
				forEach: [ :month | 
					aMondrian nodes
						stencil: [ :resolvedGroup | 
							BlElement new
								height: resolvedGroup issueGroups size sqrt;
								width: resolvedGroup issueGroups size sqrt;
								margin: (BlInsets all: 1);
								background: (self timeColorFor: resolvedGroup) ];
						with: month issueGroups.
					aMondrian layout grid ].
			aMondrian layout grid.
			aMondrian ]
]

{ #category : 'as yet unclassified' }
CIPresentation >> gtResolveTimeOn: aView [
	<gtView>
	^ aView mondrian
		title: 'ResolveTime';
		priority: 50;
		painting: [ :aMondrian | 
			aMondrian nodes
				stencil: [ :month | 
					GtMondrianUMLClassElement withDefaultContainer
						label: month label;
						border: (BlBorder paint: (Color black alpha: 0.5) width: 1) ];
				with: self times;
				forEach: [ :month | 
					aMondrian nodes
						stencil: [ :resolvedGroup | 
							BlElement new
								height: resolvedGroup issueGroups size sqrt;
								width: resolvedGroup issueGroups size sqrt;
								margin: (BlInsets all: 1);
								background: (self timeColorFor: resolvedGroup) ];
						with: month issueGroups.
					aMondrian layout grid ].
			aMondrian layout grid.
			aMondrian ]
]

{ #category : 'as yet unclassified' }
CIPresentation >> gtResolvedActiveTimeOn: aView [
	<gtView>
	^ aView mondrian
		title: 'Active ResolvedTime';
		priority: 60;
		painting: [ :aMondrian | 
			aMondrian nodes
			stencil: [ :month | 
				GtMondrianUMLClassElement withDefaultContainer 
					label: (month label);
					border: (BlBorder 
						paint: (Color black alpha: 0.5) width: 1)];
		      with: self times;
		      forEach: [ :month |
		      	aMondrian nodes
		      		stencil: [ :resolvedGroup |
		      			BlElement new
		      				height: (resolvedGroup issueGroups size - resolvedGroup inactiveClosed) sqrt;
		      				width: (resolvedGroup issueGroups size - resolvedGroup inactiveClosed) sqrt;
		      				margin: (BlInsets all: 1);
		      				background: (self timeColorFor:  resolvedGroup )];
		      		with: (month issueGroups) .
		      		aMondrian layout grid].
		aMondrian layout grid.
		aMondrian]
]

{ #category : 'as yet unclassified' }
CIPresentation >> initialize [
	times := OrderedDictionary new.
	openByMonth := OrderedDictionary new.
]

{ #category : 'accessing' }
CIPresentation >> model [
	^ model
]

{ #category : 'accessing' }
CIPresentation >> model: anObject [
	model := anObject
]

{ #category : 'accessing' }
CIPresentation >> openByMonth [
	^ openByMonth
]

{ #category : 'accessing' }
CIPresentation >> openByMonth: anObject [
	openByMonth := anObject
]

{ #category : 'as yet unclassified' }
CIPresentation >> timeColorFor: resolvedGroup [
	|nrOfWeeks|
	nrOfWeeks := resolvedGroup label.
	nrOfWeeks = -1 ifTrue: [ ^Color blue ].
	nrOfWeeks <= 4 ifTrue: [ ^Color green ].
	nrOfWeeks <= 12 ifTrue: [ ^Color yellow ].
	nrOfWeeks <= 52 ifTrue: [ ^Color orange ].
	^Color red .
]

{ #category : 'accessing' }
CIPresentation >> times [
	^ times
]

{ #category : 'accessing' }
CIPresentation >> times: anObject [
	times := anObject
]
