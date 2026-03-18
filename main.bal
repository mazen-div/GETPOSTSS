import ballerina/http;

listener http:Listener httpDefaultListener = http:getDefaultListener();

service /api on httpDefaultListener {

    resource function get posts() returns Post[]|http:Response {
        Post[]|http:ClientError allPosts = POSTENDPOINT->get("/posts");
        if allPosts is http:ClientError {
            http:Response errorResponse = new;
            errorResponse.statusCode = 500;
            errorResponse.setJsonPayload({status: 500, errorName: "Try Again"});
            return errorResponse;
        }
        return allPosts;
    }

    resource function get posts/[int id]() returns Post|http:Response {
        Post|http:ClientError postResponse = POSTENDPOINT->get(string `/posts/${id}`);
        if postResponse is http:ClientError {
            http:Response errorResponse = new;
            errorResponse.statusCode = 400;
            errorResponse.setJsonPayload({status: 400, errorName: "Invalid Number Post"});
            return errorResponse;
        }
        return postResponse;
    }
}
