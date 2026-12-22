public class AccountContactHandler {

    public static void updateContactCount(Set<Id> accountIds) {

        Map<Id, Integer> contactCountMap = new Map<Id, Integer>();

        for (AggregateResult result : [
            SELECT AccountId, COUNT(Id) totalCount
            FROM Contact
            WHERE AccountId IN :accountIds
            GROUP BY AccountId
        ]) {
            contactCountMap.put(
                (Id) result.get('AccountId'),
                (Integer) result.get('totalCount')
            );
        }

        List<Account> accountsToUpdate = new List<Account>();

        for (Id accountId : accountIds) {
            Integer countValue = contactCountMap.containsKey(accountId)
                ? contactCountMap.get(accountId)
                : 0;

            accountsToUpdate.add(new Account(
                Id = accountId,
                Contact_Count__c = countValue
            ));
        }

        if (!accountsToUpdate.isEmpty()) {
            update accountsToUpdate;
        }
    }
}
