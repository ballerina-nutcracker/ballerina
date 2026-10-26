# Supported ballerina library features

Subset 4 extends the released [subset 3](subset3.md). Tests for it are in [corpus/lib/subset4](../../corpus/lib/subset4).

## [http](https://github.com/ballerina-platform/module-ballerina-http/blob/master/docs/spec/spec.md)

### Error types

The `http:Error` hierarchy from jBallerina is declared in full, along with the `http.httpscerr` module, which provides the status code error types (`httpscerr:StatusCodeError`, `httpscerr:'4XXStatusCodeError`, `httpscerr:NotFoundError`, and so on).

```ballerina
import ballerina/http;
import ballerina/http.httpscerr;
```

| Surface | Error type returned | Notes |
|---|---|---|
| `Request` and `Response` `getTextPayload`, `getJsonPayload`, `getXmlPayload`, `getBinaryPayload` | `http:ClientError` | `http:NoContentError` (`No content`) from the text, JSON and XML accessors when the message has no payload, or when a `json` payload is empty (`getBinaryPayload` returns an empty `byte[]`); `http:GenericClientError` (`Error occurred while retrieving the <kind> payload from the <request\|response>`) when the body cannot be read or decoded |
| `Request` and `Response` `getHeader`, `getHeaders` | `http:HeaderNotFoundError` | `Http header does not exist` |
| `Request.getFormParams` | `http:ClientError` | `http:GenericClientError` for a missing or wrong `Content-Type`; `http:ClientError` for a body that cannot be decoded |
| `Request` and `Response` `getBodyParts` | `http:ClientError` | `http:GenericClientError` with the `mime` error as its cause |
| `parseHeader` | `http:ClientError` | `http:GenericClientError` (`failed to parse: ...`) |
| `Listener.init` | `http:ListenerError` | `http:GenericListenerError`; a missing server certificate or key file reports `Key file or server certificates file not found`, and a certificate, key or mutual TLS CA file without a usable PEM certificate or private key reports `File does not contain valid certificates: <path>` or `File does not contain valid private key: <path>` |
| `Listener` `attach`, `detach`, `'start`, `gracefulStop`, `immediateStop` | `error` | Declared `error?` as in jBallerina; a failure is an `http:GenericListenerError` |

The `Client` remote and resource methods still return plain `error` values; the client error subtypes are tracked with the rest of the client completion.

## [data.csv](https://github.com/ballerina-platform/module-ballerina-data.csv)

Types: `csv:Options`, `csv:ParseOptions`, `csv:ParseListOptions`, `csv:TransformOptions`, `csv:FailSafeOptions`, `csv:FileOutputMode`, `csv:LogOutput`, `csv:Location`, `csv:NameConfig`, the `csv:LineTerminator`, `csv:NilValue`, `csv:ErrorLogContentType` and `csv:FileWriteOption` enums, and `csv:Error`.

| Function | Notes |
|---|---|
| `csv:parseString(csvString, options?, t?)` | Parse CSV text into `t`, a subtype of `record {}[]\|anydata[][]` inferred from the call site; returns `t\|csv:Error` |
| `csv:parseBytes(csvBytes, options?, t?)` | As `parseString`, decoding the bytes with `options.encoding`: UTF-8, US-ASCII or ISO-8859-1 |
| `csv:parseStream(csvByteStream, options?, t?)` | As `parseBytes`, reading a `stream<byte[], error?>` to its end; an error the stream completes with is returned as it is |
| `csv:transform(csvRecords, options?, t?)` | Convert a `record {}[]` to `t`; `headerOrder` sets the column order for list targets |
| `csv:parseList(csvList, options?, t?)` | Convert a `string[][]` to `t`; `headerRows` and `customHeaders` name the columns for record and map targets |

These options are supported: `delimiter`, `textEnclosure`, `escapeChar`, `comment`, `header`, `customHeadersIfHeadersAbsent`, `nilValue`, `lineTerminator`, `locale` (decimal separator and minus sign), `skipLines`, `outputWithHeaders`, `allowDataProjection` with `nilAsOptionalField` and `absentAsNilableType`, and `failSafe` with console and file logging. `enableConstraintValidation` validates no constraints; as in jBallerina, it only decides the error `parseString`, `parseBytes` and `parseStream` return when no member of a union target type fits. Union target types are resolved by trying their members in a fixed order rather than the declaration order, record fields with default values are reported as missing when no column provides them, and declared record fields follow the column order.

Not covered in this subset: `csv:parseToStream`, the `@csv:Name` field annotation, constraint validation, the compiler plugin diagnostics, and encodings other than UTF-8, US-ASCII and ISO-8859-1.

