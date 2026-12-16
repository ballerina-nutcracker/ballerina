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

## [tcp](https://github.com/ballerina-platform/module-ballerina-tcp/blob/master/docs/spec/spec.md)

Connection-oriented TCP client and listener that exchange raw bytes with no framing.

| Feature | Notes |
|---|---|
| `new tcp:Client(remoteHost, remotePort, config)` | Connects to the remote host, optionally binding to `localHost`, with a `timeout` for reads and a `writeTimeout` for writes |
| `Client->writeBytes(data)` / `Client->readBytes()` / `Client->close()` | Send raw bytes, read the bytes from one socket read, and close the connection |
| `ClientSecureSocket` | TLS on the client with a PEM certificate file in `cert`, `verifyHostName`, plus `protocol` versions and `ciphers`. A `crypto:TrustStore` returns `tcp:Error` |
| `new tcp:Listener(localPort, config)` | Binds on `localHost` (all interfaces by default) |
| `ListenerSecureSocket` | TLS on the listener with a certificate and private key file pair in `key`, plus `protocol` versions and `ciphers`. A `crypto:KeyStore` returns `tcp:Error` |
| `Listener.attach` / `detach` / `'start` / `gracefulStop` / `immediateStop` | One service per listener. `'start` after a stop binds again. `gracefulStop` stops accepting while open connections stay up; `immediateStop` also closes every open connection |
| `tcp:Service.onConnect(caller)` | Called for each accepted connection; returns the `tcp:ConnectionService` that handles it |
| `tcp:ConnectionService.onBytes` / `onError` / `onClose` | `onBytes(readonly & byte[])` or `onBytes(Caller, readonly & byte[])`; returned bytes are written back to the peer; `onError(tcp:Error)`; `onClose()`. All three are optional; without `onBytes`, received bytes are dropped |
| `tcp:Caller` | `writeBytes`, `close`, and the `remoteHost`, `remotePort`, `localHost`, `localPort` and `id` fields |

The service rules that jBallerina's compiler plugin enforces on `service on` declarations are checked at runtime, for service classes as well: `attach` returns `tcp:Error` for an invalid `tcp:Service`, and an invalid connection service returned from `onConnect` is logged and its connection closed. `tcp:Error` is not a `distinct` type. The `Caller` passed to a service does not carry its `tcp:Caller` class type, so `caller is tcp:Caller` on a value held as `any` returns `false` ([#510](https://github.com/ballerina-nutcracker/ballerina/issues/510)).

Not covered in this subset: `ClientSecureSocket.sessionTimeout`, `ListenerSecureSocket.sessionTimeout`, and `CertKey.keyPassword` (`Listener.start()` returns an error for an encrypted private key). `protocol.versions` takes Java's names (`TLSv1` to `TLSv1.3`), and a list that skips a version, such as `["TLSv1.1", "TLSv1.3"]`, returns `tcp:Error`. `ciphers` does not restrict TLS 1.3 suites, and a list naming no suite Go implements returns `tcp:Error` (from the client once the connection is made).
