// Copyright (c) 2026, WSO2 LLC. (http://www.wso2.com).
//
// WSO2 LLC. licenses this file to you under the Apache License,
// Version 2.0 (the "License"); you may not use this file except
// in compliance with the License.
// You may obtain a copy of the License at
//
// http://www.apache.org/licenses/LICENSE-2.0
//
// Unless required by applicable law or agreed to in writing,
// software distributed under the License is distributed on an
// "AS IS" BASIS, WITHOUT WARRANTIES OR CONDITIONS OF ANY
// KIND, either express or implied.  See the License for the
// specific language governing permissions and limitations
// under the License.

import ballerina/mime;
import ballerina/url;

// Supported subset of ballerina/http for the Go runtime.
// See lib/http/client-support.md for the full feature support matrix.

// ── Shared types ─────────────────────────────────────────────────────────────

// Represents the parsed header value details.
// Fields: value - the header value; params - map of header parameters.
public type HeaderValue record {|
    string value;
    map<string> params;
|};

# Parses the header value which contains multiple values or parameters.
# ```ballerina
#  http:HeaderValue[] values = check http:parseHeader("text/plain;level=1;q=0.6, application/xml;level=2");
# ```
#
# + headerValue - The header value
# + return - An array of `http:HeaderValue` typed records containing the value and its parameter map,
#            or an `http:ClientError` if the header parsing fails
public isolated function parseHeader(string headerValue) returns HeaderValue[]|ClientError = external;

// ── TLS / secure-socket types ─────────────────────────────────────────────────

// Represents a combination of certificate and private key for mutual TLS.
// The key file must be an unencrypted PEM file; password-protected keys are not supported.
// Fields: certFile - path to the certificate chain; keyFile - path to the private key;
//         keyPassword - accepted at compile time, ignored at runtime.
public type CertKey record {|
    string certFile;
    string keyFile;
    string keyPassword?;
|};

// SSL/TLS protocol type. "SSL" and "DTLS" are accepted at compile time but have no effect
// at runtime — the Go TLS stack only supports TLS.
public type Protocol "SSL"|"TLS"|"DTLS";

// Provides configuration for TLS protocol version constraints.
// Fields: name - the SSL protocol ("SSL", "TLS", or "DTLS");
//         versions - list of enabled protocol versions (e.g., ["TLSv1.2", "TLSv1.3"]).
public type ProtocolConfig record {|
    Protocol name;
    string[] versions;
|};

// Certificate validation type. Accepted at compile time; not implemented at runtime
// (OCSP/CRL checks are not supported in Go's standard TLS library).
public type CertValidationType "OCSP_CRL"|"OCSP_STAPLING";

// Provides configuration for certificate revocation validation.
// Accepted at compile time for compatibility; not enforced at runtime.
// Fields: 'type - certificate validation type; cacheSize - maximum cache size;
//         cacheValidityPeriod - cache entry validity period.
public type CertValidation record {|
    CertValidationType 'type;
    int cacheSize;
    int cacheValidityPeriod;
|};

// Provides configurations for facilitating secure communication with a remote HTTP endpoint.
//
// Supported: enable, verifyHostName, cert (PEM path), key (CertKey), serverName,
//            ciphers, handshakeTimeout, shareSession, protocol.versions.
// Not supported: cert as crypto:TrustStore, key as crypto:KeyStore, certValidation,
//               sessionTimeout, protocol.name (Go supports TLS only).
//
// Fields:
//   enable         - Enable SSL validation. Set false to skip certificate verification.
//   cert           - PEM file path for custom CA trust store (crypto:TrustStore not supported).
//   key            - Mutual TLS certificate+key pair (crypto:KeyStore not supported).
//   protocol       - TLS protocol and version constraints.
//   certValidation - OCSP/CRL settings (accepted; not enforced at runtime).
//   ciphers        - IANA cipher suite names for TLS 1.2; unknown names silently skipped.
//   verifyHostName - Enable/disable hostname verification.
//   shareSession   - Enable/disable TLS session ticket reuse.
//   handshakeTimeout - Maximum TLS handshake duration (seconds).
//   sessionTimeout - TLS session timeout (accepted; not configurable in Go).
//   serverName     - SNI override; defaults to hostname from the target URL.
public type ClientSecureSocket record {|
    boolean enable = true;
    string cert?;
    CertKey key?;
    ProtocolConfig? protocol?;
    CertValidation? certValidation?;
    string[] ciphers?;
    boolean verifyHostName = true;
    boolean shareSession = true;
    decimal handshakeTimeout?;
    decimal sessionTimeout?;
    string serverName?;
|};

// ── Client configuration ──────────────────────────────────────────────────────

// Provides configurations for response size validation.
//
// Notes:
//   maxStatusLineLength - Accepted for API compatibility; not enforced at runtime (no Go transport
//                         equivalent). jBallerina enforces this via Netty's HttpClientCodec.
//   maxHeaderSize       - Maps to Go's http.Transport.MaxResponseHeaderBytes. If the response
//                         headers exceed this limit the request returns an error.
//   maxEntityBodySize   - Enforced per-response via a counting reader. -1 = no limit.
//                         Unlike jBallerina (Netty), streaming enforcement is not applied when
//                         the server omits Content-Length and sends less than maxHeaderSize bytes
//                         before the limit reader fires; the error surfaces on payload extraction.
//
// Fields:
//   maxStatusLineLength - Maximum bytes for the HTTP status line (default: 4096).
//   maxHeaderSize       - Maximum bytes for all response headers combined (default: 8192).
//   maxEntityBodySize   - Maximum bytes for the response body; -1 = no limit (default: -1).
public type ResponseLimitConfigs record {|
    int maxStatusLineLength = 4096;
    int maxHeaderSize = 8192;
    int maxEntityBodySize = -1;
|};

// Provides configurations for connecting to a proxy server.
// The proxy is enabled by setting a non-empty `host`.
//
// Fields:
//   host     - Proxy server hostname (default: ""; empty = no proxy).
//   port     - Proxy server port (default: 0).
//   userName - Proxy auth username (default: ""; empty = no auth).
//   password - Proxy auth password (default: "").
public type ProxyConfig record {|
    string host = "";
    int port = 0;
    string userName = "";
    string password = "";
|};

// Provides configurations for controlling the behaviour in response to HTTP redirect responses
// (status codes 301, 302, 303, 307, 308).
// Fields: enabled - enable/disable redirect following (default: false);
//         maxCount - maximum redirects to follow (default: 5);
//         allowAuthHeaders - forward Authorization headers on redirect (default: false).
public type FollowRedirects record {|
    boolean enabled = false;
    int maxCount = 5;
    boolean allowAuthHeaders = false;
|};

