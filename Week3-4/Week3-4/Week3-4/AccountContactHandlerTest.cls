@isTest
public class AccountContactHandlerTest {

    @isTest
    static void testSingleContact() {
        Account acc = new Account(Name = 'Single Test Account');
        insert acc;

        Contact con = new Contact(
            LastName = 'Test Contact',
            AccountId = acc.Id
        );
        insert con;

        Account updatedAcc = [
            SELECT Contact_Count__c
            FROM Account
            WHERE Id = :acc.Id
        ];

        System.assertEquals(1, updatedAcc.Contact_Count__c);
    }

    @isTest
    static void testBulkContacts() {
        Account acc = new Account(Name = 'Bulk Test Account');
        insert acc;

        List<Contact> contacts = new List<Contact>();

        for (Integer i = 0; i < 200; i++) {
            contacts.add(new Contact(
                LastName = 'Contact ' + i,
                AccountId = acc.Id
            ));
        }

        Test.startTest();
        insert contacts;
        Test.stopTest();

        Account updatedAcc = [
            SELECT Contact_Count__c
            FROM Account
            WHERE Id = :acc.Id
        ];

        System.assertEquals(200, updatedAcc.Contact_Count__c);
    }

    @isTest
    static void testNegativeCase() {
        Contact con = new Contact(LastName = 'No Account Contact');

        Test.startTest();
        insert con;
        Test.stopTest();

        System.assertEquals(null, con.AccountId);
    }

    @isTest
    static void testDeleteContact() {
        Account acc = new Account(Name = 'Delete Test Account');
        insert acc;

        Contact con = new Contact(
            LastName = 'Delete Contact',
            AccountId = acc.Id
        );
        insert con;

        delete con;

        Account updatedAcc = [
            SELECT Contact_Count__c
            FROM Account
            WHERE Id = :acc.Id
        ];

        System.assertEquals(0, updatedAcc.Contact_Count__c);
    }
}
