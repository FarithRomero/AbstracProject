function isString(value as Dynamic) as Boolean
    return value <> invalid and type(value) <> invalid and getInterface(value, "ifString") <> invalid
end function

function isNonEmptyString(value as Dynamic) as Boolean
    return value <> invalid and len(value.trim()) > 0
end function

function isBoolean(value as Dynamic) as Boolean
    return value <> invalid and type(value) <> invalid and getInterface(value, "ifBoolean") <> invalid
end function

function isArray(value as Dynamic) as Boolean
    return value <> invalid and type(value) <> invalid and getInterface(value, "ifArray") <> invalid
end function

function IsNonEmptyArray(value as object) as Boolean
    return value <> invalid and value.count() > 0
end function

function isAssociativeArray(value as Dynamic) as Boolean
    return value <> invalid and type(value) <> invalid and getInterface(value, "ifAssociativeArray") <> invalid
end function

function isInteger(value as Dynamic) as Boolean
    return value <> invalid and type(value) <> invalid and getInterface(value, "ifInt") <> invalid
end function

function isFloat(value as Dynamic) as Boolean
    return value <> invalid and type(value) <> invalid and getInterface(value, "ifFloat") <> invalid
end function

function safeGet(value as dynamic, typeOfData as string, defaultValue = invalid as dynamic) as dynamic
    if typeOfData = "array" and isArray(value) = true
        return value
    else if typeOfData = "assocarray" and isAssociativeArray(value) = true
        return value
    else if typeOfData = "boolean" and isBoolean(value) = true
        return value
    else if typeOfData = "string" and isString(value) = true
        return value
    else if typeOfData = "integer" and isInteger(value) = true
        return value
    else if typeOfData = "float" and isFloat(value) = true
        return value
    end if

    return defaultValue
end function
