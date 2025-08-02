public with sharing class BoatDataService {
    public BoatDataService() {
        // Constructor logic can be added here if needed
    }
    @AuraEnabled(cacheable=true)
    public static List<BoatType__c> getBoatTypes()
    {
        String query  = 'SELECT Name FROM BoatType__c';
        return Database.query(query);        
    }
    @AuraEnabled(cacheable=true)
    public static List<Boat__c>  getBoats(String boatTypeId )
    {
        String query = 'SELECT Id, Name, BoatType__c, Contact__c, Geolocation__Latitude__s FROM Boat__c';
    
        if (String.isNotBlank(boatTypeId)) {
            query += ' WHERE BoatType__c = :boatTypeId';
        }        
        return Database.query(query);
    }
    public  void updateBoatList(Object data)
    {
        //Sample
    }
    @AuraEnabled(cacheable=true)
    public static String getBoatsByLocation(Decimal latitude, Decimal longitude, String boatTypeId) {
        // Query boats near the given location
        List<Boat__c> nearbyBoats = [
            SELECT Id, Name, Geolocation__Latitude__s, Geolocation__Longitude__s
            FROM Boat__c
            WHERE DISTANCE(Geolocation__c, GEOLOCATION(:latitude, :longitude), 'km') < 50
            AND BoatType__c = :boatTypeId
            LIMIT 10
        ];

        // Serialize the result to JSON
        return JSON.serialize(nearbyBoats);
    }


     @AuraEnabled
     public static List<BoatReview__c> getAllReviews( id boatId )
    {
        return [
            SELECT Id, Name, Comment__c, CreatedDate, Boat__c, CreatedBy.Name
            FROM BoatReview__c
            WHERE Boat__c = :boatId
            ORDER BY CreatedDate DESC
        ];
    }
    @AuraEnabled(cacheable=true)
    public static List<Boat__c>  getSimilarBoats(Id boatId,String similarBy)
    {
        //Type, Price, or Length
        //String refQuery = 'SELECT Id, Name, BoatType__c, Price__c, Length__c FROM Boat__c WHERE Id = :boatId limit 1';
        Boat__c refBoat = [
            SELECT Id, BoatType__c, Price__c, Length__c
            FROM Boat__c
            WHERE Id = :boatId
            LIMIT 1
        ];
        String query  = 'SELECT Id, Name, BoatType__c, Price__c, Length__c FROM Boat__c';
        //List<Boat__c> refBoat = Database.query(refQuery);
        switch on similarBy {
            when 'BoatType__c' {
                return [
                    SELECT Id, Name, BoatType__c, Price__c, Length__c
                    FROM Boat__c
                    WHERE BoatType__c = :refBoat.BoatType__c
                ];        
            }
            when 'Price__c' {
                return [
                    SELECT Id, Name, BoatType__c, Price__c, Length__c
                    FROM Boat__c
                    WHERE Price__c = :refBoat.Price__c
                ];
            }
            when 'Length__c' {
                return [
                    SELECT Id, Name, BoatType__c, Price__c, Length__c
                    FROM Boat__c
                    WHERE Length__c = :refBoat.Length__c
                ];
            }
        }
        return Database.query(query);
    }

}