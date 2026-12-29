# Standard-library packages whose tests run under WASI, as in wazero's
# internal/integration_test/stdlibs.

# shellcheck disable=SC2034 # read by build.sh and run.sh
GO_PACKAGES="archive/tar bufio bytes context encoding/ascii85 encoding/asn1
encoding/base32 encoding/base64 encoding/binary encoding/csv encoding/gob
encoding/hex encoding/json encoding/pem encoding/xml errors expvar flag fmt
hash hash/adler32 hash/crc32 hash/crc64 hash/fnv hash/maphash io io/fs
io/ioutil log log/syslog maps math math/big math/bits math/cmplx math/rand
mime mime/multipart mime/quotedprintable os os/exec os/signal os/user path
reflect regexp regexp/syntax runtime runtime/internal/atomic
runtime/internal/math runtime/internal/sys slices sort strconv strings sync
sync/atomic syscall testing testing/fstest testing/iotest testing/quick time"

# shellcheck disable=SC2034
TINYGO_PACKAGES="container/heap container/list container/ring crypto/des
crypto/md5 crypto/rc4 crypto/sha1 crypto/sha256 crypto/sha512 encoding
encoding/ascii85 encoding/base32 encoding/csv encoding/hex go/scanner hash
hash/adler32 hash/crc64 hash/fnv html internal/itoa internal/profile math
math/cmplx net net/http/internal/ascii net/mail os path reflect sync testing
testing/iotest text/scanner unicode unicode/utf16 unicode/utf8"
