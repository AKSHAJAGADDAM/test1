@isTest
global class SlowHttpCalloutMock implements HttpCalloutMock {
    global HttpResponse respond(HttpRequest req) {
        // Simulate slow response processing
        HttpResponse res = new HttpResponse();
        res.setHeader('Content-Type', 'application/json');
        res.setBody('{"status":"success"}');
        res.setStatusCode(200);
        
        // Add processing delay
        Long startTime = System.now().getTime();
        Long endTime = startTime + 3000; // 3 seconds
        while (System.now().getTime() < endTime) {
            // Busy wait
        }
        
        return res;
    }
}