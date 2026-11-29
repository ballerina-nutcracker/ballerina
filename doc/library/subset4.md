# Supported ballerina library features

Subset 4 extends the released [subset 3](subset3.md). Tests for it are in [corpus/lib/subset4](../../corpus/lib/subset4).

## [http](https://github.com/ballerina-platform/module-ballerina-http/blob/master/docs/spec/spec.md)

`http:Client` `init` takes `*ClientConfiguration`, so configuration fields can be passed as named arguments: `check new ("https://example.com", httpVersion = http:HTTP_1_1, timeout = 5)`.
