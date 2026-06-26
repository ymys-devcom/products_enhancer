/*if (sharedFilters.value != undefined && sharedFilters.value != null) {
  //console.log("shared filters: ", sharedFilters.value);
  scoreTable.setFilterStack(sharedFilters.value);
  //localStorage.setValue("dnsFilters", sharedFilters.value);
} else*/ 
if (localStorage.values.enhancerFilters != undefined) {
  //console.log("localStorage: ", localStorage.values.dnsFilters);
  queueTable.setFilterStack(localStorage.values.enhancerFilters);
}
if (localStorage.values.enhancerSort != undefined) {
  queueTable.setSort(localStorage.values.enhancerSort);
}
if (localStorage.values.enhancerPage != undefined) {
  queueTable.setPage(localStorage.values.enhancerPage);
}
if (localStorage.values.enhancerSearch != undefined) {
  quickSearch.setValue(localStorage.values.enhancerSearch);
}
if (localStorage.values.enhancerShowCompleted != undefined) {
  isShowCompleted.setValue(localStorage.values.enhancerShowCompleted);
  showCompleted.setValue(localStorage.values.enhancerShowCompleted);
}
