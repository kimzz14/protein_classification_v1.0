############################################################################################
threadN=$1
queryDir=$3
queryID=$2
############################################################################################

if [ -z ${threadN} ]; then
    echo "threadN is empty."
    exit 1
fi

if [ -z ${queryDir} ]; then
    echo "queryDir is empty."
    exit 1
fi

if [ -z ${queryID} ]; then
    echo "queryID is empty."
    exit 1
fi

diamond blastp \
    --threads ${threadN} \
    --db db/diamond \
    --query ${queryDir}/${queryID}.fa \
    --out result/${queryID}.diamond \
    --query-cover 90 \
    --subject-cover 90 \
    -e 1e-10 \
    1> result/${queryID}.diamond.log \
    1> result/${queryID}.diamond.err
