import ballerina/time as sibling;

public function now() returns sibling:Utc {
    return sibling:utcNow();
}
