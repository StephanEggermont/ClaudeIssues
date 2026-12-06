
## Installation

```st
Metacello new
	repository: 'github://StephanEggermont/ClaudeIssues:main/src';
	baseline: 'ClaudeIssues';
	load
```

## Load Lepiter

After installing with Metacello, you will be able to execute

```
#BaselineOfClaudeIssues asClass loadLepiter
```
## Download the issues

Using the github cli tool: (took me 5 times to not get a 504 Gateway Timeout, created a 675 MB file on 2026-12-5)

```
gh issue list --repo anthropics/claude-code --state all --limit 299999 --json number,createdAt,closedAt,state,title,labels,comments,body > issues.json
```
And then in GToolkit

```
model := ClIssueModel new.
model root: FileLocator home / 'Documents/issues.json'.
model read.

presentation := CIPresentation new.
presentation model: model.
presentation fill.
```
Inspecting that gives an inspector with a few views. This one shows for each month the number of issues that were closed.
Preceded by the number of open issues in blue. 
<img width="1458" height="1549" alt="Screenshot From 2026-12-06 16-03-55" src="https://github.com/user-attachments/assets/f0e00b65-1cb2-4866-96bf-f12910e8c0f4" />

```
timeColorFor: resolvedGroup
	|nrOfWeeks|
	nrOfWeeks := resolvedGroup label.
	nrOfWeeks = -1 ifTrue: [ ^Color blue ].
	nrOfWeeks <= 4 ifTrue: [ ^Color green ].
	nrOfWeeks <= 12 ifTrue: [ ^Color yellow ].
	nrOfWeeks <= 52 ifTrue: [ ^Color orange ].
	^Color red .
```
