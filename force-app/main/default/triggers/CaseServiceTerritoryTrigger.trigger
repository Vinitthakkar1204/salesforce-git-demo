trigger CaseServiceTerritoryTrigger on Case (before insert, before update) {
    
    Id loggedInUserId = UserInfo.getUserId();
    
    List<ServiceResource> SR = [SELECT Id, LastKnownLatitude, LastKnownLongitude FROM ServiceResource where RelatedRecordId =: loggedInUserId];
    
    System.debug(' SR TEST ----->' + SR);
    
    
    
    
    
}