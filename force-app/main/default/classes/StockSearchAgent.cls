public class StockSearchAgent {
  @InvocableMethod(label='在庫検索' description='在庫検索を行います')
  public static List<Response> searchStock(List<Request> reqList) {
    List<Response> resList = new List<Response>();

    Response res = new Response();

    List<Item__c> itemList = [
      SELECT Id, Name
      FROM Item__c
      WHERE ItemNo__c = :reqList[0].itemNo
    ];

    if (itemList.isEmpty()) {
      return resList;
    } else {
      User user = [
        SELECT StoreCode__c
        FROM User
        WHERE Id = :UserInfo.getUserId()
      ];

      Location storeInChargeLocation = [
        SELECT StoreAddress__c
        FROM Store__c
        WHERE StoreCode__c = :user.StoreCode__c
      ]
      .StoreAddress__c;

      Double lat = storeInChargeLocation.latitude;
      Double lon = storeInChargeLocation.longitude;

      List<Store__c> storeList = [
        SELECT
          Id,
          Name,
          StoreAddress__c,
          NearestStation__c,
          (
            SELECT Id, StockNumber__c
            FROM Store_StoreItemStock__r
            WHERE ItemNo__c = :reqList[0].itemNo
            LIMIT 1
          )
        FROM Store__c
        WHERE StoreCode__c != :user.StoreCode__c
        ORDER BY DISTANCE(StoreAddress__c, GEOLOCATION(:lat, :lon), 'km')
        LIMIT 5
      ];

      List<Map<String, Object>> storeMapList = new List<Map<String, Object>>();

      Integer i = 1;
      for (Store__c store : storeList) {
        Double distance = Location.getDistance(
          storeInChargeLocation,
          store.StoreAddress__c,
          'km'
        );
        Map<String, Object> storeMap = new Map<String, Object>{
          'No' => i,
          '店舗名' => store.Name,
          '現在の在庫数量' => store.Store_StoreItemStock__r.isEmpty()
            ? 0
            : store.Store_StoreItemStock__r?.get(0).StockNumber__c,
          '自店舗からの距離' => distance,
          '最寄り駅' => store.NearestStation__c,
          '店舗Id' => store.Id
        };
        storeMapList.add(storeMap);
        i++;
      }

      res.storeMapListStr = JSON.serialize(storeMapList);
      res.itemName = itemList[0].Name;

      resList.add(res);

      return resList;
    }
  }

  @JsonAccess(serializable='always' deserializable='always')
  public class Request {
    @InvocableVariable(label='商品No')
    public String itemNo;
  }

  @JsonAccess(serializable='always' deserializable='always')
  public class Response {
    @InvocableVariable
    public String storeMapListStr;
    @InvocableVariable
    public String itemName;
  }
}