// Provides a set of configurations for controlling the connection pooling behaviour.
// Defaults mirror jBallerina's PoolConfiguration:
//   maxActiveConnections=-1 (unlimited), maxIdleConnections=100, waitTime=30s.
//
// Fields:
//   maxActiveConnections         - Maximum number of active connections the client pool can create
//                                  per endpoint. -1 means unlimited.
//   maxIdleConnections           - Maximum number of idle connections the client pool can hold
//                                  per endpoint.
//   waitTime                     - Maximum time (in seconds) a request will wait to acquire an
//                                  idle connection before erroring.
//   maxActiveStreamsPerConnection - Maximum active streams per HTTP/2 connection (HTTP/2 only).
public type PoolConfiguration record {|
    int maxActiveConnections = -1;
    int maxIdleConnections = 100;
    decimal waitTime = 30;
    int maxActiveStreamsPerConnection = 100;
|};

// HTTP protocol version enum.
// HTTP/1.0 is accepted at compile time; at runtime a warning is printed and HTTP/1.1 is used instead.
public enum HttpVersion {
    HTTP_1_0 = "1.0",
    HTTP_1_1 = "1.1",
    HTTP_2_0 = "2.0"
}

// Compression negotiation options for the HTTP client.
// Controls the Accept-Encoding header on outbound requests and transparent
// decompression of Content-Encoding: gzip/deflate response bodies.
public enum Compression {
    // No Accept-Encoding header is added; the server decides whether to compress.
    COMPRESSION_AUTO = "AUTO",
    // Adds Accept-Encoding: deflate, gzip to outbound requests if not already set.
    // Compressed responses are transparently decompressed.
    COMPRESSION_ALWAYS = "ALWAYS",
    // Removes any Accept-Encoding header, asking the server not to compress the response.
    COMPRESSION_NEVER = "NEVER"
}

// Provides a set of configurations for controlling the behaviours when communicating with
// a remote HTTP endpoint.
//
// Supported: timeout, httpVersion, followRedirects, secureSocket, poolConfig, compression,
//            responseLimits, proxy.
// Not supported: circuitBreaker, retryConfig, cookieConfig, cache,
//               auth, http1Settings, http2Settings, socketConfig,
//               validation, laxDataBinding.
//
// Fields:
//   timeout         - Max wait time in seconds before request times out (default: 30).
//   followRedirects - Redirect handling configuration; () disables redirect following.
//   httpVersion     - HTTP protocol version: HTTP_1_1 or HTTP_2_0 (default).
//   secureSocket    - TLS settings; () uses default TLS verification.
//   poolConfig      - Connection pool settings; () uses platform defaults
//                     (maxIdleConnections=100, maxActiveConnections=-1, waitTime=30s).
//   compression     - Compression negotiation mode (default: COMPRESSION_AUTO).
//                     COMPRESSION_NEVER disables Accept-Encoding and response decompression.
//   responseLimits  - Response size limits (default: maxStatusLineLength=4096,
//                     maxHeaderSize=8192, maxEntityBodySize=-1).
//   proxy           - HTTP proxy configuration; () disables proxy.
public type ClientConfiguration record {|
    decimal timeout = 30;
    FollowRedirects? followRedirects = ();
    HttpVersion httpVersion = HTTP_2_0;
    ClientSecureSocket? secureSocket = ();
    PoolConfiguration? poolConfig = ();
    Compression compression = COMPRESSION_AUTO;
    ResponseLimitConfigs responseLimits = {};
    ProxyConfig? proxy = ();
|};

// ── Header position ───────────────────────────────────────────────────────────

// Represents the position of an HTTP header: leading (transport) or trailing (after body).
// TRAILING is accepted at compile time but all runtime operations act on transport headers.
public type HeaderPosition "LEADING"|"TRAILING";

# Represents the leading header position (transport headers). This is the default for all
# header operations.
public const HeaderPosition LEADING = "LEADING";

# Represents the trailing header position. Accepted at compile time for API compatibility;
# at runtime all header operations act on transport (leading) headers.
public const HeaderPosition TRAILING = "TRAILING";

// ── Response ──────────────────────────────────────────────────────────────────

# Represents an HTTP response.
#
# `Response` objects are created by the HTTP client after a successful request.
# They can also be constructed explicitly using `new http:Response()` and populated
# with `setTextPayload`, `setJsonPayload`, `setBinaryPayload`, and `setHeader`
# before being returned.
public class Response {
    # The HTTP status code (e.g., 200, 404, 500).
    public int statusCode = 200;
    # The response reason phrase (e.g., "OK").
    public string reasonPhrase = "";
    # The server header value.
    public string server = "";
    # The resolved URI after any redirects.
    public string resolvedRequestedURI = "";

    # Initialises the response with empty headers and body.
    public isolated function init() {
        self.initNative();
    }

    private isolated function initNative() = external;

    # Sets the response body to a plain string, defaulting Content-Type to `text/plain`.
    #
    # + payload     - The string payload
    # + contentType - Optional MIME type; defaults to `text/plain` when a Content-Type
    #                 is not already set
    public isolated function setTextPayload(string payload, string? contentType = ()) = external;

    # Sets the response body to a JSON value, defaulting Content-Type to `application/json`.
    #
    # + payload     - The JSON payload
    # + contentType - Optional MIME type; defaults to `application/json` when a Content-Type
    #                 is not already set
    public isolated function setJsonPayload(json payload, string? contentType = ()) = external;

    // Serialises an anydata value as JSON, the way a returned status code record's body is sent.
    isolated function setAnydataPayload(anydata payload) returns error? = external;

    // Sets an ErrorPayload JSON body for this response's status code.
    isolated function setErrorPayload(string message, string path, string method) = external;

    # Sets the response body to an XML value, defaulting Content-Type to `application/xml`.
    #
    # + payload     - The XML payload
    # + contentType - Optional MIME type; defaults to `application/xml` when the response
    #                 does not already carry a Content-Type
    public isolated function setXmlPayload(xml payload, string? contentType = ()) = external;

    # Sets the response body to a byte array, defaulting Content-Type to `application/octet-stream`.
    #
    # + payload     - The binary payload
    # + contentType - Optional MIME type; defaults to `application/octet-stream` when a
    #                 Content-Type is not already set
    public isolated function setBinaryPayload(byte[] payload, string? contentType = ()) = external;

    # Sets or replaces a response header.
    #
    # + headerName  - The header name (case-insensitive)
    # + headerValue - The header value
    public isolated function setHeader(string headerName, string headerValue) = external;

