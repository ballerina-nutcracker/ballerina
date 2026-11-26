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

import ballerina/http;
import ballerina/io;
import ballerina/lang.runtime;

const PORT = 19234;

listener http:Listener ep = new (PORT);

isolated map<string> results = {};

isolated function saveResult(string name, error? result) {
    lock {
        results[name] = result is () ? "ok" : result.message();
    }
}

isolated function result(string name) returns string {
    foreach int _ in 0 ..< 100 {
        lock {
            string? value = results[name];
            if value is string {
                return value;
            }
        }
        runtime:sleep(0.05);
    }
    return "missing";
}

function h2Get(int port, string path, boolean enablePush, boolean resetPromised = false, string then = "")
        returns string|error = external;

function textResponse(string text) returns http:Response {
    http:Response response = new;
    response.setTextPayload(text);
    return response;
}

service / on ep {
    resource function get main(http:Caller caller) returns error? {
        http:PushPromise promise = new ("/styles.css");
        promise.addHeader("x-promise", "one");
        check caller->promise(promise);
        check caller->respond("main");
        http:Response pushed = textResponse("pushed styles");
        pushed.setHeader("x-pushed", "yes");
        check caller->pushPromisedResponse(promise, pushed);
    }

    resource function get early(http:Caller caller) returns error? {
        http:PushPromise promise = new ("/data?page=1");
        check caller->promise(promise);
        http:Response pushed = new;
        pushed.setJsonPayload({page: 1});
        check caller->pushPromisedResponse(promise, pushed);
        check caller->respond("early");
    }

    resource function get unfulfilled(http:Caller caller) returns error? {
        http:PushPromise promise = new ("/never");
        check caller->promise(promise);
        check caller->respond("unfulfilled");
    }

    resource function get head(http:Caller caller) returns error? {
        http:PushPromise promise = new ("/missing", "HEAD");
        check caller->promise(promise);
        http:Response pushed = textResponse("not sent for HEAD");
        pushed.statusCode = 404;
        check caller->pushPromisedResponse(promise, pushed);
        check caller->respond("head");
    }

    resource function get twice(http:Caller caller) returns error? {
        http:PushPromise promise = new ("/twice");
        check caller->promise(promise);
        check caller->promise(promise);
        check caller->pushPromisedResponse(promise, textResponse("first"));
        check caller->pushPromisedResponse(promise, textResponse("second"));
        error? third = caller->pushPromisedResponse(promise, textResponse("third"));
        check caller->respond(third is error ? third.message() : "sent");
    }

    resource function get invalid(http:Caller caller) returns error? {
        error? relative = caller->promise(new http:PushPromise("relative"));
        error? post = caller->promise(new http:PushPromise("/post", "POST"));
        error? malformed = caller->promise(new http:PushPromise("/%zz"));
        error? otherScheme = caller->promise(new http:PushPromise("https://other.example/abs.css"));
        http:PushPromise withLength = new ("/length");
        withLength.addHeader("Content-Length", "5");
        error? length = caller->promise(withLength);
        error?[] hosts = [];
        foreach string host in ["cdn.example.com/evil", "cdn.example.com?x=", "user@cdn.example.com"] {
            http:PushPromise withHost = new ("/host");
            withHost.addHeader("Host", host);
            error? promised = caller->promise(withHost);
            hosts.push(promised);
        }
        string messages = "";
        foreach error? e in [relative, post, malformed, otherScheme, length, ...hosts] {
            messages += (messages == "" ? "" : "; ") + (e is error ? e.message() : "sent");
        }
        check caller->respond(messages);
    }

    resource function get disabled(http:Caller caller) returns error? {
        error? promised = caller->promise(new http:PushPromise("/disabled"));
        check caller->respond(promised is error ? promised.message() : "sent");
    }

    resource function get headersOnly(http:Caller caller) returns error? {
        http:PushPromise promise = new ("/headers");
        promise.addHeader("x-promise", "unsent");
        error? pushed = caller->pushPromisedResponse(promise, textResponse("headers"));
        check caller->respond(pushed is error ? pushed.message() : "sent");
    }

    resource function get unpromised(http:Caller caller) returns error? {
        check caller->pushPromisedResponse(new http:PushPromise("/unpromised"), textResponse("unpromised"));
    }

    resource function get late(http:Caller caller) returns error? {
        check caller->respond("late");
        http:PushPromise promise = new ("/late");
        error? promised = caller->promise(promise);
        saveResult("late promise", promised);
        error? pushed = caller->pushPromisedResponse(promise, textResponse("late"));
        saveResult("late push", pushed);
    }

    resource function get headers(http:Caller caller) returns error? {
        http:PushPromise promise = new ("/headers.css");
        promise.addHeader("TE", "trailers");
        promise.addHeader("Connection", "keep-alive");
        promise.addHeader("Host", "cdn.example.com:8443");
        promise.addHeader("x-promise", "kept");
        check caller->promise(promise);
        check caller->respond("headers");
        check caller->pushPromisedResponse(promise, textResponse("headers styles"));
    }

    resource function get forms(http:Caller caller) returns error? {
        http:PushPromise empty = new ("");
        http:PushPromise absolute = new ("http://other.example/abs.css?v=1");
        http:PushPromise absoluteWithHost = new ("http://other.example/host.css");
        absoluteWithHost.addHeader("Host", "cdn.example.com");
        check caller->promise(empty);
        check caller->promise(absolute);
        check caller->promise(absoluteWithHost);
        check caller->respond("forms");
        check caller->pushPromisedResponse(empty, textResponse("index"));
        check caller->pushPromisedResponse(absolute, textResponse("absolute styles"));
        check caller->pushPromisedResponse(absoluteWithHost, textResponse("absolute host styles"));
    }

    resource function get slashes(http:Caller caller) returns error? {
        http:PushPromise local = new ("//assets/local.css");
        http:PushPromise cdn = new ("//assets/cdn.css");
        cdn.addHeader("Host", "cdn.example.com:8443");
        check caller->promise(local);
        check caller->promise(cdn);
        check caller->respond("slashes");
        check caller->pushPromisedResponse(local, textResponse("local styles"));
        check caller->pushPromisedResponse(cdn, textResponse("cdn styles"));
    }

    resource function get included(http:Caller caller) returns error? {
        Styles promise = new;
        check caller->promise(promise);
        check caller->respond("included");
        check caller->pushPromisedResponse(promise, textResponse("included styles"));
    }

    resource function get badStatus(http:Caller caller) returns error? {
        http:PushPromise promise = new ("/bad");
        check caller->promise(promise);
        http:Response pushed = new;
        pushed.statusCode = 42;
        error? result = caller->pushPromisedResponse(promise, pushed);
        saveResult("bad status push", result);
        check caller->respond("badStatus");
    }

    resource function get cancelled(http:Caller caller) returns error? {
        http:PushPromise promise = new ("/cancelled");
        check caller->promise(promise);
        check caller->respond("cancelled");
        runtime:sleep(0.5);
        error? result = caller->pushPromisedResponse(promise, textResponse("cancelled"));
        saveResult("cancelled push", result);
    }

    resource function get cancelledResult() returns string => result("cancelled push");

    resource function get http1(http:Caller caller) returns error? {
        error? promised = caller->promise(new http:PushPromise("/http1"));
        check caller->respond(promised is error ? promised.message() : "sent");
    }
}

