public class CounselingAgent {
  @InvocableMethod(
    label='カウンセリング'
    description='カウンセリングを実施します'
  )
  public static List<Response> createCounseling(List<Request> reqList) {
    List<Response> resList = new List<Response>();

    Response res = new Response();

    System.debug(reqList[0].reqs);

    Counseling__c counseling = new Counseling__c(
      MemberRecordID__c = reqList[0].contactId,
      CounselingStatus__c = '当日飛び込み',
      Trouble01__c = reqList[0].reqs.trouble01 ?? false,
      Trouble02__c = reqList[0].reqs.trouble02 ?? false,
      Trouble03__c = reqList[0].reqs.trouble03 ?? false,
      Trouble04__c = reqList[0].reqs.trouble04 ?? false,
      Trouble05__c = reqList[0].reqs.trouble05 ?? false,
      Trouble06__c = reqList[0].reqs.trouble06 ?? false,
      Trouble07__c = reqList[0].reqs.trouble07 ?? false,
      Trouble08__c = reqList[0].reqs.trouble08 ?? false,
      Trouble09__c = reqList[0].reqs.trouble09 ?? false,
      Trouble10__c = reqList[0].reqs.trouble10 ?? false,
      Want01__c = reqList[0].reqs.want01 ?? false,
      Want02__c = reqList[0].reqs.want02 ?? false,
      Want03__c = reqList[0].reqs.want03 ?? false,
      Want04__c = reqList[0].reqs.want04 ?? false,
      Want05__c = reqList[0].reqs.want05 ?? false,
      Want06__c = reqList[0].reqs.want06 ?? false,
      Want07__c = reqList[0].reqs.want07 ?? false
    );
    insert counseling;

    //ヒアリング分析
    counseling.HearingAnalysis__c = PromptTemplateService.executeFieldGenerationPromptTemplate(
      counseling.id,
      'Counseling__c',
      'HearingAnalysis'
    );

    //ご購入商品の状況
    Map<String, Object> flowInputsForItemAnalysis = new Map<String, Object>();
    flowInputsForItemAnalysis.put('ContactId', reqList[0].contactId);
    Flow.Interview.ExecutePromptTemplateForItemAnalysis flowForItemAnalysis = new Flow.Interview.ExecutePromptTemplateForItemAnalysis(
      flowInputsForItemAnalysis
    );
    flowForItemAnalysis.start();
    counseling.ItemAnalysis__c = (String) flowForItemAnalysis
      .getVariableValue('ItemAnalysisFromPromptTemplate');

    //アドバイス・ご提案
    Map<String, Object> flowInputsForAdvice = new Map<String, Object>();
    flowInputsForAdvice.put('ContactId', reqList[0].contactId);
    Flow.Interview.ExecutePromptTemplateForAdvice flowForAdvice = new Flow.Interview.ExecutePromptTemplateForAdvice(
      flowInputsForAdvice
    );
    flowForAdvice.start();
    counseling.Advice__c = (String) flowForAdvice.getVariableValue(
      'AdviceFromPromptTemplate'
    );

    update counseling;

    res.counseling = counseling;
    resList.add(res);

    return resList;
  }

  @JsonAccess(serializable='always' deserializable='always')
  public class Request {
    @InvocableVariable(label='取引先責任者レコードId')
    public Id contactId;

    @InvocableVariable(label='入力画面')
    public CounselingRequest reqs;
  }

  @JsonAccess(serializable='always' deserializable='always')
  public class Response {
    @InvocableVariable
    public Counseling__c counseling;
  }
}