## [auth](https://github.com/ballerina-platform/module-ballerina-auth/blob/master/docs/spec/spec.md)

Types: `auth:ClientBasicAuthProvider` (class), `auth:ListenerFileUserStoreBasicAuthProvider` (class), `auth:ListenerBasicAuthProvider` (object type), `auth:CredentialsConfig`, `auth:FileUserStoreConfig`, `auth:UserDetails`, `auth:Error`.

| Method | Notes |
|---|---|
| `new auth:ClientBasicAuthProvider(credentialsConfig)` | Copies the username and password, so later changes to the caller's record have no effect |
| `ClientBasicAuthProvider.generateToken()` | Returns the Base64 encoding of `username:password`; an empty username or password returns `auth:Error` |
| `auth:extractUsernameAndPassword(credential)` | Decodes a Base64 `username:password` credential into a `[string, string]`; only the first colon separates the two, and a missing colon, empty username or empty password returns `auth:Error`. A credential that is not valid Base64 or not valid UTF-8 returns `auth:Error` with the decoding error as its cause |
| `ListenerBasicAuthProvider.authenticate(credential)` | Object type for custom listener providers; returns `auth:UserDetails\|auth:Error` |
| `new auth:ListenerFileUserStoreBasicAuthProvider(fileUserStoreConfig?)` | Accepts the empty `auth:FileUserStoreConfig` |
| `ListenerFileUserStoreBasicAuthProvider.authenticate(credential)` | An empty credential returns `auth:Error` (`Credential cannot be empty.`); any other credential returns the unconfigured-store `auth:Error` |

Not covered in this subset: users declared in `Config.toml` for the file user store, which needs `configurable` variables and tables, and the LDAP user store provider.

## [ftp](https://github.com/ballerina-platform/module-ballerina-ftp/blob/master/docs/spec/spec.md)

A client for files on an FTP, FTPS or SFTP server, and a listener that polls server directories and dispatches each file to a typed service handler.

Types: `ftp:Client` (client class), `ftp:Listener` (class), `ftp:Caller` (client class), `ftp:Service`, `ftp:ClientConfiguration`, `ftp:ListenerConfiguration`, `ftp:AuthConfiguration`, `ftp:SecureSocket`, `ftp:RetryConfig`, `ftp:CircuitBreakerConfig`, `ftp:ServiceConfiguration`, `ftp:FileInfo`, `ftp:WatchEvent`, `ftp:Error` and its subtypes (`ConnectionError`, `FileNotFoundError`, `FileAlreadyExistsError`, `InvalidConfigError`, `ServiceUnavailableError`, `ContentBindingError`, `AllRetryAttemptsFailedError`, `CircuitBreakerOpenError`).

| Method | Notes |
|---|---|
| `new ftp:Client(config)` | FTP; explicit or implicit FTPS with PEM or PKCS12 trust material; SFTP with password, keyboard-interactive or private-key authentication and `known_hosts` verification. Proxies are not yet supported |
| `getBytes` / `getText` / `getBytesAsStream` | Whole-file and streamed reads |
| `getJson(path, targetType?)` / `getXml(path, targetType?)` | JSON bound to `json` or record types (with `laxDataBinding`); XML bound to `xml`. CSV reads and XML record binding are not yet supported |
| `putBytes` / `putText` / `putJson` / `putXml` / `putCsv` / `putBytesAsStream` / `putCsvAsStream` | `OVERWRITE` or `APPEND`; `putXml` takes `xml` values |
| `mkdir` / `rmdir` / `delete` / `rename` / `move` / `copy` / `exists` / `size` / `list` / `isDirectory` / `close` | Parent directories are created for writes, renames and copies; `rmdir` and `delete` fail on a non-empty folder, and `rmdir` on a file |
| `get` / `put` / `append` | Deprecated untyped operations, including ZIP compression for `put` |
| `retryConfig` / `circuitBreaker` | Exponential-backoff retry of whole-file reads; a rolling-window circuit breaker over all client operations except the deprecated `get`, `put` and `append` |
| `new ftp:Listener(config)`, `attach` / `detach`, `start` / `gracefulStop` / `immediateStop`, `poll` | Polls each `@ftp:ServiceConfig` path (or the deprecated listener-level path) with file name patterns, age filters and dependency conditions |
| `onFile` / `onFileText` / `onFileJson` / `onFileXml`, `onFileDelete` / `onFileDeleted`, `onFileChange`, `onError` | Content handlers take the content, an optional `ftp:FileInfo` and an optional `ftp:Caller`. `onFileCsv` and `@ftp:FunctionConfig` post-processing actions are not yet supported |