// A class that includes http:PushPromise has the native state of one created on first use.
class Styles {
    *http:PushPromise;

    public isolated function init(string path = "/included.css", string method = "GET") {
        self.path = path;
        self.method = method;
    }

    public isolated function hasHeader(string headerName) returns boolean => headerName == "";

    public isolated function getHeader(string headerName) returns string => headerName;

    public isolated function getHeaders(string headerName) returns string[] => [headerName];

    public isolated function addHeader(string headerName, string headerValue) {
        _ = headerName + headerValue;
    }

    public isolated function setHeader(string headerName, string headerValue) {
        _ = headerName + headerValue;
    }

    public isolated function removeHeader(string headerName) {
        _ = headerName;
    }

    public isolated function removeAllHeaders() {
    }

    public isolated function getHeaderNames() returns string[] => [];
}

service class CallerGate {
    *http:RequestInterceptor;

    resource function 'default [string... path](http:RequestContext ctx, http:Caller caller) returns http:NextService|error? {
        var _ = caller;
        return ctx.next();
    }
}

service http:InterceptableService /gated on ep {
    public function createInterceptors() returns CallerGate => new;

    resource function get page(http:Caller caller) returns error? {
        http:PushPromise promise = new ("/gated/styles.css");
        check caller->promise(promise);
        check caller->respond("gated");
        check caller->pushPromisedResponse(promise, textResponse("gated styles"));
    }
}

