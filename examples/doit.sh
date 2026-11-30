#!/bin/bash

set -e

xsltproc --stringparam type "hpp" t.xsl sample.xml >NameValuePair.hpp

xsltproc --stringparam type "cpp" t.xsl sample.xml >NameValuePair.cpp

xsltproc --stringparam type "python" t.xsl sample.xml >NameValuePair.py

gcc -c NameValuePair.cpp

