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

## [oauth2](https://github.com/ballerina-platform/module-ballerina-oauth2/blob/master/docs/spec/spec.md)

Types: `oauth2:ClientOAuth2Provider` (class), `oauth2:ListenerOAuth2Provider` (class), `oauth2:IntrospectionConfig`, `oauth2:IntrospectionResponse`, `oauth2:GrantConfig`, `oauth2:ClientCredentialsGrantConfig`, `oauth2:PasswordGrantConfig`, `oauth2:RefreshTokenGrantConfig`, `oauth2:JwtBearerGrantConfig`, `oauth2:RefreshConfig`, `oauth2:ClientConfiguration`, `oauth2:ClientAuth`, `oauth2:SecureSocket`, `oauth2:CertKey`, `oauth2:HttpVersion`, `oauth2:CredentialBearer`, `oauth2:Error`. Constants: `oauth2:INFER_REFRESH_CONFIG`, `oauth2:DEFAULT_CONNECT_TIMEOUT`, `oauth2:DEFAULT_REQ_TIMEOUT`; module variables `oauth2:globalConnectTimeout` and `oauth2:globalReqTimeout` (fixed at 15 and 30 seconds).

| Method | Notes |
|---|---|
| `new oauth2:ClientOAuth2Provider(grantConfig)` | Copies the grant configuration and requests the first access token, panicking with an `oauth2:Error` if that fails |
| `ClientOAuth2Provider.generateToken()` | Returns the cached access token until it expires (`expires_in` from the response, or `defaultTokenExpTime`, less `clockSkew`), then requests a new one: the client credentials grant repeats its token request, the password grant uses its `refreshConfig` (or the token URL and settings with `INFER_REFRESH_CONFIG`) and the cached refresh token, the refresh token grant uses the cached refresh token or the configured one, and the JWT bearer grant refreshes with the cached refresh token when a client ID and secret are set. Concurrent refreshes are serialized. A failure returns `oauth2:Error` (`Failed to generate OAuth2 token.`) with the cause |

| `new oauth2:ListenerOAuth2Provider(introspectionConfig)` | Copies the configuration, creates the response cache from `cacheConfig`, and creates a client OAuth2 provider from `clientConfig.auth` to authenticate introspection requests |
| `ListenerOAuth2Provider.authorize(credential, optionalParams?)` | Posts `token`, `token_type_hint`, the configured and per-call optional parameters to `url`, with a Bearer token from `clientConfig.auth` when its token request succeeds, and maps the JSON response to `oauth2:IntrospectionResponse` (`exp` may be a number or a numeric string; unknown members are kept). A known member with an unexpected type returns `oauth2:Error`. A cached response is reused until its `exp`, or for `defaultTokenExpTime` seconds when it has none. An empty credential or a failure returns `oauth2:Error` (`Credential cannot be empty.` or `OAuth2 validation failed.`) |

Token and introspection requests are form-encoded POSTs carrying the grant parameters, the trimmed `scopes` joined by spaces, the trimmed `optionalParams`, and `customPayload`. The client ID and secret go in a Basic `Authorization` header (`AUTH_HEADER_BEARER`, the default) or the body (`POST_BODY_BEARER`); the password grant URL-encodes the username and password. Any `2xx` response is accepted and must be JSON with a string `access_token`. `customHeaders` are added to the request, except the restricted `Connection`, `Content-Length`, `Expect`, `Host` and `Upgrade`, which return `oauth2:Error`. `connectTimeout` and `reqTimeout` (in seconds, defaulting to the global timeouts) must be positive. A URL without a scheme gets `https://` when `secureSocket` is set and `http://` otherwise. TLS trusts the certificate file in `secureSocket.cert` (or any server with `disable`) and presents an `oauth2:CertKey` client certificate.

Not covered in this subset: configurable global timeouts, and a `crypto:TrustStore`, a `crypto:KeyStore` or an encrypted private key in `secureSocket`.
