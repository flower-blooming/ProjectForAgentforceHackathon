public class PromptTemplateService {
  public static String executeFieldGenerationPromptTemplate(
    Id recordId,
    String objectName,
    String templateName
  ) {
    Map<String, String> record = new Map<String, String>();
    record.put('id', recordId);
    ConnectApi.WrappedValue recordValue = new ConnectApi.WrappedValue();
    recordValue.value = record;
    Map<String, ConnectApi.WrappedValue> inputParams = new Map<String, ConnectApi.WrappedValue>();
    inputParams.put('Input:' + objectName, recordValue);
    // inputParams.put('Input:Counseling__c', recordValue);

    ConnectApi.EinsteinPromptTemplateGenerationsInput executeTemplateInput = new ConnectApi.EinsteinPromptTemplateGenerationsInput();
    executeTemplateInput.additionalConfig = new ConnectApi.EinsteinLlmAdditionalConfigInput();
    executeTemplateInput.additionalConfig.applicationName = 'PromptBuilderPreview';
    executeTemplateInput.isPreview = false;
    executeTemplateInput.inputParams = inputParams;

    ConnectApi.EinsteinPromptTemplateGenerationsRepresentation generationsOutput = ConnectApi.EinsteinLLM.generateMessagesForPromptTemplate(
      templateName,
      executeTemplateInput
    );

    ConnectApi.EinsteinLLMGenerationItemOutput response = generationsOutput.generations[0];
    return response.text;
  }
}