    # Adds a value to the specified header without replacing existing values.
    #
    # + headerName  - The header name (case-insensitive)
    # + headerValue - The header value to add
    # + position    - Header position (`LEADING` or `TRAILING`); `TRAILING` is accepted but ignored
    public isolated function addHeader(string headerName, string headerValue, HeaderPosition position = LEADING) = external;

    # Removes the specified header from the response.
    #
    # + headerName - The header name (case-insensitive)
    # + position   - Header position (`LEADING` or `TRAILING`); `TRAILING` is accepted but ignored
    public isolated function removeHeader(string headerName, HeaderPosition position = LEADING) = external;

    # Removes all headers from the response.
    #
    # + position - Header position (`LEADING` or `TRAILING`); `TRAILING` is accepted but ignored
    public isolated function removeAllHeaders(HeaderPosition position = LEADING) = external;

    # Sets the `Content-Type` header on the response.
    #
    # + contentType - The MIME type string
    # + return - `()` on success, or an `error` if the content type is invalid
    public isolated function setContentType(string contentType) returns error? = external;

    # Returns the `Content-Type` header value of the response.
    #
    # + return - The content type string, or `""` if not set
    public isolated function getContentType() returns string = external;

    # Returns the response body as a plain string.
    #
    # + return - The response body as a `string`, or an `http:ClientError` if extraction fails
    public isolated function getTextPayload() returns string|ClientError = external;

    # Parses the response body as JSON.
    #
    # + return - The parsed `json` value, or an `http:ClientError` if the body is not valid JSON
    public isolated function getJsonPayload() returns json|ClientError = external;

    # Parses the response body as XML.
    #
    # + return - The parsed `xml` value, or an `http:ClientError` if the body is empty or is not
    #            well-formed XML
    public isolated function getXmlPayload() returns xml|ClientError = external;

    # Returns the response body as a byte array.
    #
    # + return - The response body as `byte[]`, or an `http:ClientError` if extraction fails
    public isolated function getBinaryPayload() returns byte[]|ClientError = external;

    # Checks whether the specified header is present in the response.
    #
    # + headerName - The header name (case-insensitive)
    # + position - Header position (`LEADING` or `TRAILING`). `TRAILING` is accepted
    #              but all lookups operate on transport headers
    # + return - `true` if the header exists, `false` otherwise
    public isolated function hasHeader(string headerName, HeaderPosition position = LEADING) returns boolean = external;

    # Returns the first value for the specified header.
    #
    # + headerName - The header name (case-insensitive)
    # + position - Header position (`LEADING` or `TRAILING`). `TRAILING` is accepted
    #              but all lookups operate on transport headers
    # + return - The first header value, or an `http:HeaderNotFoundError` if the header is not found
    public isolated function getHeader(string headerName, HeaderPosition position = LEADING) returns string|HeaderNotFoundError = external;

    # Returns all values for the specified header.
    #
    # + headerName - The header name (case-insensitive)
    # + position - Header position (`LEADING` or `TRAILING`). `TRAILING` is accepted
    #              but all lookups operate on transport headers
    # + return - A `string[]` of all values for the header, or an `http:HeaderNotFoundError` if the header is not found
    public isolated function getHeaders(string headerName, HeaderPosition position = LEADING) returns string[]|HeaderNotFoundError = external;

    # Returns the names of all response headers.
    #
    # + position - Header position (`LEADING` or `TRAILING`). `TRAILING` is accepted
    #              but all lookups operate on transport headers
    # + return - An array of all header names present in the response
    public isolated function getHeaderNames(HeaderPosition position = LEADING) returns string[] = external;

    # Sets the response body as a set of multipart body parts.
    #
    # + bodyParts - The body parts to be set
    # + contentType - Optional MIME type; if absent, the response's existing `Content-Type` is kept
    #                 if already set, otherwise `multipart/form-data` is used
    public isolated function setBodyParts(mime:Entity[] bodyParts, string? contentType = ()) = external;

    # Extracts the response body as multipart body parts.
    #
    # + return - The body parts, or an `http:ClientError` if the response body is not a composite
    #            (`multipart/*` or `message/*`) media type, or the body cannot be decoded
    public isolated function getBodyParts() returns mime:Entity[]|ClientError = external;

    # Sets the response body, dispatching to the specific setter based on the runtime type of `payload`.
    #
    # + payload - A `string`, `xml`, `byte[]`, `mime:Entity[]`, or other JSON-compatible value to set as the response body
    # + contentType - Optional MIME type overriding the type-inferred default
    public isolated function setPayload(json|xml|byte[]|mime:Entity[] payload, string? contentType = ()) {
        if payload is string {
            self.setTextPayload(payload, contentType);
        } else if payload is xml {
            self.setXmlPayload(payload, contentType);
        } else if payload is byte[] {
            self.setBinaryPayload(payload, contentType);
        } else if payload is mime:Entity[] {
            self.setBodyParts(payload, contentType);
        } else {
            self.setJsonPayload(payload, contentType);
        }
    }
}

// ── Request ───────────────────────────────────────────────────────────────────

# Represents an HTTP request. Used both for constructing outbound requests (client-side `forward`)
# and for inspecting inbound requests in resource functions.
#
# To construct an outbound request, create a `new http:Request()`, set the `method` field,
# and call `setTextPayload`, `setJsonPayload`, `setBinaryPayload`, or `setHeader` to populate it.
public class Request {
    # The raw URI path of the request (including query string if present).
    public string rawPath = "";
    # The HTTP method of the request (e.g., "GET", "POST").
    public string method = "";
    # The HTTP protocol version of the request (e.g., "HTTP/1.1").
    public string httpVersion = "";

    # Initialises the request with an empty body and headers.
    public isolated function init() {
        self.initNative();
    }

    private isolated function initNative() = external;

    # The user agent value for the request.
    public string userAgent = "";
    # The extra path info for the request.
    public string extraPathInfo = "";

    # Sets the request body as plain text, defaulting Content-Type to `text/plain`.
    #
    # + payload     - The text body to set
    # + contentType - Optional MIME type; defaults to `text/plain` when a Content-Type
    #                 is not already set
    public isolated function setTextPayload(string payload, string? contentType = ()) = external;

    # Sets the request body as JSON, defaulting Content-Type to `application/json`.
    #
    # + payload     - The JSON value to set
    # + contentType - Optional MIME type; defaults to `application/json` when a Content-Type
    #                 is not already set
    public isolated function setJsonPayload(json payload, string? contentType = ()) = external;

    # Sets the request body as XML, defaulting Content-Type to `application/xml`.
    #
    # + payload     - The XML value to set
    # + contentType - Optional MIME type; defaults to `application/xml` when the request
    #                 does not already carry a Content-Type
    public isolated function setXmlPayload(xml payload, string? contentType = ()) = external;

