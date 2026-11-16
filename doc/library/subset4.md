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

## [cache](https://github.com/ballerina-platform/module-ballerina-cache/blob/master/docs/spec/spec.md)

## [jwt](https://github.com/ballerina-platform/module-ballerina-jwt/blob/master/docs/spec/spec.md)

Types: `jwt:ClientSelfSignedJwtAuthProvider` (class), `jwt:ListenerJwtAuthProvider` (class), `jwt:IssuerConfig`, `jwt:ValidatorConfig`, `jwt:ValidatorSignatureConfig`, `jwt:IssuerSignatureConfig`, `jwt:Header`, `jwt:Payload`, `jwt:SigningAlgorithm`, `jwt:Error`. Constants: `jwt:RS256`, `jwt:RS384`, `jwt:RS512`, `jwt:HS256`, `jwt:HS384`, `jwt:HS512`, `jwt:NONE`.

| Method | Notes |
|---|---|
| `jwt:issue(issuerConfig)` | Builds the header (`alg`, `typ` `JWT`, and `kid` from `keyId`) and payload (`exp` from `expTime`, default 300 seconds, plus `iat`, `nbf`, `iss`, `sub`, `aud`, `jti` and `customClaims`), Base64 URL encodes each as JSON with members in insertion order, and signs with HMAC for a `string` secret or RSA for a `crypto:KeyStore`, a private key file or a `crypto:PrivateKey`. `NONE`, or no `signatureConfig`, returns the unsigned `header.payload`. A missing key, a key that doesn't match the algorithm, or a key that fails to load returns `jwt:Error` |
| `jwt:decode(jwt)` | Splits the token at `.` (two or three segments are required, counting empty ones), Base64 URL decodes the header and payload (padded or unpadded) and parses them as JSON objects. JSON integers become `int` and other numbers `decimal`; `exp`, `nbf` and `iat` are read as integers, falling back to `0`, and an `aud` array is converted to `string[]`. An `alg` other than `RS256`–`RS512` or `HS256`–`HS512`, or a malformed segment, returns `jwt:Error` |
| `jwt:validate(jwt, validatorConfig)` | Decodes the token, then checks `username` (`sub`), `issuer` (`iss`), `audience` (any match between the configured and token audiences), `jwtId` (`jti`), `keyId` (`kid`) and `customClaims` (compared by their string form) when configured, and `exp` and `nbf` against the current time with `clockSkew` (in seconds). With a `signatureConfig`, the signature segment is required and verified against `secret` (HMAC), `certFile` (a certificate file or `crypto:PublicKey`; a certificate's validity period is checked) or `trustStoreConfig` (RSA); an algorithm that doesn't match the configured key returns `jwt:Error`. Without a `signatureConfig`, no signature is checked. With `jwksConfig`, the token's `kid` is required and its RSA key is taken from the JWKS (`keys` array) fetched from `url` with an HTTP/1.1 GET, or from the preloaded JWKS cache. Only a `200` response is accepted, and the request times out after 15 seconds connecting or 30 seconds waiting |
| `new jwt:ListenerJwtAuthProvider(validatorConfig)` | Copies the validator configuration and creates the validated-token cache from `cacheConfig`. With `jwksConfig.cacheConfig`, fetches the JWKS and caches each key by `kid`, panicking with a `jwt:Error` if that fails |
| `ListenerJwtAuthProvider.authenticate(credential)` | Requires three `.`-separated segments, then returns a cached payload if it hasn't expired, or validates the token, caching the payload on success. A validation failure returns `jwt:Error` (`JWT validation failed.`) with the validation error as its cause |
| `new jwt:ClientSelfSignedJwtAuthProvider(issuerConfig)` | Copies the issuer configuration, so later changes to the caller's record have no effect |
| `ClientSelfSignedJwtAuthProvider.generateToken()` | Issues a token from the configuration; a failure returns `jwt:Error` (`Failed to generate a self-signed JWT.`) with the issuing error as its cause |

The JWKS client trusts the certificate file in `secureSocket.cert` (or any server with `disable`) and presents a `jwt:CertKey` client certificate.

Not covered in this subset: a `crypto:TrustStore`, a `crypto:KeyStore` or an encrypted private key in the JWKS client's `secureSocket`.
