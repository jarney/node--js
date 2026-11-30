#include "List.hpp"
#include <string>

int main(int argc, char **argv)
{
    List<std::string> list;

    OptionalRef<const std::string> val = list.get(0);

    if (val.hasValue()) {
    }
    const std::string & rval = val.get();
    
    return 0;
}
