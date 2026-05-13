@isTest
private class SlowProcessorTest {
    
    // WARNING: This test class intentionally uses bad practices
    // DO NOT deploy this to any real environment
    
    @isTest
    static void testWithIntentionalDelay() {
        Test.startTest();
        
        // BAD PRACTICE #1: Using busy wait to cause delays
        Long startTime = System.now().getTime();
        Long endTime = startTime + 10000; // 10 seconds
        while (System.now().getTime() < endTime) {
            // Busy wait - extremely inefficient
        }
        
        List<String> testData = new List<String>();
        for (Integer i = 0; i < 100; i++) {
            testData.add('Test Item ' + i);
        }
        
        String result = SlowProcessor.processLargeDataSet(testData);
        
        Test.stopTest();
        
        System.assertNotEquals(null, result);
    }
    
    @isTest
    static void testWithLargeDataQueries() {
        // BAD PRACTICE #2: Creating and querying large data volumes
        List<Account> accounts = new List<Account>();
        
        // Create 200 accounts (max in one DML operation)
        for (Integer i = 0; i < 200; i++) {
            accounts.add(new Account(
                Name = 'Test Account ' + i,
                Description = 'This is a test account with some description data to make it larger ' + i
            ));
        }
        insert accounts;
        
        // Create contacts for each account
        List<Contact> contacts = new List<Contact>();
        for (Account acc : accounts) {
            for (Integer i = 0; i < 5; i++) {
                contacts.add(new Contact(
                    FirstName = 'Test',
                    LastName = 'Contact ' + i,
                    AccountId = acc.Id
                ));
            }
        }
        insert contacts;
        
        Test.startTest();
        
        // BAD PRACTICE #3: Inefficient queries
        List<Account> queriedAccounts = [
            SELECT Id, Name, Description,
                (SELECT Id, FirstName, LastName FROM Contacts)
            FROM Account
            WHERE Name LIKE 'Test Account%'
        ];
        
        // Perform complex processing on queried data
        for (Account acc : queriedAccounts) {
            for (Contact con : acc.Contacts) {
                SlowProcessor.performComplexCalculation();
            }
        }
        
        Test.stopTest();
        
        System.assertEquals(200, queriedAccounts.size());
    }
    
    @isTest
    static void testWithMockCallout() {
        // BAD PRACTICE #4: Complex callout mock setup
        Test.setMock(HttpCalloutMock.class, new SlowHttpCalloutMock());
        
        Test.startTest();
        
        // Simulate multiple callouts
        for (Integer i = 0; i < 5; i++) {
            SlowProcessor.makeExternalCallout('https://example.com/api/endpoint' + i);
        }
        
        // Add artificial delay
        Long startTime = System.now().getTime();
        Long endTime = startTime + 5000; // 5 seconds
        while (System.now().getTime() < endTime) {
            // Busy wait
        }
        
        Test.stopTest();
        
        System.assert(true); // Placeholder assertion
    }
    
    @isTest
    static void testCombinedSlowOperations() {
        // BAD PRACTICE #5: Combining multiple slow operations
        
        // Create test data
        List<Account> accounts = new List<Account>();
        for (Integer i = 0; i < 100; i++) {
            accounts.add(new Account(Name = 'Slow Test ' + i));
        }
        insert accounts;
        
        Test.startTest();
        
        // Query with inefficient filter
        List<Account> results = [SELECT Id, Name FROM Account WHERE Name LIKE '%Slow%'];
        
        // Perform CPU-intensive work
        for (Integer i = 0; i < 100; i++) {
            SlowProcessor.performComplexCalculation();
        }
        
        // Add delay
        Long startTime = System.now().getTime();
        Long endTime = startTime + 8000; // 8 seconds
        while (System.now().getTime() < endTime) {
            // Busy wait
        }
        
        Test.stopTest();
        
        System.assert(results.size() > 0);
    }
}