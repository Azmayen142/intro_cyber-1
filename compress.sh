#!/bin/bash

# This script takes a file and a compression type as input.
# The compression type must be GZIP, XZ, BZIP2, ZIP, or TAR.
# It computes an MD5 hash of the file, then compresses the file using the requested
# compression type.

FILE=$1
ARCHIVE=$FILE.tar
ZIP=$FILE.zip
HASH=$FILE.md5
COMPRESSION=$2

if [[ ! -f $FILE ]]; then
    echo "ERROR: file does not exist: $FILE"
    exit 1
fi

# TODO: COMPUTE THE MD5SUM HASH OF $FILE and store the output in $HASH


if [[ "$COMPRESSION" == GZIP ]]; then
    # TODO: COMPRESS $FILE USING GZIP
    echo "compressing with gzip"
    gzip $FILE
elif [[ "$COMPRESSION" == XZ ]]; then
    # TODO: COMPRESS $FILE USING XZ
    echo "compressing with xz"

elif [[ "$COMPRESSION" == BZIP2 ]]; then
    # TODO: COMPRESS $FILE USING BZIP2
    echo "compressing with bzip2"

elif [[ "$COMPRESSION" == ZIP ]]; then
    # TODO: COMPRESS $FILE to $ZIP USING ZIP
    echo "compressing with zip"

elif [[ "$COMPRESSION" == TAR ]]; then
    # TODO: COMPRESS $FILE to $ARCHIVE USING TAR
    echo "compressing with tar"

else
    echo "ERROR: invalid compression format: $COMPRESSION"
    exit 1
fi
#!/bin/bash

# This script
takes a file and a
compression type
as input.
# The
compression type
must be GZIP,
XZ, BZIP2, ZIP,
or TAR.
# It computes an
MD5 hash of the
file, then
compresses the
file using the
requested
# compression
type.

FILE=$1
ARCHIVE=$FILE
.tar
ZIP=$FILE.zip
HASH=$FILE.md
5
COMPRESSION
=$2

if [[ ! -f $FILE ]];
then
echo "ERROR:
file does not
exist: $FILE"
exit 1
fi

# Compute the
MD5 hash of the
file and store it in
HASH
echo "Computing
MD5 hash..."
md5sum "$FILE"
> "$HASH"

if
[[ "$COMPRESSI
ON" == GZIP ]];
then
# Compress
the file using gzip
echo
"compressing
with gzip"
gzip "$FILE"

elif
[[ "$COMPRESSI
ON" == XZ ]];
then
# Compress
the file using xz
echo
"compressing
with xz"
xz "$FILE"

elif
[[ "$COMPRESSI
ON" == BZIP2 ]];
then
# Compress
the file using
bzip2
echo
"compressing
with bzip2"
bzip2 "$FILE"

elif
[[ "$COMPRESSI
ON" == ZIP ]];
then
# Compress
the file using zip
echo
"compressing
with zip"
zip "$ZIP"
"$FILE"

elif
[[ "$COMPRESSI
ON" == TAR ]];
then
# Compress
the file using tar
echo
"compressing
with tar"
tar -cf
"$ARCHIVE"
"$FILE"

else
echo "ERROR:
invalid
compression
format:
$COMPRESSIO
N"
exit 1
fi

echo
"Compression
complete!"

