#!/usr/bin/env pwsh
Param (
	[ValidateSet("animal","career","celebrity","dev","explicit","fashion","food","history","money","movie","music","political","religion","science","sport","travel")]
	[string]$category
)
Function Get-Joke($category) {
	$url = "https://api.chucknorris.io/jokes/random?category=$category"
	[int]$StatusCode 
	$requestjoke = Invoke-RestMethod $url -Method Get -StatusCodeVariable 'StatusCode'
	if ($StatusCode = "200"){
		return $requestjoke.value
		
	}		
}

Function MainRun-Program ($category) {
	$joke = Get-Joke -category $category
	Write-Host $joke
}
MainRun-Program($category)