service class PromisingInterceptor {
    *http:ResponseInterceptor;

    remote function interceptResponse(http:RequestContext ctx, http:Caller caller) returns http:NextService|error? {
        check caller->promise(new http:PushPromise("/promising/never"));
        return ctx.next();
    }
}

service http:InterceptableService /promising on ep {
    public function createInterceptors() returns PromisingInterceptor => new;

    resource function get page() returns string => "promising";
}

public function testMain() returns error? {
    // jBallerina drops the port from the :authority of each promise below (ballerina-library#9921).
    io:println(check h2Get(PORT, "/main", true));
    // @output promise :authority=127.0.0.1:19234 :method=GET :path=/styles.css :scheme=http x-promise=one
    // @output response :status=200 content-type=text/plain body=main
    // @output pushed :status=200 content-type=text/plain x-pushed=yes body=pushed styles
    io:println(check h2Get(PORT, "/early", true));
    // @output promise :authority=127.0.0.1:19234 :method=GET :path=/data?page=1 :scheme=http
    // @output response :status=200 content-type=text/plain body=early
    // @output pushed :status=200 content-type=application/json body={"page":1}
    // jBallerina leaves the unanswered promise open (ballerina-library#9920).
    io:println(check h2Get(PORT, "/unfulfilled", true));
    // @output promise :authority=127.0.0.1:19234 :method=GET :path=/never :scheme=http
    // @output response :status=200 content-type=text/plain body=unfulfilled
    // @output pushed reset
    // jBallerina sends the pushed HEAD response with its body (ballerina-library#9921).
    io:println(check h2Get(PORT, "/head", true));
    // @output promise :authority=127.0.0.1:19234 :method=HEAD :path=/missing :scheme=http
    // @output response :status=200 content-type=text/plain body=head
    // @output pushed :status=404 content-type=text/plain body=
    // jBallerina writes the third response on stream 0 (ballerina-library#9921).
    io:println(check h2Get(PORT, "/twice", true));
    // @output promise :authority=127.0.0.1:19234 :method=GET :path=/twice :scheme=http
    // @output promise :authority=127.0.0.1:19234 :method=GET :path=/twice :scheme=http
    // @output response :status=200 content-type=text/plain body=Promised stream is already rejected or stream is no longer valid
    // @output pushed :status=200 content-type=text/plain body=first
    // @output pushed :status=200 content-type=text/plain body=second
    // jBallerina sends these promises (ballerina-library#9921).
    io:println(check h2Get(PORT, "/invalid", true));
    // @output response :status=200 content-type=text/plain body=invalid push promise path: 'relative': expected an absolute path; invalid push promise method: 'POST': expected 'GET' or 'HEAD'; invalid push promise path: '/%zz': invalid URL escape "%zz"; invalid push promise path: 'https://other.example/abs.css': expected an absolute path; promised request headers cannot include "Content-Length"; invalid push promise Host: 'cdn.example.com/evil': expected a host with an optional port; invalid push promise Host: 'cdn.example.com?x=': expected a host with an optional port; invalid push promise Host: 'user@cdn.example.com': expected a host with an optional port
    // jBallerina sends the promise to a client that disabled push (ballerina-library#9919).
    io:println(check h2Get(PORT, "/disabled", false));
    // @output response :status=200 content-type=text/plain body=Server push not allowed to opposite endpoint
    // jBallerina writes the response on stream 0 (ballerina-library#9921).
    io:println(check h2Get(PORT, "/headersOnly", true));
    // @output response :status=200 content-type=text/plain body=Promised stream is already rejected or stream is no longer valid
    io:println(check h2Get(PORT, "/gated/page", true));
    // @output promise :authority=127.0.0.1:19234 :method=GET :path=/gated/styles.css :scheme=http
    // @output response :status=200 content-type=text/plain body=gated
    // @output pushed :status=200 content-type=text/plain body=gated styles
    // jBallerina leaves the unanswered promise open (ballerina-library#9920).
    io:println(check h2Get(PORT, "/promising/page", true));
    // @output promise :authority=127.0.0.1:19234 :method=GET :path=/promising/never :scheme=http
    // @output response :status=200 content-type=text/plain body=promising
    // @output pushed reset
    // The connection-specific headers are dropped and Host is the :authority; jBallerina also sends te=trailers,
    // which net/http does not put in a promise.
    io:println(check h2Get(PORT, "/headers", true));
    // @output promise :authority=cdn.example.com:8443 :method=GET :path=/headers.css :scheme=http x-promise=kept
    // @output response :status=200 content-type=text/plain body=headers
    // @output pushed :status=200 content-type=text/plain body=headers styles
    // A path starting with // is promised as given, as in jBallerina.
    io:println(check h2Get(PORT, "/slashes", true));
    // @output promise :authority=127.0.0.1:19234 :method=GET :path=//assets/local.css :scheme=http
    // @output promise :authority=cdn.example.com:8443 :method=GET :path=//assets/cdn.css :scheme=http
    // @output response :status=200 content-type=text/plain body=slashes
    // @output pushed :status=200 content-type=text/plain body=local styles
    // @output pushed :status=200 content-type=text/plain body=cdn styles
    // An empty path is promised as /, and an absolute URL with its own authority, which Host does not change, as in
    // jBallerina.
    io:println(check h2Get(PORT, "/forms", true));
    // @output promise :authority=127.0.0.1:19234 :method=GET :path=/ :scheme=http
    // @output promise :authority=other.example :method=GET :path=/abs.css?v=1 :scheme=http
    // @output promise :authority=other.example :method=GET :path=/host.css :scheme=http
    // @output response :status=200 content-type=text/plain body=forms
    // @output pushed :status=200 content-type=text/plain body=index
    // @output pushed :status=200 content-type=text/plain body=absolute styles
    // @output pushed :status=200 content-type=text/plain body=absolute host styles
    io:println(check h2Get(PORT, "/included", true));
    // @output promise :authority=127.0.0.1:19234 :method=GET :path=/included.css :scheme=http
    // @output response :status=200 content-type=text/plain body=included
    // @output pushed :status=200 content-type=text/plain body=included styles
    // jBallerina pushes the response with status 42 (ballerina-library#9813).
    io:println(check h2Get(PORT, "/badStatus", true));
    // @output promise :authority=127.0.0.1:19234 :method=GET :path=/bad :scheme=http
    // @output response :status=200 content-type=text/plain body=badStatus
    // @output pushed :status=500 content-type=application/json body={"status":500,"reason":"Internal Server Error","message":"invalid status code for a response: 42","path":"/bad","method":"GET"}
    io:println("bad status push: ", result("bad status push")); // @output bad status push: invalid status code for a response: 42
    // jBallerina closes the connection when the client resets a promised stream (ballerina-library#9941); here the
    // connection stays open, and the push fails on the reset stream while it answers the next request.
    io:println(check h2Get(PORT, "/cancelled", true, true, "/cancelledResult"));
    // @output promise :authority=127.0.0.1:19234 :method=GET :path=/cancelled :scheme=http
    // @output response :status=200 content-type=text/plain body=cancelled
    // @output pushed reset
    // @output then :status=200 content-type=text/plain body=Promised stream is already rejected or stream is no longer valid
    io:println(check h2Get(PORT, "/unpromised", true));
    // @output response :status=500 content-type=text/plain body=invalid push promise
    io:println(check h2Get(PORT, "/late", true));
    // @output response :status=200 content-type=text/plain body=late
    io:println("late promise: ", result("late promise")); // @output late promise: ok
    io:println("late push: ", result("late push")); // @output late push: Promised stream is already rejected or stream is no longer valid

    http:Client http1 = check new (string `http://localhost:${PORT}`, {httpVersion: http:HTTP_1_1});
    string message = check http1->/http1;
    io:println("http/1.1: ", message); // @output http/1.1: Sending a PUSH_PROMISE is not supported for HTTP/1.x connections
}
