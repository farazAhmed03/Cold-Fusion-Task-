component {
    this.name = "teamDirectory";
    this.applicationTimeout = createTimeSpan(0, 2, 0, 0);

    // Datasource for database connections
    this.datasource = "teamDirectory";

    function onRequestStart(targetPage) {

        // CORS Headers
        var allowedOrigins = [
            "http://localhost:5173",
            "http://localhost:3000"
        ];

        var requestOrigin = cgi.http_origin;
        
        if (arrayFindNoCase(allowedOrigins, requestOrigin)) {
            cfheader(name="Access-Control-Allow-Origin", value=requestOrigin);
        }

        // Other CORS Headers
        cfheader(name="Access-Control-Allow-Methods", value="GET,POST,OPTIONS");
        cfheader(name="Access-Control-Allow-Headers", value="Content-Type");
        cfheader(name="Access-Control-Max-Age", value="86400");

        // Handle Preflight OPTIONS Request
        if (cgi.request_method EQ "OPTIONS") {
            cfheader(statuscode="200", statustext="OK");
            abort;
        }
    }
}