    # Sets the request body as bytes, defaulting Content-Type to `application/octet-stream`.
    #
    # + payload     - The byte array to set
    # + contentType - Optional MIME type; defaults to `application/octet-stream` when a
    #                 Content-Type is not already set
    public isolated function setBinaryPayload(byte[] payload, string? contentType = ()) = external;

    # Sets a header on the request. Replaces any existing value for the header.
    #
    # + headerName  - The header name
    # + headerValue - The header value
    public isolated function setHeader(string headerName, string headerValue) = external;

    # Adds a value to the specified header without replacing existing values.
    #
    # + headerName  - The header name (case-insensitive)
    # + headerValue - The header value to add
    public isolated function addHeader(string headerName, string headerValue) = external;

    # Removes the specified header from the request.
    #
    # + headerName - The header name (case-insensitive)
    public isolated function removeHeader(string headerName) = external;

    # Removes all headers from the request.
    public isolated function removeAllHeaders() = external;

    # Returns the names of all request headers.
    #
    # + return - An array of all header names present in the request
    public isolated function getHeaderNames() returns string[] = external;

    # Sets the `Content-Type` header on the request.
    #
    # + contentType - The MIME type string
    # + return - `()` on success, or an `error` if the content type is invalid
    public isolated function setContentType(string contentType) returns error? = external;

    # Returns the `Content-Type` header value of the request.
    #
    # + return - The content type string, or `""` if not set
    public isolated function getContentType() returns string = external;

    # Returns the request body as a plain string.
    #
    # + return - The request body as a `string`, or an `http:ClientError` if extraction fails
    public isolated function getTextPayload() returns string|ClientError = external;

    # Parses the request body as JSON.
    #
    # + return - The parsed `json` value, or an `http:ClientError` if the body is not valid JSON
    public isolated function getJsonPayload() returns json|ClientError = external;

    # Parses the request body as XML.
    #
    # + return - The parsed `xml` value, or an `http:ClientError` if the body is empty or is not
    #            well-formed XML
    public isolated function getXmlPayload() returns xml|ClientError = external;

    # Returns the request body as a byte array.
    #
    # + return - The request body as `byte[]`, or an `http:ClientError` if extraction fails
    public isolated function getBinaryPayload() returns byte[]|ClientError = external;

    # Returns the first value for the specified request header.
    #
    # + headerName - The header name (case-insensitive)
    # + return - The first header value, or an `http:HeaderNotFoundError` if the header is not found
    public isolated function getHeader(string headerName) returns string|HeaderNotFoundError = external;

    # Returns all values for the specified request header.
    #
    # + headerName - The header name (case-insensitive)
    # + return - A `string[]` of all values for the header, or an `http:HeaderNotFoundError` if not found
    public isolated function getHeaders(string headerName) returns string[]|HeaderNotFoundError = external;

    # Checks whether the specified header is present in the request.
    #
    # + headerName - The header name (case-insensitive)
    # + return - `true` if the header exists, `false` otherwise
    public isolated function hasHeader(string headerName) returns boolean = external;

    # Returns all query parameters as a map of string arrays.
    #
    # + return - A `map<string[]>` of query parameter names to value lists
    public isolated function getQueryParams() returns map<string[]> = external;

    # Returns the first value of a query parameter by name.
    #
    # + paramName - The query parameter name
    # + return - The first value as a `string`, or `()` if the parameter is not present
    public isolated function getQueryParamValue(string paramName) returns string? = external;

    # Returns all values for the specified query parameter.
    #
    # + key - The query parameter name
    # + return - A `string[]` of all values, or `()` if the parameter is not present
    public isolated function getQueryParamValues(string key) returns string[]? = external;

    # Sets the request body as a set of multipart body parts.
    #
    # + bodyParts - The body parts to be set
    # + contentType - Optional MIME type; if absent, the request's existing `Content-Type` is kept
    #                 if already set, otherwise `multipart/form-data` is used
    public isolated function setBodyParts(mime:Entity[] bodyParts, string? contentType = ()) = external;

    # Extracts the request body as multipart body parts.
    #
    # + return - The body parts, or an `http:ClientError` if the request body is not a composite
    #            (`multipart/*` or `message/*`) media type, or the body cannot be decoded
    public isolated function getBodyParts() returns mime:Entity[]|ClientError = external;

    # Sets the request body, dispatching to the specific setter based on the runtime type of `payload`.
    #
    # + payload - A `string`, `xml`, `byte[]`, `mime:Entity[]`, or other JSON-compatible value to set as the request body
    # + contentType - Optional MIME type overriding the type-inferred default
    public isolated function setPayload(json|xml|byte[]|mime:Entity[] payload, string? contentType = ()) {
        if payload is string {
            self.setTextPayload(payload, contentType);
        } else if payload is xml {
            self.setXmlPayload(payload, contentType);
        } else if payload is byte[] {
            self.setBinaryPayload(payload, contentType);
        } else if payload is mime:Entity[] {
            self.setBodyParts(payload, contentType);
        } else {
            self.setJsonPayload(payload, contentType);
        }
    }

    # Extracts and decodes the form parameters from a request body of
    # `Content-Type: application/x-www-form-urlencoded`.
    #
    # + return - A `map<string>` of decoded form parameter names to values, or an `http:ClientError` if the
    #            `Content-Type` header is missing, invalid, not `application/x-www-form-urlencoded`,
    #            or the body cannot be decoded
    public isolated function getFormParams() returns map<string>|ClientError {
        string message = "Error occurred while retrieving form parameters from the request";
        string|error contentTypeValue = self.getHeader(mime:CONTENT_TYPE);
        if contentTypeValue is error {
            return error GenericClientError(message, error("Content-Type header is not available"));
        }
        mime:MediaType|mime:InvalidContentTypeError mediaType = mime:getMediaType(contentTypeValue);
        if mediaType is mime:InvalidContentTypeError {
            return error GenericClientError(message, mediaType);
        }
        string baseType = mediaType.primaryType + "/" + mediaType.subType;
        if !baseType.equalsIgnoreCaseAscii(mime:APPLICATION_FORM_URLENCODED) {
            return error GenericClientError(message, error("Invalid content type : expected 'application/x-www-form-urlencoded'"));
        }
        string|error formData = self.getTextPayload();
        if formData is error {
            return error GenericClientError(message, formData);
        }
        return parseFormData(formData);
    }
}

