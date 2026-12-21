<#
.SYNOPSIS
    Convert .osts files to readable ts code

.DESCRIPTION
    This script converts all .osts files in the current directory
    to readable typescript code.

    When office scripts are created, they might be created a .json files
    with metadata, to make them more readable the json body is extracted.

.EXAMPLE
    Convert all .osts files

    .\ConvertToOfficeScriptFile.ps1
    
.NOTES
    Written and testet in PowerShell 5.1.
#>

[CmdletBinding(DefaultParameterSetName='ConvertOfficeScript', 
               SupportsShouldProcess=$true)]
param(
    [Parameter(
    ParameterSetName='ConvertOfficeScript',
    Position=0,
    HelpMessage='Path.')]
    [String]$FilePath = $PSScriptRoot
)

if ((Test-Path -Path $FilePath -PathType Container) -eq $true) {
    $FilesToConvert = Get-ChildItem -Path $FilePath -Filter "*.osts"
}
else {
    $FilesToConvert = Get-ChildItem -Path $FilePath
}

$FilesToConvert | ForEach-Object{
    $file = $_

    try {
        $json = Get-Content $_.FullName -Raw | ConvertFrom-Json

        if ($null -ne $json.body) {

            [System.IO.File]::WriteAllText(
                $file,
                $json.body,
                [System.Text.UTF8Encoding]::new($false)
            )

            Write-Host "Converted: $($file.Name)"
        }
    }
    catch {
        Write-Host "Skipped: $($file.Name)"
    }
}