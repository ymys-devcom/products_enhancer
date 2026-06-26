<ModalFrame
  id="modalClearQueue"
  footerPadding="8px 12px"
  headerPadding="8px 12px"
  hidden={true}
  hideOnEscape={true}
  isHiddenOnMobile={true}
  overlayInteraction={true}
  padding="8px 12px"
  showFooter={true}
  showHeader={true}
  showOverlay={true}
>
  <Header>
    <Text id="modalTitle1" value="### Clear Queue..." verticalAlign="center" />
    <Button
      id="modalCloseButton1"
      ariaLabel="Close"
      horizontalAlign="right"
      iconBefore="bold/interface-delete-1"
      style={{ map: { border: "transparent" } }}
      styleVariant="outline"
    >
      <Event
        id="4b8d899a"
        event="click"
        method="setHidden"
        params={{ map: { hidden: true } }}
        pluginId="modalClearQueue"
        type="widget"
        waitMs="0"
        waitType="debounce"
      />
    </Button>
  </Header>
  <Body>
    <Text
      id="text1"
      style={{ map: { color: "danger" } }}
      value="⚠️ **WARNING! 
This action cannot be undone. Cleanup cannot be canceled once it begins.**"
      verticalAlign="center"
    />
    <Spacer id="spacer5" />
    <RadioGroup
      id="radioClearOption"
      groupLayout="singleColumn"
      itemMode="static"
      label="Select a date range to clear the Product Enhancer Queue"
      labelPosition="top"
      value="{{ self.values[0] }}"
    >
      <Option id="00030" label="Clear older than a month" value="Old" />
      <Option id="00031" label="Clear All" value="All" />
    </RadioGroup>
    <Spacer id="spacer6" />
    <Container
      id="collapsibleAdvanced"
      footerPadding="4px 12px"
      headerPadding="4px 12px"
      margin="0"
      padding="12px"
      showHeader={true}
      style={{ map: { headerBackground: "canvas" } }}
    >
      <Header>
        <ToggleLink
          id="toggleAdvanced"
          showUnderline="never"
          style={{ map: { text: "rgba(41, 39, 39, 1)" } }}
          text="Advanced"
          underlineStyle="dotted"
        >
          <Event
            id="38485ec0"
            event="change"
            method="setShowBody"
            params={{ map: { showBody: "{{ self.value }}" } }}
            pluginId="collapsibleAdvanced"
            type="widget"
            waitMs="0"
            waitType="debounce"
          />
        </ToggleLink>
      </Header>
      <View id="00030" viewKey="View 1">
        <CheckboxGroup
          id="checkGroupStatuses"
          data="{{ statuses.value }}"
          groupLayout="singleColumn"
          label="Clear only products with status..."
          labelPosition="top"
          labels="{{ _.startCase(item) }}"
          value=""
          values="{{ item }}"
        />
      </View>
    </Container>
    <Spacer id="spacer4" />
  </Body>
  <Footer>
    <Button id="button4" style={{}} styleVariant="outline" text="Cancel">
      <Event
        id="b1c6d415"
        event="click"
        method="hide"
        params={{}}
        pluginId="modalClearQueue"
        type="widget"
        waitMs="0"
        waitType="debounce"
      />
    </Button>
    <Button
      id="button3"
      disabled={
        '{{ isLoading.value || !current_user.groups.some(g => g.name == "admin") }}'
      }
      hidden=""
      loaderPosition="left"
      loading="{{ isLoading.value }}"
      style={{ map: { background: "danger" } }}
      text="Clear"
    >
      <Event
        id="af9338f6"
        enabled={'{{ current_user.groups.some(g => g.name == "admin") }}'}
        event="click"
        method="trigger"
        params={{}}
        pluginId="clearQueue"
        type="datasource"
        waitMs="0"
        waitType="debounce"
      />
    </Button>
  </Footer>
  <Event
    id="f8bb39de"
    event="show"
    method="run"
    params={{
      map: {
        src: 'radioClearOption.setValue("Old");\ncheckGroupStatuses.resetValue();\ntoggleAdvanced.clearValue();\ncollapsibleAdvanced.setShowBody(false);\n\nconst data = queryEnhancerQueue.data.Status || []; // or your query data\n\nstatuses.setValue([...new Set(data.map(row => row))].sort());',
      },
    }}
    pluginId=""
    type="script"
    waitMs="0"
    waitType="debounce"
  />
</ModalFrame>
