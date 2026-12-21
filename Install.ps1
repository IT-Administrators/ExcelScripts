<#
.SYNOPSIS
    Copy all office scripts to correct location

.DESCRIPTION
    This script copies all office scripts to the correct location:

    $env:OneDriveCommercial\Documents\Office Scripts

.EXAMPLE
    Copy all .osts files to correct location.

    .\Install.ps1
    
.NOTES
    Written and testet in PowerShell 5.1.
#>

# Destination path the scripts will be copied into.
$DestinationPath = Join-Path -Path $env:OneDriveCommercial -ChildPath "Documents\Office Scripts"
# Get all excel scripts
$Items = Get-ChildItem -Path $PSScriptRoot -Filter "*.osts"
$Items | ForEach-Object{
    # Copy each script to the specified folder.
    Copy-Item -Path $_.FullName -Destination $DestinationPath -Force
}