// Decodes `formData` and then splits it on `&` into name/value pairs delimited by the first `=`
// in each pair. Decoding before splitting mirrors jBallerina's `getFormParams`, so an encoded
// `%26` or `%3D` acts as a delimiter there too. A single pass over the UTF-8 bytes tracks the
// codepoint offset `substring` expects; `&` (38) and `=` (61) never occur inside a multi-byte
// codepoint.
isolated function parseFormData(string formData) returns map<string>|ClientError {
    map<string> parameters = {};
    if formData.length() == 0 {
        return parameters;
    }
    string|error decodedValue = url:decode(formData, "UTF-8");
    if decodedValue is error {
        return error ClientError("form data decode failure", decodedValue);
    }
    int entryStart = 0;
    int equalsIndex = -1;
    int charIndex = 0;
    boolean hasEquals = false;
    foreach byte b in decodedValue.toBytes() {
        if b == 38 {
            addFormParam(parameters, decodedValue, entryStart, equalsIndex, charIndex);
            entryStart = charIndex + 1;
            equalsIndex = -1;
        } else if b == 61 && equalsIndex == -1 {
            equalsIndex = charIndex;
            hasEquals = true;
        }
        if b < 128 || b >= 192 {
            charIndex += 1;
        }
    }
    if !hasEquals {
        return error ClientError("Datasource does not contain form data");
    }
    addFormParam(parameters, decodedValue, entryStart, equalsIndex, charIndex);
    return parameters;
}

isolated function addFormParam(map<string> parameters, string data, int entryStart, int equalsIndex, int entryEnd) {
    if equalsIndex != -1 {
        parameters[data.substring(entryStart, equalsIndex).trim()] = data.substring(equalsIndex + 1, entryEnd).trim();
    }
}

// Represents an HTTP outbound request entity. Accepts any `anydata` value (including `xml`),
// an existing `Request` object, or a multipart body (`mime:Entity[]`). The `stream` subtype
// of jBallerina's `RequestMessage` is not supported in this implementation.
public type RequestMessage anydata|Request|mime:Entity[];

# Represents the types of the `targetType` parameter of the client remote methods.
# The `stream<SseEvent, error?>` member of jBallerina's `TargetType` is not supported
# in this implementation, since Server-Sent Events are not available.
public type TargetType typedesc<Response|anydata>;

# Defines the path parameter types.
public type PathParamType boolean|int|float|decimal|string;

# Defines the possible simple query parameter types.
public type SimpleQueryParamType boolean|int|float|decimal|string;

# Defines the query parameter type supported with client resource methods.
public type QueryParamType SimpleQueryParamType[]|SimpleQueryParamType;

# Defines the record type of query parameters supported with client resource methods.
# + headers - headers which cannot be used as a query field
# + targetType - targetType which cannot be used as a query field
# + message - message which cannot be used as a query field
# + mediaType - mediaType which cannot be used as a query field
public type QueryParams record {|
    never headers?;
    never targetType?;
    never message?;
    never mediaType?;
    QueryParamType...;
|};

// Represents HTTP methods.
public enum Method {
    GET,
    POST,
    PUT,
    DELETE,
    PATCH,
    HEAD,
    OPTIONS
}

public type ListenerSecureSocket record {|
    CertKey key;
    string cert?;
    boolean mutualSsl?;
    string[] protocol?;
    string[] ciphers?;
    boolean shareSession?;
|};

# Provides a set of configurations for HTTP service endpoints.
#
# + host - The host name/IP of the endpoint
# + http1Settings - Configurations related to HTTP/1.x protocol
# + secureSocket - The SSL configurations for the service endpoint. This needs to be configured in order to
#                  communicate through HTTPS.
# + httpVersion - Highest HTTP version supported by the endpoint
# + timeout - Period of time in seconds that writing a response may take; reads are not bounded by it in this
#             implementation. Use value 0 to disable timeout
# + gracefulStopTimeout - Grace period of time in seconds for listener gracefulStop. When it is 0, `timeout` is used
#                         instead, or 60 seconds when both are 0
# + socketConfig - Provides settings related to server socket configuration
# + http2InitialWindowSize - Configuration to change the initial window size in HTTP/2
# + http2MaxActiveStreams - Maximum concurrent HTTP/2 streams per connection advertised to clients.
#                          Defaults to 100
# + minIdleTimeInStaleState - Minimum time in seconds for a connection to be kept open which has received a GOAWAY.
#                             Accepted but has no effect in this implementation
# + timeBetweenStaleEviction - Time between the connection stale eviction runs in seconds. Accepted but has no effect
#                              in this implementation
public type ListenerConfiguration record {|
    string host = "0.0.0.0";
    ListenerHttp1Settings http1Settings = {};
    ListenerSecureSocket? secureSocket = ();
    HttpVersion httpVersion = HTTP_2_0;
    decimal timeout = DEFAULT_LISTENER_TIMEOUT;
    decimal gracefulStopTimeout = DEFAULT_GRACEFULSTOP_TIMEOUT;
    ServerSocketConfig socketConfig = {};
    int http2InitialWindowSize = 65535;
    int http2MaxActiveStreams = 100;
    decimal minIdleTimeInStaleState = 300;
    decimal timeBetweenStaleEviction = 30;
|};

# Constant for the default listener endpoint timeout in seconds
public const decimal DEFAULT_LISTENER_TIMEOUT = 60;

# Constant for the default listener gracefulStop timeout in seconds
public const decimal DEFAULT_GRACEFULSTOP_TIMEOUT = 0;

# Maximum number of requests that can be processed at a given time on a single connection.
const int MAX_PIPELINED_REQUESTS = 10;

# Provides settings related to HTTP/1.x protocol.
#
# + keepAlive - Can be set to either `KEEPALIVE_AUTO`, which respects the `connection` header, or `KEEPALIVE_ALWAYS`,
#               which behaves like `KEEPALIVE_AUTO` in this implementation, or `KEEPALIVE_NEVER`, which always closes
#               the connection
# + maxPipelinedRequests - Maximum number of requests that can be processed at a given time on a single connection.
#                          Accepted but has no effect in this implementation
public type ListenerHttp1Settings record {|
    KeepAlive keepAlive = KEEPALIVE_AUTO;
    int maxPipelinedRequests = MAX_PIPELINED_REQUESTS;
|};

# Provides settings related to server socket configuration.
#
# + soBackLog - Requested maximum length of the queue of incoming connections. Accepted but has no effect in this
#               implementation
public type ServerSocketConfig record {|
    *ClientSocketConfig;
    int soBackLog = 100;
|};

