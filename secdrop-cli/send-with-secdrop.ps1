$scriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path

& "$scriptDir\secdrop.sh" $args