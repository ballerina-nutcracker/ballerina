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

## [email](https://github.com/ballerina-platform/module-ballerina-email/blob/master/docs/spec/spec.md)

Types: `email:SmtpClient`, `email:PopClient` and `email:ImapClient` (client classes), `email:PopListener` and `email:ImapListener` (listener classes), `email:SmtpConfiguration`, `email:PopConfiguration`, `email:ImapConfiguration`, `email:PopListenerConfiguration`, `email:ImapListenerConfiguration`, `email:Message`, `email:Options`, `email:Attachment`, `email:SecureSocket`, `email:Security`, `email:Protocol`, `email:Service`, `email:Error`.

| Method | Notes |
|---|---|
| `new email:SmtpClient(host, username?, password?, *clientConfig)` | Basic authentication with a username and password, or no authentication when both are omitted; any other combination returns `email:Error`. Configuration problems such as an unreadable `secureSocket.cert` are returned as `email:Error`. No connection is made until a message is sent |
| `SmtpClient->sendMessage(email)` | Sends an `email:Message`; a `contentType` that does not contain `text` returns `email:Error` |
| `SmtpClient->send(to, subject, from, body, *options)` | Sends a message built from the arguments and `email:Options` |
| `new email:PopClient(host, username, password, *clientConfig)` | Connects and authenticates with `USER`/`PASS` to check the server and credentials; a failure returns `email:Error` |
| `PopClient->receiveMessage(folder, timeout)` | Returns the first message in the mailbox and asks the server to delete it, checking again after 1 second and then at doubling intervals of up to 30 seconds until `timeout` seconds pass, and returning `()` if none arrives; only `INBOX` (in any case) is a valid folder. The message is returned even when the server refuses the deletion or the session fails before confirming it, so it may be received again. `timeout` bounds the waits between checks, not an exchange with the server: connecting and each read or write on the connection have their own 5-minute limit, so a slow exchange can take longer |
| `PopClient->close()` | Closes the client; later reads, and reads waiting between checks, return `email:Error`, while a read already exchanging with the server finishes and returns its message |
| `new email:ImapClient(host, username, password, *clientConfig)` | Connects and authenticates with `AUTHENTICATE PLAIN`, or `LOGIN` when the server does not offer it, to check the server and credentials; a failure returns `email:Error` |
| `ImapClient->receiveMessage(folder, timeout)` | Returns the oldest message in `folder` that is neither `\Seen` nor `\Deleted` and marks it `\Seen`, waiting as `PopClient->receiveMessage` does; a folder that does not exist or opens read-only returns `email:Error` |
| `ImapClient->close()` | Closes the client as `PopClient->close()` does |
| `new email:PopListener(config)`, `new email:ImapListener(config)` | Creates the listener's `PopClient` or `ImapClient`, which connects to check the server; a failure returns `email:Error` |
| `start()` | Polls `INBOX` every `pollingInterval` seconds while an attached service declares `onMessage`; an interval below one millisecond returns `email:Error`. Starting a started listener does nothing, and a restarted one polls only after its last poll ends |
| `attach(service, name)`, `register(service, name)`, `detach(service)` | Attaches or detaches an `email:Service`; the name is ignored |
| `gracefulStop()`, `immediateStop()` | Stops polling and calls `onClose(())` on each attached service; `gracefulStop` first waits for the running poll and its service calls, while `immediateStop` and a stop from a service method return at once and `onClose` follows the current message |

Each send opens a new connection, authenticates with `AUTH LOGIN` or `AUTH PLAIN` when the server offers it, and delivers to every To, Cc and Bcc address. A message with only `body` or only `htmlBody` is a single text part, both bodies form a `multipart/alternative`, and attachments follow that body content in a `multipart/mixed`. `contentType`, including its charset, applies to the text body, or to the HTML body when it is the only body. Non-ASCII addresses are sent with the SMTPUTF8 extension, and fail on servers that do not offer it. Headers in `headers` replace generated headers of the same name; a `To`, `Cc` or `Bcc` header replaces that recipient list, and an empty value clears it. Waits on the server are bounded by the RFC 5321 client timeouts. Attachments can be `mime:Entity` values, including nested multipart entities, or `email:Attachment` files sent with their `contentType`.

Each POP3 or IMAP read is its own session. An IMAP read keeps its session while it waits, fetches the message with `BODY.PEEK[]`, marks it `\Seen` only after converting it, and never closes the folder with `CLOSE`, so messages flagged `\Deleted` are not expunged.

Each listener poll reads messages until the folder is empty, or until a message cannot be deleted or marked seen, and calls `onMessage` of every attached service for each one, in order and one call at a time; a read error goes to `onError`, or to stderr when no service declares it, and ends the poll. Methods a service does not declare are skipped, and a panic in one or an error it returns is written to stderr.

A single-part message not marked as an attachment has its text as `htmlBody` when it is `text/html`, and as `body` when it has any other text-based type, such as `text/csv` or `application/json`; any other single part is an attachment. In a multipart message, `body` comes from the first `text/plain` part and `htmlBody` from the first `text/html` part not marked as attachments, also inside `multipart/alternative`, `multipart/mixed` and `multipart/related`; other parts are `mime:Entity` attachments with their headers. Bodies are decoded in their charsets. A message whose top-level MIME structure cannot be parsed has its raw body as `body`, and a nested part whose content type cannot be parsed is an `application/octet-stream` attachment. Addresses are returned as JavaMail formats them, `replyTo` falls back to the From addresses, and `headers` keeps the last value of a repeated header.

`security` selects `SSL` (implicit TLS, the default, on port 465 for SMTP, 995 for POP3 and 993 for IMAP), `START_TLS_ALWAYS`, `START_TLS_AUTO` or `START_TLS_NEVER`. `secureSocket` supplies the trusted certificates (a PEM bundle or a DER file), TLS versions, cipher suites and host-name verification for whichever TLS the mode uses.

Not covered in this subset: OAuth2 SMTP authentication, and the compile-time validation of email services.
