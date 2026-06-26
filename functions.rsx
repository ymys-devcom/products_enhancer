<GlobalFunctions>
  <SqlQueryUnified
    id="queryEnhancerQueue"
    importedQueryInputs={{ map: { ShowAll: "{{ showCompleted.value }}" } }}
    isImported={true}
    notificationDuration={4.5}
    playgroundQueryName="product_publisher_queue_get"
    playgroundQueryUuid="800b4f12-72af-44b1-a2d4-f96a2920d239"
    query={include("./lib/queryEnhancerQueue.sql", "string")}
    resourceDisplayName="PYR_Database"
    resourceName="de9b6446-d10a-4c0a-a662-d5ab043e6883"
    retoolVersion="3.114.13"
    showLatestVersionUpdatedWarning={true}
    showSuccessToaster={false}
    warningCodes={[]}
  />
  <DynamoQuery
    id="queryProducts"
    customParameters={
      '{\n\tTableName: "Products",\n\tIndexName: "sk-index",\n\tKeyConditionExpression: "SK = :sk",\n    FilterExpression: "#status = :s1 or #status = :s2 or #status = :s3 or #status = :s4 or #status = :s5 or #status = :s6 or #status = :s7 or #status = :s8 or #status = :s9 or #status = :s10 or #status = :s11 or #status = :s12 or #status = :s13 {{ all ? "or #status = :s14 or #status = :s15" : "" }}",\n    ExpressionAttributeNames: { "#status": "status" },\n\tExpressionAttributeValues:  {{ all ? {":sk": "pyramyd", ":s1": "new", ":s2": "processing", ":s3": "ready to process", ":s4": "processed", ":s5": "approved", ":s6": "cancelation started", ":s7": "cancelation in progress", ":s8": "import failed", ":s9": "import in progress", ":s10": "cancelation failed", ":s11": "failed", ":s12": "gettingmore", ":s13": "reprocessing", ":s14": "completed", ":s15": "canceled"} : {":sk": "pyramyd", ":s1": "new", ":s2": "processing", ":s3": "ready to process", ":s4": "processed", ":s5": "approved", ":s6": "cancelation started", ":s7": "cancelation in progress", ":s8": "import failed", ":s9": "import in progress", ":s10": "cancelation failed", ":s11": "failed", ":s12": "gettingmore", ":s13": "reprocessing"} }}\n}'
    }
    errorTransformer="// The variable 'data' allows you to reference the request's data in the transformer. 
// example: return data.find(element => element.isError)
return data.error"
    ExpressionAttributeValues={'{ ":e": { "S": "product"} }'}
    importedQueryInputs={{ ordered: [{ all: "{{ isShowCompleted.value }}" }] }}
    IndexName="entity-status-index"
    isImported={true}
    KeyConditionExpression={'{"entity" = ":e"}'}
    playgroundQueryName="product_publisher_items_get"
    playgroundQueryUuid="12c9dc43-625e-46fd-ade4-bc4a5aadeea0"
    resourceDisplayName="DynamoDB"
    resourceName="1e2af78f-7d67-4a40-8c8d-1c891c181058"
    runWhenModelUpdates={false}
    table="Products"
    transformer="// Query results are available as the `data` variable
return data"
    usingCustomParameters={true}
  />
  <RESTQuery
    id="queryClearQueue"
    bodyType="json"
    headers={'[{"key":"","value":""}]'}
    importedQueryInputs={{
      minDate: "{{ minDate }}",
      maxDate: "{{ maxDate }}",
      statusFilter:
        '{{ statusFilter != null && statusFilter.length > 0 ? statusFilter : "" }}',
    }}
    isImported={true}
    notificationDuration={4.5}
    playgroundQueryName="product_enrichment_delete"
    playgroundQueryUuid="2ffa5e3f-ef19-44f2-acde-b73a0f17a24c"
    query="enrich/products?minDate={{minDate}}&maxDate={{maxDate}}&statusFilter={{statusFilter}}"
    queryDisabled={'{{ !current_user.groups.some(g => g.name == "admin") }}'}
    queryDisabledMessage="You must be in Admin group to clear the Enhahncer Queue"
    resourceDisplayName="PYR API - ADMIN"
    resourceName="25db10ce-213f-4059-bf8b-bff3615cfe8b"
    retoolVersion="3.334.0"
    runWhenModelUpdates={false}
    showFailureToaster={false}
    showSuccessToaster={false}
    type="DELETE"
  />
  <JavascriptQuery
    id="restoreTableSettings"
    isMultiplayerEdited={false}
    notificationDuration={4.5}
    query={include("./lib/restoreTableSettings.js", "string")}
    resourceName="JavascriptQuery"
    runWhenPageLoads={true}
    runWhenPageLoadsDelay="100"
    showSuccessToaster={false}
  />
  <JavascriptQuery
    id="saveTableSettings"
    notificationDuration={4.5}
    query={include("./lib/saveTableSettings.js", "string")}
    resourceName="JavascriptQuery"
    showSuccessToaster={false}
  />
  <State id="isShowCompleted" value="false" />
  <State id="statuses" value="[]" />
  <JavascriptQuery
    id="clearQueue"
    isMultiplayerEdited={false}
    notificationDuration={4.5}
    query={include("./lib/clearQueue.js", "string")}
    queryDisabled={'{{ !current_user.groups.some(g => g.name == "admin") }}'}
    resourceName="JavascriptQuery"
    showSuccessToaster={false}
  />
  <State id="isLoading" value="false" />
</GlobalFunctions>
