import ballerina/http;

// HTTP client for JSONPlaceholder API
final http:Client jsonPlaceholderClient = check new ("https://jsonplaceholder.typicode.com");
