# Week 3–4: Apex Trigger with Test Coverage

## Project: Account Contact Counter

### 1. Project Requirement
The objective of this project is to automatically maintain the total number of Contacts associated with each Account using Salesforce Apex Trigger and a Handler class.

Whenever Contacts are inserted, deleted, or undeleted, the related Account's `Contact_Count__c` field is updated with the latest Contact count.

### 2. Declarative Approach
First, I tried to create a Roll-Up Summary field on the Account object.

During the configuration, the Contact object was not available in the Select Object to Summarize dropdown in my Salesforce org. Only Entitlements Associated Locations and Opportunities were displayed.

Therefore, I could not complete the Roll-Up Summary approach in this org and proceeded with Apex Trigger.

### 3. Apex Implementation
The project contains:

- **AccountContactTrigger.trigger:** Handles after insert, after delete, and after undelete events.
- **AccountContactHandler.cls:** Contains the business logic to calculate Contact counts using Aggregate SOQL and update Accounts.
- **AccountContactHandlerTest.cls:** Contains unit tests for the trigger and handler.

### 4. Bulkification
The solution uses a Set to collect Account IDs, Aggregate SOQL to calculate Contact counts, and a List to update Accounts.

There are no SOQL queries inside loops. The implementation supports bulk Contact operations.

### 5. Test Cases
The following test methods were executed successfully:

1. Single Contact insertion.
2. Bulk insertion of 200 Contacts.
3. Contact without an associated Account.
4. Contact deletion.

All four test methods passed successfully.

### 6. Code Coverage
The Salesforce Apex Code Coverage results showed:

- AccountContactHandler: 100% (18/18 lines).
- AccountContactTrigger: 100% (11/11 lines).

### 7. Limitations
- Updating the AccountId of an existing Contact is not handled because the trigger does not include an after update event.
- The undelete event is included in the trigger, but a separate undelete test method has not been added.
- Contacts without an associated Account do not update any Account record.

### 8. Conclusion
This project demonstrates the use of Salesforce Apex Triggers, Handler classes, Aggregate SOQL, bulk processing, and unit testing. It provides an automated way to maintain Contact counts on Account records.