# Provides settings related to client socket configuration.
#
# + connectTimeOut - Connect timeout of the channel in seconds. Accepted but has no effect in this implementation
# + receiveBufferSize - Sets the SO_RCVBUF option to the specified value for this Socket.
# + sendBufferSize - Sets the SO_SNDBUF option to the specified value for this Socket.
# + tcpNoDelay - Enable/disable TCP_NODELAY (disable/enable Nagle's algorithm).
# + socketReuse - Enable/disable the SO_REUSEADDR socket option. Accepted but has no effect in this implementation
# + keepAlive - Enable/disable SO_KEEPALIVE.
public type ClientSocketConfig record {|
    decimal connectTimeOut = 15;
    int receiveBufferSize = 1048576;
    int sendBufferSize = 1048576;
    boolean tcpNoDelay = true;
    boolean socketReuse = true;
    boolean keepAlive = false;
|};

# Defines the possible values for the keep-alive configuration in service and client endpoints.
public type KeepAlive KEEPALIVE_AUTO|KEEPALIVE_ALWAYS|KEEPALIVE_NEVER;

# Decides to keep the connection alive or not based on the `connection` header of the client request
public const KEEPALIVE_AUTO = "AUTO";
# Keeps the connection alive irrespective of the `connection` header value; a listener in this implementation treats it
# as `KEEPALIVE_AUTO`
public const KEEPALIVE_ALWAYS = "ALWAYS";
# Closes the connection irrespective of the `connection` header value
public const KEEPALIVE_NEVER = "NEVER";

// Represents the type of service objects that can be attached to an http:Listener.
public type Service service object {
};

# Defines the Payload resource signature parameter and return parameter.
#
# + mediaType - Specifies the allowed media types of the corresponding payload type
public type HttpPayload record {|
    string|string[] mediaType?;
|};

# The annotation which is used to define the Payload resource signature parameter and return parameter.
public annotation HttpPayload Payload on parameter, return;

# Defines the Header resource signature parameter.
#
# + name - Specifies the name of the required header
public type HttpHeader record {|
    string name?;
|};

# The annotation which is used to define the Header parameter.
public const annotation HttpHeader Header on parameter, record field;

# Defines the query resource signature parameter.
#
# + name - Specifies the name of the query parameter
public type HttpQuery record {|
    string name?;
|};

# The annotation which is used to define the query parameter.
public const annotation HttpQuery Query on parameter, record field;

# Represents the headers of the inbound request.
public class Headers {

    private Request? request = ();

    isolated function setRequest(Request request) {
        self.request = request;
    }

    isolated function getRequest() returns Request {
        Request? req = self.request;
        // Natively built Request values carry the top object type, so `req is Request` would fail.
        if req is () {
            panic error("Request is not initialized to retrieve headers");
        }
        return req;
    }

    # Checks whether the requested header key exists in the header map.
    #
    # + headerName - The header name
    # + return - `true` if the specified header key exists
    public isolated function hasHeader(string headerName) returns boolean {
        return self.getRequest().hasHeader(headerName);
    }

    # Returns the value of the specified header. If the specified header key maps to multiple values, the first of
    # these values is returned.
    #
    # + headerName - The header name
    # + return - The first header value for the specified header name or an `error` if the header is not found.
    #            jBallerina returns the distinct `HeaderNotFoundError`, which is not declared here.
    public isolated function getHeader(string headerName) returns string|error {
        return self.getRequest().getHeader(headerName);
    }

    # Gets all the header values to which the specified header key maps to.
    #
    # + headerName - The header name
    # + return - The header values the specified header key maps to or an `error` if the header is not found.
    #            jBallerina returns the distinct `HeaderNotFoundError`, which is not declared here.
    public isolated function getHeaders(string headerName) returns string[]|error {
        return self.getRequest().getHeaders(headerName);
    }

    # Gets all the names of the headers of the request.
    #
    # + return - An array of all the header names
    public isolated function getHeaderNames() returns string[] {
        return self.getRequest().getHeaderNames();
    }
}

// The dispatcher calls this to build an http:Headers parameter, and reads its signature to
// learn the Request and Headers types, which a native cannot name directly.
function createHeaders(Request request) returns Headers {
    Headers headers = new;
    headers.setRequest(request);
    return headers;
}

# An HTTP listener that accepts incoming connections and dispatches requests to attached
# services based on path-based routing.
#
# Use `service /path on new http:Listener(port)` to attach a service at declaration time,
# or call `attach` programmatically and then `start`.
public isolated class Listener {
    private final int port;

    # Initialises the HTTP listener on the specified port.
    #
    # + port - The TCP port to listen on
    # + config - Optional listener configuration (host, timeout, TLS)
    # + return - `()` on success, or an `http:ListenerError` if initialisation fails
    public isolated function init(int port, ListenerConfiguration? config = ()) returns ListenerError? {
        self.port = port;
        return self.initNative(port, config ?: {});
    }

    private isolated function initNative(int port, ListenerConfiguration config) returns ListenerError? = external;

    # Attaches a service to this listener.
    #
    # + svc - The service object to attach
    # + name - Optional base path string or path segment array; defaults to `"/"` when `()`
    # + return - `()` on success, or an `error` if attachment fails
    public isolated function attach(Service svc, string|string[]? name = ()) returns error? = external;

    # Detaches a previously attached service from this listener.
    #
    # + svc - The service object to detach
    # + return - `()` on success, or an `error` if detachment fails
    public isolated function detach(Service svc) returns error? = external;

    # Starts the listener. Begins accepting connections on the configured port.
    #
    # + return - `()` on success, or an `error` if starting fails
    public isolated function 'start() returns error? = external;

    # Gracefully stops the listener, waiting for in-flight requests to complete.
    #
    # + return - `()` on success, or an `error` if stopping fails
    public isolated function gracefulStop() returns error? = external;

    # Immediately stops the listener, closing all active connections.
    #
    # + return - `()` on success, or an `error` if stopping fails
    public isolated function immediateStop() returns error? = external;

    # Retrieves the port of the HTTP listener.
    #
    # + return - The HTTP listener port
    public isolated function getPort() returns int {
        return self.port;
    }
}

// ── Client ────────────────────────────────────────────────────────────────────

