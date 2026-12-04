function Select-PCPropertyValue {
    <#
    .SYNOPSIS
        Reads a property from each object that has it, safely under strict mode.

    .DESCRIPTION
        The module runs under Set-StrictMode -Version Latest, where reading a
        property through $null, or one an object does not have, is a
        terminating error. Get-NetIPConfiguration leaves IPv6Address,
        IPv4DefaultGateway and similar unset on adapters that have none, so
        $config.IPv6Address.IPAddress threw "The property 'IPAddress' cannot be
        found on this object" and took the whole adapter list with it.

        Null input, null items, items without the property and null values all
        yield nothing. Collection values are unrolled, as member enumeration
        would.

    .EXAMPLE
        Select-PCPropertyValue (Select-PCPropertyValue $config 'IPv4Address') 'IPAddress'
    #>
    [CmdletBinding()]
    param(
        [Parameter(Position = 0)]
        [AllowNull()]
        [object]$InputObject,

        [Parameter(Mandatory, Position = 1)]
        [string]$Name
    )

    foreach ($item in @($InputObject)) {
        if ($null -eq $item) { continue }

        $property = $item.PSObject.Properties[$Name]
        if ($property -and $null -ne $property.Value) {
            $property.Value
        }
    }
}
