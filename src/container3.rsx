<Container
  id="container3"
  footerPaddingType="normal"
  headerPadding="0"
  headerPaddingType="normal"
  hoistFetching={true}
  margin="0"
  marginType="normal"
  padding="0"
  paddingType="normal"
  showBody={true}
  showHeader={true}
  style={{
    ordered: [{ border: "canvas" }, { background: "rgba(255, 255, 255, 0)" }],
  }}
>
  <Header>
    <Spacer id="spacer1" />
    <Container
      id="container4"
      _gap="0px"
      _type="stack"
      footerPadding="4px 12px"
      headerPadding="4px 12px"
      margin="0"
      padding="0"
      showBody={true}
      showBorder={false}
      style={{ map: { background: "canvas" } }}
    >
      <Header>
        <Text
          id="containerTitle4"
          value="#### Container title"
          verticalAlign="center"
        />
      </Header>
      <View id="00030" viewKey="View 1">
        <Text
          id="containerTitle3"
          _disclosedFields={{ array: ["color"] }}
          marginType="normal"
          style={{ ordered: [] }}
          value="### Product Enhancer Queue"
          verticalAlign="center"
        />
        <Button
          id="button2"
          hidden={'{{ !current_user.groups.some(g => g.name == "admin") }}'}
          iconBefore="bold/interface-setting-cog"
          style={{}}
          styleVariant="outline"
          text="Settings"
        >
          <Event
            id="6ce8c062"
            event="click"
            method="openApp"
            params={{
              uuid: "aaa9c502-b713-11ef-a94c-f3817730eae6",
              options: {
                map: { queryParams: [{ key: "_embed", value: "true" }] },
              },
            }}
            pluginId=""
            type="util"
            waitMs="0"
            waitType="debounce"
          />
        </Button>
        <Button
          id="button1"
          hidden={'{{ !current_user.groups.some(g => g.name == "admin") }}'}
          iconBefore="bold/interface-delete-1"
          style={{}}
          styleVariant="outline"
          text="Clear Queue..."
        >
          <Event
            id="affbd63a"
            event="click"
            method="show"
            params={{}}
            pluginId="modalClearQueue"
            type="widget"
            waitMs="0"
            waitType="debounce"
          />
        </Button>
      </View>
    </Container>
    <Spacer id="spacer2" />
    <TextInput
      id="quickSearch"
      _defaultValue=""
      _disclosedFields={{ array: ["iconBefore"] }}
      iconBefore="bold/interface-search"
      label=""
      labelPosition="top"
      marginType="normal"
      placeholder="Search"
    >
      <Event
        id="db63f40b"
        event="blur"
        method="trigger"
        params={{ ordered: [] }}
        pluginId="saveTableSettings"
        type="datasource"
        waitMs="0"
        waitType="debounce"
      />
    </TextInput>
    <Switch
      id="showCompleted"
      label="Show Completed"
      value="{{localStorage.values.enhancerShowCompleted == undefined ? false : localStorage.values.enhancerShowCompleted}}"
    >
      <Event
        id="9cbb53f5"
        event="change"
        method="trigger"
        params={{
          ordered: [
            {
              options: {
                object: {
                  onSuccess: null,
                  onFailure: null,
                  additionalScope: null,
                },
              },
            },
          ],
        }}
        pluginId="saveTableSettings"
        type="datasource"
        waitMs="0"
        waitType="debounce"
      />
      <Event
        id="0bd6d01f"
        event="change"
        method="setValue"
        params={{ ordered: [{ value: "{{ self.value }}" }] }}
        pluginId="isShowCompleted"
        type="state"
        waitMs="0"
        waitType="debounce"
      />
    </Switch>
    <Spacer id="spacer3" />
  </Header>
  <View id="9da2e" viewKey="View 1">
    <Table
      id="queueTable"
      cellSelection="none"
      clearChangesetOnSave={true}
      data="{{ queryEnhancerQueue.data }}"
      defaultSelectedRow={{ mode: "index", indexType: "display", index: "" }}
      defaultSort={[{ object: { columnId: "dc561", direction: "desc" } }]}
      dynamicColumnProperties={{ formatByIndex: "auto" }}
      groupByColumns={{}}
      heightType="auto"
      overflowType="pagination"
      primaryKeyColumnId="eb024"
      rowHeight="large"
      rowSelection="none"
      searchMode="caseInsensitive"
      searchTerm="{{quickSearch.value}}"
      serverPaginationType="forwardCursorBased"
      showBorder={true}
      showFooter={true}
      showHeader={true}
      style={{ border: "rgb(204, 204, 204)", borderRadius: "8px" }}
      templatePageSize="10"
    >
      <Column
        id="b60ba"
        alignment="left"
        format="image"
        formatOptions={{
          showUnderline: "hover",
          underlineStyle: "solid",
          widthType: "fit",
        }}
        groupAggregationMode="none"
        key="MainImage"
        label="Image"
        placeholder="Enter value"
        position="center"
        size={95}
        summaryAggregationMode="none"
        valueOverride={
          '{{((item == null || item == "")) || (item.Image != undefined && (item.Image == null || item.Image == "")) ? "https://uat.pyrworkshop.com/images/acc/soon.png" : (item.Image == undefined ? item : item.Image )}}'
        }
      >
        <Event
          id="838398fc"
          event="clickCell"
          method="openApp"
          params={{
            ordered: [
              { uuid: "95d4727c-b0a5-11ef-ac92-47b7eb634059" },
              {
                options: {
                  ordered: [
                    {
                      queryParams: [
                        {
                          ordered: [
                            { key: "product_id" },
                            { value: "{{ currentSourceRow.UPC }}" },
                          ],
                        },
                        { ordered: [{ key: "_embed" }, { value: "true" }] },
                      ],
                    },
                    { newTab: true },
                  ],
                },
              },
            ],
          }}
          pluginId=""
          type="util"
          waitMs="0"
          waitType="debounce"
        />
      </Column>
      <Column
        id="cef7f"
        alignment="left"
        format="link"
        formatOptions={{ showUnderline: "hover", underlineStyle: "solid" }}
        groupAggregationMode="none"
        key="Name"
        label="Name"
        placeholder="Enter value"
        position="center"
        size={315}
        summaryAggregationMode="none"
      >
        <Event
          id="188e3660"
          event="clickCell"
          method="openApp"
          params={{
            ordered: [
              { uuid: "95d4727c-b0a5-11ef-ac92-47b7eb634059" },
              {
                options: {
                  ordered: [
                    {
                      queryParams: [
                        {
                          ordered: [
                            { key: "product_id" },
                            { value: "{{ currentSourceRow.UPC }}" },
                          ],
                        },
                        { ordered: [{ key: "_embed" }, { value: "true" }] },
                      ],
                    },
                    { newTab: true },
                  ],
                },
              },
            ],
          }}
          pluginId=""
          type="util"
          waitMs="0"
          waitType="debounce"
        />
      </Column>
      <Column
        id="eb024"
        alignment="left"
        editable="false"
        editableOptions={{ showStepper: true }}
        format="string"
        formatOptions={{ showSeparators: true, notation: "standard" }}
        groupAggregationMode="sum"
        hidden="false"
        key="UPC"
        label="UPC"
        placeholder="Enter value"
        position="center"
        size={133}
        summaryAggregationMode="none"
      />
      <Column
        id="39da9"
        alignment="left"
        format="string"
        formatOptions={{ automaticColors: true }}
        groupAggregationMode="none"
        key="Seller"
        label="Seller"
        placeholder="Enter value"
        position="center"
        size={134}
        summaryAggregationMode="none"
      />
      <Column
        id="a23a0"
        alignment="left"
        editableOptions={{ showStepper: true }}
        format="tag"
        formatOptions={{ automaticColors: true }}
        groupAggregationMode="sum"
        key="Type1P3P"
        label="1P/3P"
        optionList={{
          mode: "manual",
          manualData: [
            {
              ordered: [
                { value: "0" },
                { label: "1P" },
                { color: "rgb(71, 89, 18)" },
              ],
            },
            {
              ordered: [
                { value: "1" },
                { label: "3P" },
                { color: "rgb(228, 227, 255)" },
              ],
            },
          ],
        }}
        placeholder="Select option"
        position="center"
        size={74.546875}
        summaryAggregationMode="none"
      />
      <Column
        id="5751a"
        alignment="left"
        editable="false"
        format="link"
        formatOptions={{ showUnderline: "hover", underlineStyle: "solid" }}
        groupAggregationMode="none"
        key="SKU"
        label="SKU"
        placeholder="Enter value"
        position="center"
        size={152}
        statusIndicatorOptions={{
          manualData: [
            {
              ordered: [
                { showWhen: "{{currentSourceRow.ProductLink != null}}" },
                { label: "" },
                { icon: "bold/interface-arrows-expand-5-alternate" },
                { color: "" },
              ],
            },
          ],
        }}
        summaryAggregationMode="none"
      >
        <Event
          id="a250ad64"
          event="clickCell"
          method="openUrl"
          params={{
            ordered: [
              {
                url: '{{ currentSourceRow.ProductLink /*urlparams.href.startsWith("https://admin-uat.pyrworkshop.com") ? "https://uat.pyrworkshop.com/" + item : "https://pyramydair.com/" + item */}}',
              },
            ],
          }}
          pluginId=""
          type="util"
          waitMs={0}
          waitType="debounce"
        />
      </Column>
      <Column
        id="e6a06"
        alignment="left"
        format="link"
        formatOptions={{ showUnderline: "hover", underlineStyle: "solid" }}
        groupAggregationMode="none"
        key="MiraklProductLink"
        label="Mirakl"
        placeholder="Enter value"
        position="center"
        size={100}
        statusIndicatorOptions={{
          manualData: [
            {
              ordered: [
                { showWhen: '{{item != "" }}' },
                { label: "" },
                { icon: "bold/interface-arrows-expand-5-alternate" },
              ],
            },
          ],
        }}
        summaryAggregationMode="none"
        valueOverride={'{{item ? "Mirakl" : ""}}'}
      >
        <Event
          id="8b256aeb"
          event="clickCell"
          method="openUrl"
          params={{
            ordered: [{ url: "{{currentSourceRow.MiraklProductLink}}" }],
          }}
          pluginId=""
          type="util"
          waitMs="0"
          waitType="debounce"
        />
      </Column>
      <Column
        id="7b9b2"
        alignment="right"
        editableOptions={{ showStepper: true }}
        format="currency"
        formatOptions={{
          currency: "USD",
          currencySign: "standard",
          notation: "standard",
          showSeparators: true,
          currencyDisplay: "symbol",
        }}
        groupAggregationMode="sum"
        key="Price"
        label="Price"
        placeholder="Enter value"
        position="center"
        size={94}
        summaryAggregationMode="none"
      />
      <Column
        id="dc561"
        alignment="left"
        editableOptions={{ showStepper: true }}
        format="datetime"
        formatOptions={{ showSeparators: true, notation: "standard" }}
        groupAggregationMode="sum"
        key="LastUpdated"
        label="Last Updated"
        placeholder="Enter value"
        position="center"
        size={170}
        summaryAggregationMode="none"
      />
      <Column
        id="c1066"
        alignment="center"
        editableOptions={{ allowCustomValue: true }}
        format="tag"
        formatOptions={{ automaticColors: true }}
        groupAggregationMode="none"
        key="Status"
        label="Status"
        optionList={{
          mode: "manual",
          manualData: [
            { ordered: [{ value: "New" }, { color: "{{ theme.info }}" }] },
            {
              ordered: [
                { value: "Processing" },
                { color: "{{ theme.highlight }}" },
                { label: "Processing..." },
              ],
            },
            {
              ordered: [
                { value: "Processed" },
                { color: "{{ theme.success }}" },
              ],
            },
            {
              ordered: [
                { value: "Canceled" },
                { color: "rgba(239, 239, 239, 1)" },
              ],
            },
            {
              ordered: [
                { value: "Completed" },
                { color: "rgba(167, 255, 209, 1)" },
              ],
            },
            {
              ordered: [
                { value: "Approved" },
                { color: "rgba(50, 161, 179, 1)" },
              ],
            },
            {
              ordered: [
                { value: "Cancelation Started" },
                { label: "Canceling..." },
                { color: "rgba(232, 218, 218, 0.7)" },
              ],
            },
            {
              ordered: [
                { value: "Cancelation Failed" },
                { color: "{{ theme.danger }}" },
              ],
            },
            {
              ordered: [
                { value: "Import Failed" },
                { color: "{{ theme.danger }}" },
              ],
            },
            { ordered: [{ value: "Failed" }, { color: "{{ theme.danger }}" }] },
            {
              ordered: [
                { value: "Gettingmore" },
                { caption: "" },
                { label: "Getting More..." },
                { color: "{{ theme.highlight }}" },
              ],
            },
            { ordered: [{ value: "Import In Progress" }] },
            {
              ordered: [
                { value: "Reprocessing" },
                { color: "{{ theme.highlight }}" },
                { label: "Reprocessing..." },
              ],
            },
          ],
        }}
        placeholder="Select option"
        position="center"
        size={183}
        summaryAggregationMode="none"
        valueOverride="{{ _.startCase(item) }}"
      />
      <Column
        id="6cc0c"
        alignment="left"
        format="string"
        groupAggregationMode="none"
        hidden="true"
        key="error"
        label="Error"
        placeholder="Enter value"
        position="center"
        size={100}
        summaryAggregationMode="none"
      />
      <ToolbarButton
        id="1a"
        icon="bold/interface-text-formatting-filter-2"
        label="Filter"
        type="filter"
      />
      <ToolbarButton
        id="4d"
        icon="bold/interface-arrows-round-left"
        label="Refresh"
        type="custom"
      >
        <Event
          id="ac2ccd9e"
          event="clickToolbar"
          method="refresh"
          pluginId="queueTable"
          type="widget"
          waitMs="0"
          waitType="debounce"
        />
      </ToolbarButton>
      <Event
        id="240c08f4"
        event="changeFilter"
        method="trigger"
        params={{
          ordered: [
            {
              options: {
                object: {
                  onSuccess: null,
                  onFailure: null,
                  additionalScope: null,
                },
              },
            },
          ],
        }}
        pluginId="saveTableSettings"
        type="datasource"
        waitMs="0"
        waitType="debounce"
      />
      <Event
        id="ccf5a3aa"
        event="changeSort"
        method="trigger"
        params={{
          ordered: [
            {
              options: {
                object: {
                  onSuccess: null,
                  onFailure: null,
                  additionalScope: null,
                },
              },
            },
          ],
        }}
        pluginId="saveTableSettings"
        type="datasource"
        waitMs="0"
        waitType="debounce"
      />
      <Event
        id="0405b665"
        event="changePage"
        method="trigger"
        params={{ ordered: [] }}
        pluginId="saveTableSettings"
        type="datasource"
        waitMs="0"
        waitType="debounce"
      />
    </Table>
  </View>
</Container>
