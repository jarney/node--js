#!/bin/sh

if [ $# -ne 5 ] ; then
    echo "Usage: generate-schema.sh schema-directory xsd-dir c-include-dir c-source-dir"
    exit 1
fi
set -e
    
SCHEMA_DIRECTORY=$1
STYLESHEET_DIRECTORY=$2
XSD_DIRECTORY=$3
C_INCLUDE_DIRECTORY=$4
C_SOURCE_DIRECTORY=$5

SCHEMA_OBJECTS="
    DataType
    DataTypeList
    MetadataWithNamespace
    MetadataWithoutNamespace
    NameValuePair
    NameValuePairList
    NodeModule
    Package
    Scope
    Import
    ImportList
    Metadata
    NodeType
    NodeTypeList
    Graph
    GraphList
    Node
    NodeList
    Edge
    EdgeList
    Port
    PortList
    GraphArgument
    GraphArgumentList
    GraphResult
    GraphResultList
"

# Generate C++ header and class files.
mkdir -p ${C_INCLUDE_DIRECTORY}
mkdir -p ${C_SOURCE_DIRECTORY}
mkdir -p ${XSD_DIRECTORY}
cp ${SCHEMA_DIRECTORY}/org.ensor.nodejs.xsd ${XSD_DIRECTORY}
for schema_object in ${SCHEMA_OBJECTS} ; do
    echo ${C_INCLUDE_DIRECTORY}/${schema_object}.hpp

    xsltproc ${STYLESHEET_DIRECTORY}/generate-xsd.xsl \
	     ${SCHEMA_DIRECTORY}/${schema_object}.nodejs-schema \
	     | sed 's/xmlns__node/xmlns:node/g' >${XSD_DIRECTORY}/${schema_object}.xsd

    xsltproc --stringparam type "hpp" ${STYLESHEET_DIRECTORY}/generate-code.xsl \
	     ${SCHEMA_DIRECTORY}/${schema_object}.nodejs-schema \
	     >${C_INCLUDE_DIRECTORY}/${schema_object}.hpp
    
    xsltproc --stringparam type "cpp" ${STYLESHEET_DIRECTORY}/generate-code.xsl \
	     ${SCHEMA_DIRECTORY}/${schema_object}.nodejs-schema \
	     >${C_SOURCE_DIRECTORY}/${schema_object}.cpp
done

# TODO: Use schema to generate Python files.

# TODO: Use schema to generate Javascript/Typescript files for browser-version.

# Use validator to validate that the schema works to validate documents.
#../build/examples/validator xsd/org.ensor.nodejs.xsd ../test-data/xml/Serializer/org.ensor.nodejs.core.xml
#../build/examples/validator xsd/org.ensor.nodejs.xsd ../test-data/xml/Serializer/org.ensor.nodejs.openscad.xml