# The HTTP client provides functionality to connect to remote HTTP services and perform
# requests using the standard HTTP methods GET, POST, PUT, PATCH, DELETE, HEAD, OPTIONS,
# EXECUTE, and FORWARD.
#
# **Supported methods:** `get`, `post`, `put`, `patch`, `delete`, `head`, `options`,
# `execute`, `forward`, and the same seven accessors as resource methods
# (`client->/path.get(...)`).
#
# **Not supported:** `submit`/`getResponse`, HTTP/2 server push methods
# (`hasPromise`, `getNextPromise`, etc.), and the `@http:Query` annotation on resource
# method query parameters.
#
# **Message body:** The `message` parameter accepts `RequestMessage` (`anydata|Request|mime:Entity[]`).
# The `Content-Type` is inferred when not explicitly overridden via `mediaType`:
# - `string` → `text/plain`
# - `xml` → `application/xml`
# - `byte[]` → `application/octet-stream`
# - `http:Request` → headers, content type and body taken from the request
# - `mime:Entity[]` → `multipart/form-data`
# - everything else → serialised as `application/json`
#
# The `mediaType` parameter overrides the inferred `Content-Type` in all cases.
#
# **Return type:** Every method except `head` binds the response to the contextually
# expected type through the `targetType` parameter. `http:Response` (or any union
# containing it) yields the raw response; any other `anydata` type is deserialised from
# the response body according to the `Content-Type` header. An `xml` target is bound from
# an `application/xml` or `text/xml` body. When there is no contextually expected type
# (for example when assigning to
# `var`), pass the target explicitly: `c->get("/path", targetType = http:Response)`.
#
# **Error types:** The remote methods return plain `error` values rather than the
# `http:ClientError` subtypes. When data binding is active, a 4xx or 5xx response produces
# an `error` whose message is the reason phrase, mirroring jBallerina's
# `http:ClientRequestError` and `http:RemoteServerError`.
public isolated client class Client {

    # Gets invoked to initialize the `client`. During initialization, the configurations
    # provided through the `config` record control timeout, TLS, HTTP version, redirect
    # behaviour, and connection pooling.
    #
    # + url - The base URL of the target service
    # + config - The configurations to be used when initializing the `client`.
    #            Unsupported fields (`circuitBreaker`, `retryConfig`, `cookieConfig`, etc.)
    #            are not available in this implementation
    # + return - `()` on success, or an `error` if initialisation fails
    public isolated function init(string url, ClientConfiguration config = {}) returns error? {
        return self.initNative(url, config);
    }

    private isolated function initNative(string url, ClientConfiguration config) returns error? = external;

    # Retrieves a representation of the specified resource from the remote HTTP endpoint.
    #
    # + path - The request path (appended to the base URL)
    # + headers - Optional request headers as a `map<string|string[]>`
    # + targetType - The expected return type, used for automatic data binding. Inferred from
    #                the contextually expected type when not passed explicitly
    # + return - The bound payload, the `http:Response`, or an `error` if the request or the
    #            data binding fails
    remote isolated function get(string path, map<string|string[]>? headers = (),
            TargetType targetType = <>) returns targetType|error = external;

    # Creates a new resource or submits data to a resource for processing.
    #
    # + path - The request path (appended to the base URL)
    # + message - The request body (`string`, `xml`, `byte[]`, JSON-compatible value, `http:Request`, or `mime:Entity[]`)
    # + headers - Optional request headers as a `map<string|string[]>`
    # + mediaType - Optional `Content-Type` override; inferred from `message` if omitted
    # + targetType - The expected return type, used for automatic data binding. Inferred from
    #                the contextually expected type when not passed explicitly
    # + return - The bound payload, the `http:Response`, or an `error` if the request or the
    #            data binding fails
    remote isolated function post(string path, RequestMessage message, map<string|string[]>? headers = (),
            string? mediaType = (), TargetType targetType = <>) returns targetType|error = external;

    # Creates a new resource or replaces a representation of the specified resource.
    #
    # + path - The request path (appended to the base URL)
    # + message - The request body (`string`, `xml`, `byte[]`, JSON-compatible value, `http:Request`, or `mime:Entity[]`)
    # + headers - Optional request headers as a `map<string|string[]>`
    # + mediaType - Optional `Content-Type` override; inferred from `message` if omitted
    # + targetType - The expected return type, used for automatic data binding. Inferred from
    #                the contextually expected type when not passed explicitly
    # + return - The bound payload, the `http:Response`, or an `error` if the request or the
    #            data binding fails
    remote isolated function put(string path, RequestMessage message, map<string|string[]>? headers = (),
            string? mediaType = (), TargetType targetType = <>) returns targetType|error = external;

    # Applies a partial modification to the specified resource.
    #
    # + path - The request path (appended to the base URL)
    # + message - The request body (`string`, `xml`, `byte[]`, JSON-compatible value, `http:Request`, or `mime:Entity[]`)
    # + headers - Optional request headers as a `map<string|string[]>`
    # + mediaType - Optional `Content-Type` override; inferred from `message` if omitted
    # + targetType - The expected return type, used for automatic data binding. Inferred from
    #                the contextually expected type when not passed explicitly
    # + return - The bound payload, the `http:Response`, or an `error` if the request or the
    #            data binding fails
    remote isolated function patch(string path, RequestMessage message, map<string|string[]>? headers = (),
            string? mediaType = (), TargetType targetType = <>) returns targetType|error = external;

    # Deletes the specified resource.
    #
    # + path - The request path (appended to the base URL)
    # + message - Optional request body (`string`, `xml`, `byte[]`, JSON-compatible value, `http:Request`, or `mime:Entity[]`)
    # + headers - Optional request headers as a `map<string|string[]>`
    # + mediaType - Optional `Content-Type` override; inferred from `message` if omitted
    # + targetType - The expected return type, used for automatic data binding. Inferred from
    #                the contextually expected type when not passed explicitly
    # + return - The bound payload, the `http:Response`, or an `error` if the request or the
    #            data binding fails
    remote isolated function delete(string path, RequestMessage message = (), map<string|string[]>? headers = (),
            string? mediaType = (), TargetType targetType = <>) returns targetType|error = external;

    # Requests headers from the specified resource without fetching the response body.
    # Identical to `get` but the server must not return a message body. Since a `head`
    # response carries no body, this method has no `targetType` parameter.
    #
    # + path - The request path (appended to the base URL)
    # + headers - Optional request headers as a `map<string|string[]>`
    # + return - The `http:Response` or an `error` if the request fails
    remote isolated function head(string path, map<string|string[]>? headers = ()) returns Response|error = external;

    # Requests the communication options available for the specified resource.
    #
    # + path - The request path (appended to the base URL)
    # + headers - Optional request headers as a `map<string|string[]>`
    # + targetType - The expected return type, used for automatic data binding. Inferred from
    #                the contextually expected type when not passed explicitly
    # + return - The bound payload, the `http:Response`, or an `error` if the request or the
    #            data binding fails
    remote isolated function options(string path, map<string|string[]>? headers = (),
            TargetType targetType = <>) returns targetType|error = external;

    # Sends an HTTP request with an explicit verb to the specified path.
    # Use this for HTTP methods not covered by the dedicated remote functions.
    #
    # + httpVerb - The HTTP method to use (e.g., `"GET"`, `"POST"`, `"PUT"`)
    # + path - The request path (appended to the base URL)
    # + message - The request body (`string`, `xml`, `byte[]`, JSON-compatible value, `http:Request`, or `mime:Entity[]`)
    # + headers - Optional request headers as a `map<string|string[]>`
    # + mediaType - Optional `Content-Type` override; inferred from `message` if omitted
    # + targetType - The expected return type, used for automatic data binding. Inferred from
    #                the contextually expected type when not passed explicitly
    # + return - The bound payload, the `http:Response`, or an `error` if the request or the
    #            data binding fails
    remote isolated function execute(string httpVerb, string path, RequestMessage message,
            map<string|string[]>? headers = (), string? mediaType = (),
            TargetType targetType = <>) returns targetType|error = external;

    # Forwards the inbound `Request` to the specified path, preserving the original HTTP method,
    # headers, and body. Useful for proxy and gateway patterns where the incoming request must be
    # relayed to an upstream service without modification.
    #
    # + path    - The request path (appended to the base URL)
    # + request - The inbound `http:Request` whose method, headers, and body are forwarded
    # + targetType - The expected return type, used for automatic data binding. Inferred from
    #                the contextually expected type when not passed explicitly
    # + return  - The bound payload, the `http:Response` from the upstream service, or an `error`
    #             if the request or the data binding fails
    remote isolated function forward(string path, Request request,
            TargetType targetType = <>) returns targetType|error = external;

    // Keep the resource methods below in the order of clientResourceAccessors in native/http_native.go.

    # Retrieves a representation of the specified resource, addressed with the client resource
    # access path syntax (`client->/albums/[id]`).
    #
    # + path - The resource path segments, appended to the base URL
    # + headers - Optional request headers as a `map<string|string[]>`
    # + targetType - The expected return type, used for automatic data binding. Inferred from
    #                the contextually expected type when not passed explicitly
    # + params - Query parameters, supplied as named arguments
    # + return - The bound payload, the `http:Response`, or an `error` if the request or the
    #            data binding fails
    isolated resource function get [PathParamType... path](map<string|string[]>? headers = (),
            TargetType targetType = <>, *QueryParams params) returns targetType|error = external;

    # Creates a new resource or submits data to a resource for processing, addressed with the
    # client resource access path syntax (`client->/albums.post(payload)`).
    #
    # + path - The resource path segments, appended to the base URL
    # + message - The request body (`string`, `byte[]`, JSON-compatible value, or `http:Request`)
    # + headers - Optional request headers as a `map<string|string[]>`
    # + mediaType - Optional `Content-Type` override; inferred from `message` if omitted
    # + targetType - The expected return type, used for automatic data binding. Inferred from
    #                the contextually expected type when not passed explicitly
    # + params - Query parameters, supplied as named arguments
    # + return - The bound payload, the `http:Response`, or an `error` if the request or the
    #            data binding fails
    isolated resource function post [PathParamType... path](RequestMessage message,
            map<string|string[]>? headers = (), string? mediaType = (),
            TargetType targetType = <>, *QueryParams params) returns targetType|error = external;

    # Creates a new resource or replaces a representation of the specified resource, addressed
    # with the client resource access path syntax (`client->/albums/[id].put(payload)`).
    #
    # + path - The resource path segments, appended to the base URL
    # + message - The request body (`string`, `byte[]`, JSON-compatible value, or `http:Request`)
    # + headers - Optional request headers as a `map<string|string[]>`
    # + mediaType - Optional `Content-Type` override; inferred from `message` if omitted
    # + targetType - The expected return type, used for automatic data binding. Inferred from
    #                the contextually expected type when not passed explicitly
    # + params - Query parameters, supplied as named arguments
    # + return - The bound payload, the `http:Response`, or an `error` if the request or the
    #            data binding fails
    isolated resource function put [PathParamType... path](RequestMessage message,
            map<string|string[]>? headers = (), string? mediaType = (),
            TargetType targetType = <>, *QueryParams params) returns targetType|error = external;

    # Applies a partial modification to the specified resource, addressed with the client
    # resource access path syntax (`client->/albums/[id].patch(payload)`).
    #
    # + path - The resource path segments, appended to the base URL
    # + message - The request body (`string`, `byte[]`, JSON-compatible value, or `http:Request`)
    # + headers - Optional request headers as a `map<string|string[]>`
    # + mediaType - Optional `Content-Type` override; inferred from `message` if omitted
    # + targetType - The expected return type, used for automatic data binding. Inferred from
    #                the contextually expected type when not passed explicitly
    # + params - Query parameters, supplied as named arguments
    # + return - The bound payload, the `http:Response`, or an `error` if the request or the
    #            data binding fails
    isolated resource function patch [PathParamType... path](RequestMessage message,
            map<string|string[]>? headers = (), string? mediaType = (),
            TargetType targetType = <>, *QueryParams params) returns targetType|error = external;

    # Deletes the specified resource, addressed with the client resource access path syntax
    # (`client->/albums/[id].delete()`).
    #
    # + path - The resource path segments, appended to the base URL
    # + message - An optional request body (`string`, `byte[]`, JSON-compatible value, or
    #             `http:Request`)
    # + headers - Optional request headers as a `map<string|string[]>`
    # + mediaType - Optional `Content-Type` override; inferred from `message` if omitted
    # + targetType - The expected return type, used for automatic data binding. Inferred from
    #                the contextually expected type when not passed explicitly
    # + params - Query parameters, supplied as named arguments
    # + return - The bound payload, the `http:Response`, or an `error` if the request or the
    #            data binding fails
    isolated resource function delete [PathParamType... path](RequestMessage message = (),
            map<string|string[]>? headers = (), string? mediaType = (),
            TargetType targetType = <>, *QueryParams params) returns targetType|error = external;

    # Retrieves the headers of the specified resource without a body, addressed with the client
    # resource access path syntax (`client->/albums/[id].head()`).
    #
    # + path - The resource path segments, appended to the base URL
    # + headers - Optional request headers as a `map<string|string[]>`
    # + params - Query parameters, supplied as named arguments
    # + return - The `http:Response`, or an `error` if the request fails
    isolated resource function head [PathParamType... path](map<string|string[]>? headers = (),
            *QueryParams params) returns Response|error = external;

    # Retrieves the communication options available for the specified resource, addressed with
    # the client resource access path syntax (`client->/albums.options()`).
    #
    # + path - The resource path segments, appended to the base URL
    # + headers - Optional request headers as a `map<string|string[]>`
    # + targetType - The expected return type, used for automatic data binding. Inferred from
    #                the contextually expected type when not passed explicitly
    # + params - Query parameters, supplied as named arguments
    # + return - The bound payload, the `http:Response`, or an `error` if the request or the
    #            data binding fails
    isolated resource function options [PathParamType... path](map<string|string[]>? headers = (),
            TargetType targetType = <>, *QueryParams params) returns targetType|error = external;
}
