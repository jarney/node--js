#include "NameValuePair.hpp"

NameValuePair::ErrnoType::ErrnoType(int pValue)
    : mValue(pValue)
    {}

std::optional<NameValuePair::ErrnoType> 
NameValuePair::ErrnoType::fromString(std::string pString)
{
    static const std::map<std::string, int> v ={
        {"NONE", 0},
        {"SOME", 1},
        {"AMBIGUOUS", 3}
    };
    const auto it = v.find(pString);
    if (it == v.end()) return std::optional<ErrnoType>();
    return ErrnoType(it->second);
}

std::string 
NameValuePair::ErrnoType::toString(NameValuePair::ErrnoType pValue)
{
    static const std::map<int, std::string> v ={
        {0, "NONE"},
        {1, "SOME"},
        {3, "AMBIGUOUS"}
    };
    const auto it = v.find(pValue.mValue);
    if (it == v.end()) return std::string("");
    return it->second;
}

const int & 
NameValuePair::getKey(void) const
{
    return mKey;
}

int & 
NameValuePair::getKey(void)
{
    return mKey;
}

void
NameValuePair::setKey(const int & pKey)
{
    mKey = pKey;
}

const std::string & 
NameValuePair::getValue(void) const
{
    return mValue;
}

std::string & 
NameValuePair::getValue(void)
{
    return mValue;
}

void
NameValuePair::setValue(const std::string & pValue)
{
    mValue = pValue;
}

const NameValuePair::ErrnoType & 
NameValuePair::getErrno(void) const
{
    return mErrno;
}

NameValuePair::ErrnoType & 
NameValuePair::getErrno(void)
{
    return mErrno;
}

void
NameValuePair::setErrno(const ErrnoType & pErrno)
{
    mErrno = pErrno;
}

const List<NameValuePair> & 
DataMap::getMap(void) const
{
    return mMap;
}

List<NameValuePair> & 
DataMap::getMap(void)
{
    return mMap;
}

void
DataMap::setMap(const List<NameValuePair> & pMap)
{
    mMap = pMap;
}

