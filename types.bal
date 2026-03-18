type Post record {
    int userId;
    int id;
    string title;
    string body;
};

type ErrorResponse record {
    int status;
    string errorName;
};
