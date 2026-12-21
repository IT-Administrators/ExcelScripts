# Destination path the scripts will be copied into.
$DestinationPath = Join-Path -Path $env:OneDriveCommercial -ChildPath "Documents\Office Scripts"
# Get all excel scripts
$Items = Get-ChildItem -Path $PSScriptRoot | Where-Object{$_.Extension -like "*osts"}
$Items | ForEach-Object{
    # Copy each script to the specified folder.
    Copy-Item -Path $_.FullName -Destination $DestinationPath
}