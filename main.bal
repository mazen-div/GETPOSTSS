import ballerina/http;

listener http:Listener httpListener = new (8080);

service /api on httpListener {
    
    // Resource function to get comment by ID
    resource function get comments/[int id]() returns Comment|http:NotFound|http:InternalServerError|error {
        // Fetch comment from JSONPlaceholder API
        http:Response response = check jsonPlaceholderClient->/comments/[id].get();
        
        // Check if comment exists
        if response.statusCode == 404 {
            return http:NOT_FOUND;
        }
        
        // Check for server errors
        if response.statusCode >= 500 {
            return http:INTERNAL_SERVER_ERROR;
        }
        
        // Parse and return the comment
        json payload = check response.getJsonPayload();
        Comment comment = check payload.cloneWithType();
        return comment;
    }
}
