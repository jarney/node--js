#pragma once

#include <optional>
#include <map>

template<typename K, typename V> class Map {
public:
    Map() = default;
    ~Map() = default;
    Map(const Map & other) = default;

    bool contains(const K & key) const {
	const auto & it = mMap.find(key);
	if (it == mMap.end()) {
	    return false;
	}
	return true;
    }
    std::optional<V> get(const K & key) const {
	const auto & it = mMap.find(key);
	if (it == mMap.end()) {
	    return std::optional<V>();
	}
	return std::optional(it->second);
    }
    void put(const K & key, const V & value) {
	mMap.insert(std::pair(key, value));
    }
protected:
    std::map<K, V> mMap;
private:
};

#include <string>


class MyMap : public Map<std::string, std::string> {
public:
    void put(const std::string & key, const std::string & value) {
	mMap.insert(std::pair(key, value));
	mIndexByX.insert(std::pair(value.getX(), value));
    }
};

