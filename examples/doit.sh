#!/bin/bash

set -e

xsltproc --stringparam type "hpp" t.xsl sample.xml >NameValuePair.hpp

xsltproc --stringparam type "cpp" t.xsl sample.xml >NameValuePair.cpp

gcc -c NameValuePair.cpp

