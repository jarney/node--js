#pragma once

#include <vector>
#include <optional>

template <typename T> class OptionalRef {
public:
    OptionalRef()
	: mOptional()
	{}
    OptionalRef(T &value)
	: mOptional(&value)
	{}
    T & get() const {
	return *mOptional.value();
    }
    bool hasValue() {
	return mOptional.has_value();
    }
private:
    std::optional<T*> mOptional;
};

template<typename T> class List {
public:
    List() = default;
    ~List() = default;
    List(const List & ) = default;

    OptionalRef<const T> get(int index) const {
	if (index < 0 || index >= mList.size()) {
	    return OptionalRef<const T>();
	}
	return mList.at(index);
    }
    size_t length() {
	return mList.size();
    }
    void append(T & value) {
	mList.push_back(value);
    }
    
private:
    std::vector<T> mList;
};
