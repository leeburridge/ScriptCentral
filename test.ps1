<#
.SYNOPSIS
    Change all Ethernet connections to non-metered

.DESCRIPTION
    A detailed description of the script or function.

.PARAMETER
    A description of each parameter that the script or function takes.

.EXAMPLE
    An example of how to use the script or function.

.NOTES
    Additional information about the script or function.

    * The transcript log file is stored in the Intune Management Extension log file folder.
    * This allows using the Collect Diagnostics option in Intune be able to download the log file.

.LINK
    Any links to related scripts or other resources.

.AUTHOR
    Your name or the name of the person who wrote the script.

.DATE
    The date the script was written or last updated.
#>

# Complete the $scriptname and $scriptver variables below - these will be used to populate the filename of the log
$scriptname = "Remediate-MeteredEthernet"
$scriptver = "1.0"

Start-Transcript -Path C:\ProgramData\Microsoft\IntuneManagementExtension\Logs\$scriptname-$scriptver.log

try {
    # Get all network connections
    $connections = Get-NetConnectionProfile

    # Loop through each connection
    foreach ($connection in $connections) {
        # Check if the connection is Ethernet
        if ($connection.InterfaceAlias -like "*Ethernet*") {
            # Check if the connection is metered
            if ($connection.MeteredNetwork -eq "True") {
    # Change the Ethernet connection to not use a metered connection
                Set-NetConnectionProfile -InterfaceAlias "Ethernet" -MeteredNetwork $false
                Write-Output "The Ethernet connection is now set to not use a metered connection."
            } else {
                Write-Warning "The $($connection.Name) connection is not set to metered."
            }
        }
    }

    Exit 0
}
catch {
    write-output "Script Failed"
    Exit 1
}

Stop-Transcript 

